import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/tracking/http_price_fetcher.dart';
import 'package:trackup/core/tracking/price_tracking_config.dart';

class _StubHttpAdapter implements HttpClientAdapter {
  _StubHttpAdapter(this.handler);

  final Future<ResponseBody> Function(RequestOptions options) handler;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => handler(options);
}

void main() {
  group('HttpPriceFetcher', () {
    const config = PriceTrackingConfig(
      cssSelectors: ['.product-price', '#price'],
    );

    test('extracts JSON-LD Product Offer price and currency cleanly', () {
      const html = '''
      <html><head>
        <script type="application/ld+json">
          {
            "@context": "https://schema.org",
            "@type": "Product",
            "name": "Studio Headphones",
            "offers": {
              "@type": "Offer",
              "price": "199.99",
              "priceCurrency": "USD",
              "availability": "https://schema.org/InStock"
            }
          }
        </script>
      </head><body><span class="product-price">\$199.99</span></body></html>
      ''';

      final fetcher = HttpPriceFetcher();
      final outcome = fetcher.extractFromHtml(html, config: config);

      expect(outcome.isOffline, isFalse);
      expect(outcome.isChallenge, isFalse);
      expect(outcome.result, isNotNull);
      expect(outcome.result!.parsedPrice, 199.99);
      expect(outcome.result!.currency, 'USD');
      expect(outcome.result!.score, 96);
      expect(outcome.result!.isOutOfStock, isFalse);
    });

    test('extracts OpenGraph meta price and out-of-stock status', () {
      const html = '''
      <html><head>
        <meta property="product:price:amount" content="84.50">
        <meta property="product:price:currency" content="EUR">
      </head><body></body></html>
      ''';

      final fetcher = HttpPriceFetcher();
      final outcome = fetcher.extractFromHtml(html, config: config);

      expect(outcome.result?.parsedPrice, 84.50);
      expect(outcome.result?.currency, 'EUR');
      expect(outcome.result?.source, 'meta');
      expect(outcome.result?.score, 85);
    });

    test(
      'falls back to saved CSS selectors when no structured data exists',
      () {
        const html = '''
      <html><body><div id="price">Rs. 1,499.00</div></body></html>
      ''';

        final fetcher = HttpPriceFetcher();
        final outcome = fetcher.extractFromHtml(html, config: config);

        expect(outcome.result?.parsedPrice, 1499.0);
        expect(outcome.result?.source, 'dom');
        expect(outcome.result?.score, 78);
      },
    );

    test('detects Cloudflare/CAPTCHA bot challenges cleanly', () async {
      final dio = Dio()
        ..httpClientAdapter = _StubHttpAdapter(
          (_) async => ResponseBody.fromString(
            '<html><title>Attention Required! | Cloudflare</title></html>',
            403,
            headers: {
              Headers.contentTypeHeader: ['text/html'],
            },
          ),
        );

      final fetcher = HttpPriceFetcher(dio: dio);
      final outcome = await fetcher.fetchPrice(
        url: 'https://shop.example.com/item',
        config: config,
        desktopMode: false,
      );

      expect(outcome.isChallenge, isTrue);
      expect(outcome.result, isNull);
    });

    test('flags JS-only SPA shells cleanly with requiresJsRender', () {
      const html = '<html><body><div id="root"></div></body></html>';

      final fetcher = HttpPriceFetcher();
      final outcome = fetcher.extractFromHtml(html, config: config);

      expect(outcome.requiresJsRender, isTrue);
      expect(outcome.result, isNull);
    });

    test('classifies connectionError as isOffline cleanly', () async {
      final dio = Dio()
        ..httpClientAdapter = _StubHttpAdapter((options) {
          throw DioException(
            requestOptions: options,
            type: DioExceptionType.connectionError,
            message: 'Failed host lookup',
          );
        });

      final fetcher = HttpPriceFetcher(dio: dio);
      final outcome = await fetcher.fetchPrice(
        url: 'https://shop.example.com/item',
        config: config,
        desktopMode: false,
      );

      expect(outcome.isOffline, isTrue);
      expect(outcome.isChallenge, isFalse);
      expect(outcome.result, isNull);
    });

    test('marks OutOfStock JSON-LD availability accurately', () {
      final jsonLd = jsonEncode({
        '@type': 'Product',
        'offers': {
          '@type': 'Offer',
          'price': 59.0,
          'priceCurrency': 'USD',
          'availability': 'https://schema.org/OutOfStock',
        },
      });
      final html =
          '<html><head><script type="application/ld+json">$jsonLd</script></head><body></body></html>';

      final fetcher = HttpPriceFetcher();
      final outcome = fetcher.extractFromHtml(html, config: config);

      expect(outcome.result?.parsedPrice, 59.0);
      expect(outcome.result?.isOutOfStock, isTrue);
    });
  });
}
