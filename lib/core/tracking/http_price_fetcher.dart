import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;

import '../currency/price_cleaner.dart';
import 'price_tracking_config.dart';
import 'scraped_price_result.dart';
import 'webview_config.dart';

/// Result of a pure-Dart Tier 1 HTTP + HTML/JSON-LD extraction pass.
@immutable
class HttpFetchOutcome {
  const HttpFetchOutcome._({
    this.result,
    this.isOffline = false,
    this.isChallenge = false,
    this.requiresJsRender = false,
    this.errorMessage,
  });

  const HttpFetchOutcome.success(ScrapedPriceResult result)
    : this._(result: result);

  const HttpFetchOutcome.offline([String? message])
    : this._(isOffline: true, errorMessage: message);

  const HttpFetchOutcome.challenge([String? message])
    : this._(isChallenge: true, errorMessage: message);

  const HttpFetchOutcome.needsJs([String? message])
    : this._(requiresJsRender: true, errorMessage: message);

  const HttpFetchOutcome.failed([String? message])
    : this._(errorMessage: message);

  final ScrapedPriceResult? result;
  final bool isOffline;
  final bool isChallenge;
  final bool requiresJsRender;
  final String? errorMessage;
}

/// Pure-Dart Tier 1 price extractor safe for background WorkManager and iOS
/// `BGAppRefreshTask` isolates (zero UI/WebView dependency).
class HttpPriceFetcher {
  HttpPriceFetcher({Dio? dio}) : _dio = dio ?? _createDefaultDio();

  final Dio _dio;

