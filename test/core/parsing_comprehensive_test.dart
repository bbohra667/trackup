import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/currency/currency_detector.dart';
import 'package:trackup/core/currency/price_cleaner.dart';
import 'package:trackup/core/tracking/http_price_fetcher.dart';
import 'package:trackup/core/tracking/js_bundle_loader.dart';
import 'package:trackup/core/tracking/page_metadata.dart';
import 'package:trackup/core/tracking/price_tracking_config.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final fetcher = HttpPriceFetcher();

  group('PriceCleaner token isolation & number formats', () {
    test('never concatenates discount percentages or savings into price', () {
      expect(PriceCleaner.parsePrice('₹19,979 ₹30,270 34% off'), 19979.0);
      expect(PriceCleaner.parsePrice('₹19,979 34% off'), 19979.0);
      expect(PriceCleaner.parsePrice(r'$1,299.99 (20% off)'), 1299.99);
      expect(
        PriceCleaner.parsePrice(
          'Special price ₹19,979 You save ₹10,291 Only 9 left',
        ),
        19979.0,
      );
    });

    test('parses diverse global grouped formats accurately', () {
      expect(PriceCleaner.parsePrice(r'$1,299.99'), 1299.99);
      expect(PriceCleaner.parsePrice('₹1,25,999.00'), 125999.0);
      expect(PriceCleaner.parsePrice('€ 1.299,99'), 1299.99);
      expect(PriceCleaner.parsePrice('1 299,50 €'), 1299.5);
      expect(PriceCleaner.parsePrice("CHF 1'290.00"), 1290.0);
      expect(PriceCleaner.parsePrice('R\$ 2.499,90'), 2499.9);
      expect(PriceCleaner.parsePrice('₫15.990.000'), 15990000.0);
      expect(PriceCleaner.parsePrice('₺12.499,50'), 12499.5);
      expect(PriceCleaner.parsePrice('¥12,800'), 12800.0);
      expect(PriceCleaner.parsePrice('₩89,000'), 89000.0);
    });

    test('rejects ratings, percentages, unit prices, and negative values', () {
      expect(PriceCleaner.parsePrice('34% off'), isNull);
      expect(PriceCleaner.parsePrice('4.6 ratings'), isNull);
      expect(PriceCleaner.parsePrice(r'$2.50 / oz'), isNull);
      expect(PriceCleaner.parsePrice('€12.00 / kg'), isNull);
      expect(PriceCleaner.parsePrice('₹969/mo'), isNull);
      expect(PriceCleaner.parsePrice('-49.99'), isNull);
      expect(PriceCleaner.parsePrice('0.00'), isNull);
    });
  });

  group('CurrencyDetector & DomainBrandHelper', () {
    test('detects unambiguous symbols and disambiguates by store host/TLD', () {
      expect(CurrencyDetector.detect(rawText: '₹19,979'), 'INR');
      expect(CurrencyDetector.detect(rawText: '£49.99'), 'GBP');
      expect(CurrencyDetector.detect(rawText: '€ 1.299,99'), 'EUR');
      expect(CurrencyDetector.detect(rawText: 'CA\$149.99'), 'CAD');
      expect(CurrencyDetector.detect(rawText: 'AU\$299.00'), 'AUD');
      expect(CurrencyDetector.detect(rawText: "CHF 1'290.00"), 'CHF');
      expect(CurrencyDetector.detect(rawText: 'R\$ 2.499,90'), 'BRL');
      expect(CurrencyDetector.detect(rawText: 'MX\$3,499'), 'MXN');
      expect(CurrencyDetector.detect(rawText: '499,00 zł'), 'PLN');

      expect(
        CurrencyDetector.detect(
          rawText: 'Rs. 45,000',
          pageUrl: 'https://daraz.pk/item',
        ),
        'PKR',
      );
      expect(
        CurrencyDetector.detect(
          rawText: 'Rs. 45,000',
          pageUrl: 'https://shop.example.in/item',
        ),
        'INR',
      );
      expect(
        CurrencyDetector.detect(
          rawText: '¥2,999',
          pageUrl: 'https://store.example.cn/item',
        ),
        'CNY',
      );
      expect(
        CurrencyDetector.detect(
          rawText: '¥12,800',
          pageUrl: 'https://amazon.co.jp/dp/123',
        ),
        'JPY',
      );
      expect(
        CurrencyDetector.detect(
          rawText: '1 299 kr',
          pageUrl: 'https://ikea.no/item',
        ),
        'NOK',
      );
      expect(
        CurrencyDetector.detect(
          rawText: r'$99.00',
          pageUrl: 'https://bestbuy.ca/item',
        ),
        'CAD',
      );
      expect(
        CurrencyDetector.detect(
          rawText: r'$99.00',
          pageUrl: 'https://jbhifi.com.au/item',
        ),
        'AUD',
      );
    });

    test('maps store URLs cleanly to readable group brands', () {
      expect(
        DomainBrandHelper.brandNameForUrl('https://www.flipkart.com/p/1'),
        'Flipkart',
      );
      expect(
        DomainBrandHelper.brandNameForUrl('https://www.amazon.in/dp/B01'),
        'Amazon',
      );
      expect(
        DomainBrandHelper.brandNameForUrl('https://m.bestbuy.com/site/1'),
        'Best Buy',
      );
      expect(
        DomainBrandHelper.brandNameForUrl(
          'https://store.steampowered.com/app/1',
        ),
        'Steam',
      );
      expect(
        DomainBrandHelper.brandNameForUrl('https://www.myntra.com/shoes/1'),
        'Myntra',
      );
      expect(
        DomainBrandHelper.brandNameForUrl(
          'https://shop.acme-gadgets.co.uk/p/1',
        ),
        'Acme-gadgets',
      );
    });
  });

  group('HttpPriceFetcher real-world e-commerce matrix', () {
    test(
      'screenshot regression: FlipDemo page extracts 19979 INR & product H1',
      () {
        const html = '''
      <!doctype html>
      <html>
      <head>
        <title>FlipDemo – Random Price Shop</title>
        <link rel="icon" href="/assets/flip-logo.png">
        <meta property="og:image" content="https://cdn.example.com/nova-x5.jpg">
      </head>
      <body>
        <div class="gallery"><img src="/img/nova-x5-main.png" alt="Nova X5"></div>
        <h1>Nova X5 5G (Midnight Black)</h1>
        <div class="rating">3.6 ★ 17,007 Ratings &amp; 2,835 Reviews</div>
        <div class="special-label">Special price</div>
        <div class="big-pr">
          ₹19,979 <span style="text-decoration:line-through">₹30,270</span> <span>34% off</span>
        </div>
        <div class="savings">You save ₹10,291 · Only 9 left!</div>
      </body>
      </html>
      ''';

        const manualTapConfig = PriceTrackingConfig(
          cssSelectors: ['div.big-pr'],
        );
        final data = fetcher.extractPageData(
          html,
          url: 'https://chocolate-cassondra-14.tiiny.site/',
          config: manualTapConfig,
          fallbackCurrency: 'USD',
        );

        expect(data.title, 'Nova X5 5G (Midnight Black)');
        expect(data.imageUrl, 'https://cdn.example.com/nova-x5.jpg');
        expect(
          data.siteLogoUrl,
          'https://chocolate-cassondra-14.tiiny.site/assets/flip-logo.png',
        );
        expect(data.bestCandidate?.price, 19979.0);
        expect(data.bestCandidate?.currencyCode, 'INR');
        expect(data.candidates.any((c) => c.price == 30270.0), isFalse);
        expect(data.candidates.any((c) => c.price == 10291.0), isFalse);
        expect(data.candidates.any((c) => c.price > 100000), isFalse);
      },
    );

    test('Amazon.in split whole+fraction price ignores struck MRP & EMI', () {
      const html = '''
      <html>
      <head>
        <title>Sony WH-1000XM5 Headphones : Amazon.in</title>
        <link rel="apple-touch-icon" href="https://amazon.in/apple-icon.png">
      </head>
      <body>
        <h1 id="title">Sony WH-1000XM5 Wireless Noise Cancelling Headphones</h1>
        <img id="landingImage" data-old-hires="https://m.media-amazon.com/images/sony.jpg" src="https://m.media-amazon.com/images/small.jpg">
        <span class="a-price a-text-price"><span class="a-offscreen">₹34,990</span></span>
        <span class="a-price">
          <span class="a-price-symbol">₹</span>
          <span class="a-price-whole">26,990</span>
          <span class="a-price-fraction">00</span>
        </span>
        <div class="emi-box">No Cost EMI starts at ₹2,249/mo</div>
      </body>
      </html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://www.amazon.in/dp/B09XS7JWHH',
      );

      expect(data.brandName, 'Amazon');
      expect(
        data.title,
        'Sony WH-1000XM5 Wireless Noise Cancelling Headphones',
      );
      expect(data.imageUrl, 'https://m.media-amazon.com/images/sony.jpg');
      expect(data.siteLogoUrl, 'https://amazon.in/apple-icon.png');
      expect(data.bestCandidate?.price, 26990.0);
      expect(data.bestCandidate?.currencyCode, 'INR');
    });

    test('Flipkart lakh formatting, logo, and multiple competing prices', () {
      const html = '''
      <html>
      <head>
        <title>Apple iPhone 16 Pro Max (256 GB) Online at Best Price - Flipkart.com</title>
        <meta property="og:title" content="Apple iPhone 16 Pro Max (256 GB) - Flipkart">
        <meta property="og:image" content="https://rukminim2.flixcart.com/image/iphone.jpg">
      </head>
      <body>
        <h1>Apple iPhone 16 Pro Max (Desert Titanium, 256 GB)</h1>
        <div class="Nx9bqj CxhGGd">₹1,34,900</div>
        <div class="yRaY8j A6+E6v" style="text-decoration: line-through">₹1,44,900</div>
        <div class="emi-banner">EMI from ₹4,743/month</div>
        <div class="related-carousel"><span class="price">₹79,900</span></div>
      </body>
      </html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://www.flipkart.com/apple-iphone-16-pro-max/p/itm123',
      );

      expect(data.brandName, 'Flipkart');
      expect(data.title, 'Apple iPhone 16 Pro Max (Desert Titanium, 256 GB)');
      expect(data.bestCandidate?.price, 134900.0);
      expect(data.bestCandidate?.currencyCode, 'INR');
      expect(data.candidates.any((c) => c.price == 79900.0), isFalse);
      expect(data.candidates.any((c) => c.price == 4743.0), isFalse);
    });

    test('Amazon.com JSON-LD + deal badge vs shipping threshold trap', () {
      const html = '''
      <html>
      <head>
        <script type="application/ld+json">
          {
            "@context": "https://schema.org",
            "@type": "Product",
            "name": "Logitech MX Master 3S Wireless Mouse",
            "image": ["https://images.example.com/mx3s.png"],
            "offers": {
              "@type": "Offer",
              "price": "89.99",
              "priceCurrency": "USD",
              "availability": "https://schema.org/InStock"
            }
          }
        </script>
      </head>
      <body>
        <span class="price">\$89.99</span>
        <div class="shipping-threshold">Free shipping over \$35.00</div>
      </body>
      </html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://www.amazon.com/dp/B09HM94VDS',
      );
      expect(data.bestCandidate?.price, 89.99);
      expect(data.bestCandidate?.currencyCode, 'USD');
      expect(data.bestCandidate!.confidence, greaterThanOrEqualTo(90));
    });

    test('Walmart Next.js __NEXT_DATA__ embedded JSON price', () {
      final nextJson = jsonEncode({
        'props': {
          'pageProps': {
            'initialData': {
              'product': {
                'priceInfo': {'currentPrice': 248.0, 'currency': 'USD'},
              },
            },
          },
        },
      });
      final html =
          '''
      <html>
      <head><title>Nintendo Switch OLED - Walmart.com</title></head>
      <body>
        <h1>Nintendo Switch OLED Model</h1>
        <script id="__NEXT_DATA__" type="application/json">$nextJson</script>
      </body>
      </html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://www.walmart.com/ip/12345',
      );
      expect(data.brandName, 'Walmart');
      expect(data.title, 'Nintendo Switch OLED Model');
      expect(data.bestCandidate?.price, 248.0);
      expect(data.bestCandidate?.source, 'embedded_json');
      expect(data.bestCandidate?.currencyCode, 'USD');
    });

    test(
      'WooCommerce del/ins sale price pairs pick discounted <ins> price',
      () {
        const html = '''
      <html>
      <body>
        <h1>Artisan Pour-Over Kettle</h1>
        <p class="price">
          <del><span class="woocommerce-Price-amount amount">£75.00</span></del>
          <ins><span class="woocommerce-Price-amount amount">£54.95</span></ins>
        </p>
      </body>
      </html>
      ''';

        final data = fetcher.extractPageData(
          html,
          url: 'https://coffeegear.co.uk/product/kettle',
        );
        expect(data.bestCandidate?.price, 54.95);
        expect(data.bestCandidate?.currencyCode, 'GBP');
        expect(data.candidates.any((c) => c.price == 75.0), isFalse);
      },
    );

    test('German MediaMarkt / European dot-thousands & comma-decimal', () {
      const html = '''
      <html>
      <head>
        <meta property="og:title" content="LG OLED C4 55 Zoll - MediaMarkt">
        <meta property="product:price:amount" content="1.299,00">
        <meta property="product:price:currency" content="EUR">
      </head>
      <body><h1>LG OLED55C4</h1></body>
      </html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://www.mediamarkt.de/de/product/lg-oled',
      );
      expect(data.bestCandidate?.price, 1299.0);
      expect(data.bestCandidate?.currencyCode, 'EUR');
    });

    test('Japanese Rakuten zero-decimal JPY & OutOfStock detection', () {
      const html = '''
      <html>
      <head>
        <script type="application/ld+json">
          {
            "@type": "Product",
            "name": "Fujifilm X100VI",
            "offers": {
              "@type": "Offer",
              "price": "281600",
              "priceCurrency": "JPY",
              "availability": "https://schema.org/OutOfStock"
            }
          }
        </script>
      </head>
      <body><span>¥281,600</span></body>
      </html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://item.rakuten.co.jp/cam/x100vi',
      );
      expect(data.bestCandidate?.price, 281600.0);
      expect(data.bestCandidate?.currencyCode, 'JPY');
      expect(data.isOutOfStock, isTrue);
    });

    test('Swiss Galaxus CHF apostrophe format & Korean Coupang KRW', () {
      const chHtml =
          '<html><body><span class="price">CHF 1\'290.00</span></body></html>';
      final ch = fetcher.extractPageData(
        chHtml,
        url: 'https://www.galaxus.ch/product/1',
      );
      expect(ch.bestCandidate?.price, 1290.0);
      expect(ch.bestCandidate?.currencyCode, 'CHF');

      const krHtml =
          '<html><body><strong class="total-price">₩89,000</strong></body></html>';
      final kr = fetcher.extractPageData(
        krHtml,
        url: 'https://www.coupang.com/vp/products/1',
      );
      expect(kr.bestCandidate?.price, 89000.0);
      expect(kr.bestCandidate?.currencyCode, 'KRW');
    });

    test('handles @graph arrays in JSON-LD and relative asset resolution', () {
      final graphJson = jsonEncode({
        '@context': 'https://schema.org',
        '@graph': [
          {
            '@type': 'Organization',
            'name': 'Croma',
            'logo': '/static/logo.svg',
          },
          {
            '@type': 'Product',
            'name': 'MacBook Air M3',
            'image': ['/media/mba-m3.webp'],
            'offers': {
              '@type': 'AggregateOffer',
              'lowPrice': '99900',
              'highPrice': '114900',
              'priceCurrency': 'INR',
            },
          },
        ],
      });
      final html =
          '''
      <html><head>
        <script type="application/ld+json">$graphJson</script>
      </head><body></body></html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://www.croma.com/apple-macbook-air-m3/p/1234',
      );
      expect(data.title, 'MacBook Air M3');
      expect(data.imageUrl, 'https://www.croma.com/media/mba-m3.webp');
      expect(data.siteLogoUrl, 'https://www.croma.com/static/logo.svg');
      expect(data.bestCandidate?.price, 99900.0);
      expect(data.bestCandidate?.currencyCode, 'INR');
    });

    test('ranks multiple candidates cleanly and boosts selector agreeing with oracle', () {
      const html = '''
      <html>
      <head>
        <meta property="product:price:amount" content="149.00">
        <meta property="product:price:currency" content="CAD">
      </head>
      <body>
        <span class="sale-price">CA\$149.00</span>
        <div class="addon-warranty">CA\$29.00</div>
      </body>
      </html>
      ''';

      const cfg = PriceTrackingConfig(cssSelectors: ['.sale-price']);
      final data = fetcher.extractPageData(
        html,
        url: 'https://www.bestbuy.ca/en-ca/product/123',
        config: cfg,
      );
      expect(data.bestCandidate?.price, 149.0);
      expect(data.bestCandidate?.currencyCode, 'CAD');
      expect(data.bestCandidate!.confidence, greaterThanOrEqualTo(90));
      expect(data.candidates.length, greaterThanOrEqualTo(2));
    });

    test(
      'ignores malformed JSON-LD and gracefully flags JS-only SPA shells',
      () {
        const html = '''
      <html>
      <head>
        <script type="application/ld+json">{broken json...</script>
        <title>Dynamic React Shop</title>
      </head>
      <body><div id="app"></div></body>
      </html>
      ''';

        final data = fetcher.extractPageData(
          html,
          url: 'https://spa.example.com/p/99',
        );
        expect(data.requiresJsRender, isTrue);
        expect(data.bestCandidate, isNull);
        expect(data.title, 'Dynamic React Shop');
      },
    );

    test('prefers visible product H1 over generic site-wide og:title', () {
      const html = '''
      <html>
      <head>
        <title>FlipDemo – Random Price Shop</title>
        <meta property="og:title" content="FlipDemo – Random Price Shop">
      </head>
      <body>
        <main>
          <div class="dr">
            <h1>Nova X5 5G</h1>
            <div class="big-pr">₹19,999</div>
          </div>
        </main>
      </body>
      </html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://chocolate-cassondra-14.tiiny.site/#p-1',
      );
      expect(data.title, 'Nova X5 5G');
    });

    test('skips header H1 logo and extracts main product H1', () {
      const html = '''
      <html>
      <head><title>FlipDemo – Random Price Shop</title></head>
      <body>
        <header><h1>FlipDemo</h1></header>
        <main>
          <div class="dr">
            <h1>Zenith Pro Max</h1>
            <div class="big-pr">₹45,999</div>
          </div>
        </main>
      </body>
      </html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://chocolate-cassondra-14.tiiny.site/#p-2',
      );
      expect(data.title, 'Zenith Pro Max');
    });

    test('#productTitle overrides generic og:title and document title', () {
      const html = '''
      <html>
      <head>
        <title>Generic Storefront</title>
        <meta property="og:title" content="Generic Storefront">
      </head>
      <body>
        <h1>Promotional Banner Heading</h1>
        <span id="productTitle">Sony WH-1000XM5 Wireless Headphones</span>
        <span class="price">\$349.99</span>
      </body>
      </html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://shop.example.com/headphones',
      );
      expect(data.title, 'Sony WH-1000XM5 Wireless Headphones');
    });

    test('defers [data-hydrating="true"] SSR shells to JS render', () {
      const html = '''
      <html><body>
        <main data-hydrating="true">
          <h1>Nintendo Switch OLED</h1>
          <span class="price">\$599.00</span>
        </main>
      </body></html>
      ''';

      final data = fetcher.extractPageData(
        html,
        url: 'https://shop.example.com/hydration',
      );
      expect(data.requiresJsRender, isTrue);
      expect(data.candidates, isEmpty);
    });

    test(
      'preserves cents across split symbol/whole/decimal/fraction spans',
      () {
        const html = '''
      <html><body>
        <span class="pr-8a1f2c a-price" data-testid="product-price">
          <span class="a-price-symbol">\$</span>
          <span class="a-price-whole">249</span>
          <span class="a-price-decimal">.</span>
          <span class="a-price-fraction">99</span>
        </span>
      </body></html>
      ''';

        const cfg = PriceTrackingConfig(
          cssSelectors: ['[data-testid="product-price"]'],
        );
        final out = fetcher.extractFromHtml(
          html,
          config: cfg,
          url: 'https://shop.example.com/earbuds',
        );
        expect(out.result?.parsedPrice, 249.99);
      },
    );
  });

  group('JsBundleLoader updated scripts composition', () {
    test('composes updated preamble, metadata extractor, auto-detector, and tap picker', () async {
      final loader = JsBundleLoader();
      final metaScript = await loader.buildMetadataExtractorScript();
      final detectorScript = await loader.buildAutoDetectorScript();
      final tapScript = await loader.buildTapPickerScript();
      final bgScript = await loader.buildBackgroundExtractorScript(
        const PriceTrackingConfig(cssSelectors: ['.price']),
      );

      expect(metaScript, contains('tuExtractPageMetadata'));
      expect(metaScript, contains('tuExtractProductTitleNear'));
      expect(metaScript, contains('tuQueryAllDeep'));
      expect(metaScript, contains('tuIsVolatileClass'));
      expect(metaScript, contains('tuCleanProductTitle'));
      expect(metaScript, contains('TU_SAVINGS_BEFORE_RX'));
      expect(detectorScript, contains('tuDetectCurrencyCode'));
      expect(detectorScript, contains('productTitle'));
      expect(tapScript, contains('tuSaleText'));
      expect(tapScript, contains('productTitle'));
      expect(bgScript, contains('maybeScrollForLazyContent'));
      expect(bgScript, contains('findHeuristicFallback'));
    });
  });
}
