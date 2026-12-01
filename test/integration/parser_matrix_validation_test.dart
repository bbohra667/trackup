import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/tracking/http_price_fetcher.dart';
import 'package:trackup/core/tracking/price_tracking_config.dart';

/// Live validation suite against the local Node.js `test-server` (port 8787).
/// Verifies Tier 1 HTTP extraction expectations across all 14 template archetypes
/// (static, multi-page, dynamic SSR, meta/international formats, hydration,
/// JS-only/API/SPA/ShadowDOM deferral, out-of-stock, decoys, and control errors).
void main() {
  const baseUrl = 'http://127.0.0.1:8787';
  late bool serverRunning;
  late HttpPriceFetcher fetcher;

  Future<Map<String, dynamic>> getJson(String path) async {
    final client = HttpClient();
    try {
      final req = await client.getUrl(Uri.parse('$baseUrl$path'));
      final res = await req.close();
      final body = await res.transform(utf8.decoder).join();
      return jsonDecode(body) as Map<String, dynamic>;
    } finally {
      client.close(force: true);
    }
  }

  Future<void> postControl(Map<String, dynamic> payload) async {
    final client = HttpClient();
    try {
      final req = await client.postUrl(Uri.parse('$baseUrl/api/control'));
      req.headers.contentType = ContentType.json;
      req.write(jsonEncode(payload));
      final res = await req.close();
      await res.drain<void>();
    } finally {
      client.close(force: true);
    }
  }

  setUpAll(() async {
    fetcher = HttpPriceFetcher();
    try {
      final catalog = await getJson('/api/catalog')
          .timeout(const Duration(seconds: 2));
      serverRunning = (catalog['count'] as int? ?? 0) > 0;
    } catch (_) {
      serverRunning = false;
    }
  });

  test(
    'validates all test-server SSR & JS-deferral templates accurately',
    () async {
      if (!serverRunning) {
        markTestSkipped('test-server not running on $baseUrl');
        return;
      }

      await postControl({'key': 'all', 'mode': 'random', 'resetHits': true});
      await postControl({'key': 'oos-1', 'mode': 'out_of_stock'});

      // 1. Static SSR + JSON-LD + struck MRP
      final staticOut = await fetcher.fetchPrice(
        url: '$baseUrl/static/product/1',
        config: const PriceTrackingConfig(cssSelectors: ['.price']),
        desktopMode: false,
      );
      final staticState = await getJson('/api/state/static-1');
      expect(staticOut.result?.parsedPrice, staticState['currentPrice']);
      expect(staticOut.pageData?.title, staticState['name']);
      expect(staticOut.result?.currency, 'USD');

      // 2. Multi-page store with <header><h1>Logo</h1></header> + decoys
      final multiOut = await fetcher.fetchPrice(
        url: '$baseUrl/multi/product/1',
        config: const PriceTrackingConfig(cssSelectors: ['.main-price']),
        desktopMode: false,
      );
      final multiState = await getJson('/api/state/multi-1');
      expect(multiOut.result?.parsedPrice, multiState['currentPrice']);
      expect(multiOut.pageData?.title, multiState['name']);

      // 3. Dynamic SSR with split currency/whole/fraction + rotating CSS hash classes
      final dynOut = await fetcher.fetchPrice(
        url: '$baseUrl/dynamic-ssr/product/1',
        config: const PriceTrackingConfig(
          cssSelectors: [
            'span.pr-stale999.a-price',
            '[data-testid="product-price"]',
          ],
        ),
        desktopMode: false,
      );
      final dynState = await getJson('/api/state/dynamic-ssr-1');
      expect(dynOut.result?.parsedPrice, dynState['currentPrice']);
      expect(dynOut.pageData?.title, dynState['name']);

      // 4. International & structured metadata formats (INR, EUR, CHF, JPY, GBP, @graph USD)
      for (var id = 1; id <= 6; id++) {
        final out = await fetcher.fetchPrice(
          url: '$baseUrl/meta-formats/product/$id',
          config: const PriceTrackingConfig(),
          desktopMode: false,
        );
        final st = await getJson('/api/state/meta-formats-$id');
        expect(
          out.result?.parsedPrice,
          st['currentPrice'],
          reason: 'meta-formats-$id price mismatch',
        );
        expect(
          out.result?.currency,
          st['currency'],
          reason: 'meta-formats-$id currency mismatch',
        );
        expect(
          out.pageData?.title,
          st['name'],
          reason: 'meta-formats-$id title mismatch',
        );
      }

      // 5. Heavy decoys page (savings, unit price, EMI, shipping threshold, cookie dialog)
      final decoyOut = await fetcher.fetchPrice(
        url: '$baseUrl/edge/decoys/1',
        config: const PriceTrackingConfig(cssSelectors: ['.main-offer']),
        desktopMode: false,
      );
      final decoyState = await getJson('/api/state/decoys-1');
      expect(decoyOut.result?.parsedPrice, decoyState['currentPrice']);

      // 6. Out-of-stock detection
      final oosOut = await fetcher.fetchPrice(
        url: '$baseUrl/edge/out-of-stock/1',
        config: const PriceTrackingConfig(cssSelectors: ['.price']),
        desktopMode: false,
      );
      expect(oosOut.result?.isOutOfStock, isTrue);

      // 7. JS-only / SPA / API-driven / Shadow DOM / Lazy-load / Hydration templates
      // must flag requiresJsRender in Tier 1 so Tier 2 WebView executes them.
      for (final route in const [
        '/js-heavy/product/1',
        '/spa/#p-1',
        '/api-driven/product/1',
        '/lazy-load/product/1',
        '/nested-dom/product/1',
        '/hydration/product/1',
      ]) {
        final jsOut = await fetcher.fetchPrice(
          url: '$baseUrl$route',
          config: const PriceTrackingConfig(),
          desktopMode: false,
        );
        expect(
          jsOut.requiresJsRender,
          isTrue,
          reason: '$route should require JS render in Tier 1',
        );
      }

      // 8. Infinite scroll featured product
      final infOut = await fetcher.fetchPrice(
        url: '$baseUrl/infinite-scroll',
        config: const PriceTrackingConfig(
          cssSelectors: ['[data-testid="featured-price"]'],
        ),
        desktopMode: false,
      );
      final infState = await getJson('/api/state/infinite-scroll-1');
      expect(infOut.result?.parsedPrice, infState['currentPrice']);
      expect(infOut.pageData?.title, infState['name']);

      // 9. Challenge & HTTP 503 differentiation
      await postControl({'key': 'static-2', 'mode': 'challenge'});
      final chalOut = await fetcher.fetchPrice(
        url: '$baseUrl/static/product/2',
        config: const PriceTrackingConfig(),
        desktopMode: false,
      );
      expect(chalOut.isChallenge, isTrue);

      await postControl({'key': 'static-2', 'mode': 'error500'});
      final errOut = await fetcher.fetchPrice(
        url: '$baseUrl/static/product/2',
        config: const PriceTrackingConfig(),
        desktopMode: false,
      );
      expect(errOut.isChallenge, isFalse);
      expect(errOut.errorMessage, contains('HTTP 503'));

      // Restore static-2
      await postControl({'key': 'static-2', 'mode': 'random'});
    },
  );
}