  static Dio _createDefaultDio() {
    return Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 12),
        receiveTimeout: const Duration(seconds: 12),
        sendTimeout: const Duration(seconds: 10),
        followRedirects: true,
        maxRedirects: 5,
        responseType: ResponseType.plain,
        validateStatus: (status) => status != null && status < 600,
      ),
    );
  }

  /// Fetches [url] with browser-like headers and extracts structured JSON-LD,
  /// OpenGraph/microdata meta tags, or saved [config.cssSelectors].
  Future<HttpFetchOutcome> fetchPrice({
    required String url,
    required PriceTrackingConfig config,
    required bool desktopMode,
    Duration timeout = const Duration(seconds: 12),
  }) async {
    final headers = Map<String, String>.from(WebViewConfig.navHeaders)
      ..['User-Agent'] = WebViewConfig.userAgentFor(desktopMode: desktopMode)
      ..['Accept-Encoding'] = 'gzip, deflate';

    try {
      final response = await _dio.get<String>(
        url,
        options: Options(
          headers: headers,
          sendTimeout: timeout,
          receiveTimeout: timeout,
          responseType: ResponseType.plain,
        ),
      );

      final statusCode = response.statusCode ?? 0;
      final body = response.data ?? '';

      if (_looksLikeChallenge(body, statusCode: statusCode)) {
        return HttpFetchOutcome.challenge('Bot challenge (HTTP $statusCode)');
      }

      if (statusCode == 404 || statusCode == 410) {
        return HttpFetchOutcome.failed('HTTP $statusCode');
      }
      if (statusCode >= 500 || statusCode == 403 || statusCode == 429) {
        return HttpFetchOutcome.challenge('HTTP $statusCode');
      }
      if (statusCode < 200 || statusCode >= 400 || body.trim().isEmpty) {
        return HttpFetchOutcome.needsJs('Empty or non-200 HTTP $statusCode');
      }

      return extractFromHtml(body, config: config);
    } on DioException catch (e) {
      if (_isOfflineError(e)) {
        return HttpFetchOutcome.offline(e.message ?? 'Offline');
      }
      final statusCode = e.response?.statusCode ?? 0;
      if (statusCode == 403 || statusCode == 429) {
        return HttpFetchOutcome.challenge('HTTP $statusCode');
      }
      return HttpFetchOutcome.failed(e.message ?? 'HTTP request error');
    } on SocketException catch (e) {
      return HttpFetchOutcome.offline(e.message);
    } catch (e) {
      return HttpFetchOutcome.failed(e.toString());
    }
  }

  /// Extracts a price reading synchronously from static [htmlBody].
  @visibleForTesting
  HttpFetchOutcome extractFromHtml(
    String htmlBody, {
    required PriceTrackingConfig config,
  }) {
    if (_looksLikeChallenge(htmlBody)) {
      return const HttpFetchOutcome.challenge('Bot challenge detected');
    }

    final document = html_parser.parse(htmlBody);
    final jsonLdReading = _extractJsonLdPrice(document);
    final metaReading = _extractMetaPrice(document);
    final oracle = jsonLdReading ?? metaReading;

    final domReading = _extractCssSelectorPrice(document, config.cssSelectors);

    if (domReading != null && oracle != null) {
      final deltaRatio =
          (domReading.price - oracle.price).abs() /
          (oracle.price > 0 ? oracle.price : 1.0);
      if (deltaRatio <= 0.02) {
        return HttpFetchOutcome.success(
          ScrapedPriceResult(
            price: domReading.price.toString(),
            source: 'dom',
            currency: oracle.currency.isNotEmpty ? oracle.currency : '',
            availability: oracle.outOfStock ? 'OUT_OF_STOCK' : 'IN_STOCK',
            score: 90,
            oraclePrice: oracle.price.toString(),
          ),
        );
      }
      // Prefer structured oracle when strong JSON-LD/meta disagrees cleanly.
      return HttpFetchOutcome.success(
        ScrapedPriceResult(
          price: oracle.price.toString(),
          source: oracle.source,
          currency: oracle.currency,
          availability: oracle.outOfStock ? 'OUT_OF_STOCK' : 'IN_STOCK',
          score: 85,
          oraclePrice: oracle.price.toString(),
        ),
      );
    }

    if (oracle != null) {
      return HttpFetchOutcome.success(
        ScrapedPriceResult(
          price: oracle.price.toString(),
          source: oracle.source,
          currency: oracle.currency,
          availability: oracle.outOfStock ? 'OUT_OF_STOCK' : 'IN_STOCK',
          score: 85,
          oraclePrice: oracle.price.toString(),
        ),
      );
    }

    if (domReading != null) {
      return HttpFetchOutcome.success(
        ScrapedPriceResult(
          price: domReading.price.toString(),
          source: 'dom',
          score: 65,
        ),
      );
    }

    return const HttpFetchOutcome.needsJs(
      'No structured or CSS selector price found in static HTML',
    );
  }

  static bool _isOfflineError(DioException e) {
    if (e.type == DioExceptionType.connectionError) return true;
    if (e.error is SocketException) return true;
    final lower = (e.message ?? '').toLowerCase();
    return lower.contains('socketexception') ||
        lower.contains('failed host lookup') ||
        lower.contains('network is unreachable');
  }

  static bool _looksLikeChallenge(String body, {int statusCode = 200}) {
    final lower = body.toLowerCase();
    if (lower.contains('cf-browser-verification') ||
        lower.contains('attention required! | cloudflare') ||
        lower.contains('challenges.cloudflare.com') ||
        lower.contains('g-recaptcha') ||
        lower.contains('hcaptcha.com/1/api.js')) {
      return true;
    }
    if ((statusCode == 403 || statusCode == 429 || statusCode == 503) &&
        (lower.contains('captcha') ||
            lower.contains('verify you are human') ||
            lower.contains('just a moment') ||
            lower.contains('access denied'))) {
      return true;
    }
    return false;
  }

  _ExtractedPrice? _extractJsonLdPrice(dom.Document document) {
    final scripts = document.querySelectorAll(
      'script[type="application/ld+json"]',
    );
    for (final script in scripts) {
      final raw = script.text.trim();
      if (raw.isEmpty) continue;
      try {
        final decoded = jsonDecode(raw);
        final found = _scanJsonLdNode(decoded);
        if (found != null) return found;
      } catch (_) {
        // Ignore malformed JSON-LD blocks cleanly.
      }
    }
    return null;
  }

  _ExtractedPrice? _scanJsonLdNode(Object? node) {
    if (node is List) {
      for (final item in node) {
        final found = _scanJsonLdNode(item);
        if (found != null) return found;
      }
      return null;
    }
    if (node is! Map) return null;

    final typeRaw = node['@type']?.toString().toLowerCase() ?? '';
    final isOfferOrProduct =
        typeRaw.contains('offer') || typeRaw.contains('product');

    if (isOfferOrProduct) {
      final rawPrice = node['price'] ?? node['lowPrice'] ?? node['highPrice'];
      final parsed = rawPrice == null
          ? null
          : PriceCleaner.parsePrice(rawPrice.toString());
      if (parsed != null) {
        final currency = node['priceCurrency']?.toString().trim() ?? '';
        final avail = node['availability']?.toString().toLowerCase() ?? '';
        return _ExtractedPrice(
          price: parsed,
          source: 'json_ld',
          currency: currency.toUpperCase(),
          outOfStock: avail.contains('outofstock') || avail.contains('soldout'),
        );
      }
    }

    if (node['offers'] != null) {
      final found = _scanJsonLdNode(node['offers']);
      if (found != null) return found;
    }
    if (node['@graph'] != null) {
      final found = _scanJsonLdNode(node['@graph']);
      if (found != null) return found;
    }
    for (final value in node.values) {
      if (value is Map || value is List) {
        final found = _scanJsonLdNode(value);
        if (found != null) return found;
      }
    }
    return null;
  }

  _ExtractedPrice? _extractMetaPrice(dom.Document document) {
    const selectors = [
      'meta[property="product:price:amount"]',
      'meta[property="og:price:amount"]',
      'meta[name="twitter:data1"]',
      'meta[itemprop="price"]',
      '[itemprop="price"]',
    ];

    final currencyMeta =
        document
            .querySelector('meta[property="product:price:currency"]')
            ?.attributes['content'] ??
        document
            .querySelector('meta[property="og:price:currency"]')
            ?.attributes['content'] ??
        document
            .querySelector('[itemprop="priceCurrency"]')
            ?.attributes['content'] ??
        '';

    for (final selector in selectors) {
      for (final el in document.querySelectorAll(selector)) {
        final candidate = el.attributes['content'] ?? el.text;
        final parsed = PriceCleaner.parsePrice(candidate);
        if (parsed != null) {
          return _ExtractedPrice(
            price: parsed,
            source: 'meta',
            currency: currencyMeta.trim().toUpperCase(),
          );
        }
      }
    }
    return null;
  }

  _ExtractedPrice? _extractCssSelectorPrice(
    dom.Document document,
    List<String> selectors,
  ) {
    for (final selector in selectors) {
      final trimmed = selector.trim();
      if (trimmed.isEmpty) continue;
      try {
        final matches = document.querySelectorAll(trimmed);
        for (final element in matches) {
          final parsed = PriceCleaner.parsePrice(element.text);
          if (parsed != null) {
            return _ExtractedPrice(price: parsed, source: 'dom');
          }
        }
      } catch (_) {
        // Ignore browser-only pseudo-selectors unsupported by csslib cleanly.
      }
    }
    return null;
  }
}

class _ExtractedPrice {
  const _ExtractedPrice({
    required this.price,
    required this.source,
    this.currency = '',
    this.outOfStock = false,
  });

  final double price;
  final String source;
  final String currency;
  final bool outOfStock;
}
