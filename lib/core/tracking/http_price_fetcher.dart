import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;

import '../currency/currency_detector.dart';
import '../currency/price_cleaner.dart';
import 'page_metadata.dart';
import 'price_tracking_config.dart';
import 'scraped_price_result.dart';
import 'webview_config.dart';

/// Result of a pure-Dart Tier 1 HTTP + HTML/JSON-LD extraction pass.
@immutable
class HttpFetchOutcome {
  const HttpFetchOutcome._({
    this.result,
    this.pageData,
    this.isOffline = false,
    this.isChallenge = false,
    this.requiresJsRender = false,
    this.errorMessage,
  });

  const HttpFetchOutcome.success(
    ScrapedPriceResult result, {
    ExtractedPageData? pageData,
  }) : this._(result: result, pageData: pageData);

  const HttpFetchOutcome.offline([String? message])
    : this._(isOffline: true, errorMessage: message);

  const HttpFetchOutcome.challenge([
    String? message,
    ExtractedPageData? pageData,
  ]) : this._(isChallenge: true, errorMessage: message, pageData: pageData);

  const HttpFetchOutcome.needsJs([String? message, ExtractedPageData? pageData])
    : this._(requiresJsRender: true, errorMessage: message, pageData: pageData);

  const HttpFetchOutcome.failed([String? message])
    : this._(errorMessage: message);

  final ScrapedPriceResult? result;
  final ExtractedPageData? pageData;
  final bool isOffline;
  final bool isChallenge;
  final bool requiresJsRender;
  final String? errorMessage;
}

/// Pure-Dart Tier 1 extractor safe for background WorkManager and iOS
/// `BGAppRefreshTask` isolates (zero UI/WebView dependency).
class HttpPriceFetcher {
  HttpPriceFetcher({Dio? dio}) : _dio = dio ?? _createDefaultDio();

  final Dio _dio;

  static final RegExp _struckClassRx = RegExp(
    r'(?:old|was|original|regular|compare|list|strike|del|mrp)[-_ ]?(?:price|amount|cost)?|(?:price|amount|cost)[-_ ]?(?:old|was|original|regular|compare|strike|del|mrp)|line[-_]?through|strike[-_]?through',
    caseSensitive: false,
  );

  static final RegExp _badAncestorClassRx = RegExp(
    r'sponsor|related|carousel|p13n|recommend|upsell|cross-sell|emi|installment|saving|discount-pct|badge-off|shipping-threshold|unit-note|ship-note|cookie-banner|nav|footer|header|menu',
    caseSensitive: false,
  );

  static final RegExp _noiseTextRx = RegExp(
    r'^\s*(?:you\s+save|save\s+|emi\s|no[- ]cost\s+emi|free\s+(?:shipping|delivery)\s+over|\d+(?:\.\d+)?\s*(?:★|stars?|ratings?|reviews?)|only\s+\d+\s+left|\d+%\s*off|loading\b|fetching\b)\b',
    caseSensitive: false,
  );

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

  /// Fetches [url] with browser-like headers and extracts structured metadata
  /// and ranked price candidates cleanly in pure Dart.
  Future<HttpFetchOutcome> fetchPrice({
    required String url,
    required PriceTrackingConfig config,
    required bool desktopMode,
    String? fallbackCurrency,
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
      if (statusCode == 403 || statusCode == 429) {
        return HttpFetchOutcome.challenge('HTTP $statusCode');
      }
      if (statusCode >= 500) {
        return HttpFetchOutcome.failed('HTTP $statusCode');
      }
      if (statusCode < 200 || statusCode >= 400 || body.trim().isEmpty) {
        return HttpFetchOutcome.needsJs('Empty or non-200 HTTP $statusCode');
      }

      return _toOutcome(
        extractPageData(
          body,
          url: url,
          config: config,
          fallbackCurrency: fallbackCurrency,
        ),
      );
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
    String url = 'https://store.example.com/item',
    String? fallbackCurrency,
  }) {
    final pageData = extractPageData(
      htmlBody,
      url: url,
      config: config,
      fallbackCurrency: fallbackCurrency,
    );
    return _toOutcome(pageData);
  }

  HttpFetchOutcome _toOutcome(ExtractedPageData pageData) {
    if (pageData.isChallenge) {
      return HttpFetchOutcome.challenge('Bot challenge detected', pageData);
    }
    final best = pageData.bestCandidate;
    if (best == null) {
      return HttpFetchOutcome.needsJs(
        'No structured or CSS selector price found in static HTML',
        pageData,
      );
    }

    final oracle = pageData.candidates.cast<PriceCandidate?>().firstWhere(
      (c) =>
          c != null &&
          (c.source == 'json_ld' ||
              c.source == 'embedded_json' ||
              c.source == 'meta'),
      orElse: () => null,
    );

    return HttpFetchOutcome.success(
      ScrapedPriceResult(
        price: best.price.toString(),
        source: best.source,
        currency: best.currencyCode,
        availability: best.isOutOfStock || pageData.isOutOfStock
            ? 'OUT_OF_STOCK'
            : 'IN_STOCK',
        score: best.confidence,
        oraclePrice: oracle?.price.toString() ?? '',
      ),
      pageData: pageData,
    );
  }

  /// Extracts title, product image, website logo, currency, and confidence-ranked
  /// price candidates from [htmlBody].
  ExtractedPageData extractPageData(
    String htmlBody, {
    required String url,
    PriceTrackingConfig? config,
    String? fallbackCurrency,
  }) {
    final domain = DomainBrandHelper.cleanDomainForUrl(url);
    final brandName = DomainBrandHelper.brandNameForUrl(url);

    if (_looksLikeChallenge(htmlBody)) {
      return ExtractedPageData(
        url: url,
        domain: domain,
        brandName: brandName,
        detectedCurrency: CurrencyDetector.detect(
          pageUrl: url,
          fallbackCode: fallbackCurrency,
        ),
        isChallenge: true,
      );
    }

    final document = html_parser.parse(htmlBody);
    final jsonLdBlocks = _readJsonLdBlocks(document);

    final title = _extractTitle(document, jsonLdBlocks, brandName: brandName);
    final imageUrl = _extractProductImage(document, jsonLdBlocks, url: url);
    final siteLogoUrl = _extractSiteLogo(document, jsonLdBlocks, url: url);

    // Client-side hydration markers indicate SSR values may be placeholders
    // that only resolve to live pricing after JS execution.
    if (document.querySelector('[data-hydrating="true"]') != null) {
      return ExtractedPageData(
        url: url,
        domain: domain,
        brandName: brandName,
        detectedCurrency: CurrencyDetector.detect(
          pageUrl: url,
          fallbackCode: fallbackCurrency,
        ),
        title: title,
        imageUrl: imageUrl,
        siteLogoUrl: siteLogoUrl,
        candidates: const [],
        isOutOfStock: _detectPageOutOfStock(jsonLdBlocks),
        requiresJsRender: true,
      );
    }

    final rawCandidates = <PriceCandidate>[];

    // 1. Saved CSS selector candidates (highest priority when matching page).
    if (config != null && config.cssSelectors.isNotEmpty) {
      rawCandidates.addAll(
        _extractSavedSelectorCandidates(
          document,
          config.cssSelectors,
          url: url,
          fallbackCurrency: fallbackCurrency,
        ),
      );
    }

    // 2. JSON-LD Product / Offer / AggregateOffer (confidence 92).
    rawCandidates.addAll(
      _extractJsonLdCandidates(
        jsonLdBlocks,
        url: url,
        fallbackCurrency: fallbackCurrency,
      ),
    );

    // 3. Embedded Next.js / Shopify / Flipkart / WooCommerce JSON blobs (88).
    rawCandidates.addAll(
      _extractEmbeddedJsonCandidates(
        document,
        url: url,
        fallbackCurrency: fallbackCurrency,
      ),
    );

    // 4. OpenGraph / Microdata meta tags (confidence 85).
    rawCandidates.addAll(
      _extractMetaCandidates(
        document,
        url: url,
        fallbackCurrency: fallbackCurrency,
      ),
    );

    // 5. Split integer + fraction pattern (.a-price-whole + .a-price-fraction) (82).
    rawCandidates.addAll(
      _extractSplitWholeFractionCandidates(
        document,
        url: url,
        fallbackCurrency: fallbackCurrency,
      ),
    );

    // 6. Heuristic visible price DOM elements (only when no selector config or
    // to populate multi-candidate choice list cleanly).
    rawCandidates.addAll(
      _extractDomHeuristicCandidates(
        document,
        url: url,
        fallbackCurrency: fallbackCurrency,
      ),
    );

    final deduped = _dedupeAndRankCandidates(rawCandidates);
    final resolvedCurrency = deduped.isNotEmpty
        ? deduped.first.currencyCode
        : CurrencyDetector.detect(pageUrl: url, fallbackCode: fallbackCurrency);
    final anyOos =
        deduped.any((c) => c.isOutOfStock) ||
        _detectPageOutOfStock(jsonLdBlocks);

    return ExtractedPageData(
      url: url,
      domain: domain,
      brandName: brandName,
      detectedCurrency: resolvedCurrency,
      title: title,
      imageUrl: imageUrl,
      siteLogoUrl: siteLogoUrl,
      candidates: deduped,
      isOutOfStock: anyOos,
      requiresJsRender: deduped.isEmpty,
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

  List<Object?> _readJsonLdBlocks(dom.Document document) {
    final blocks = <Object?>[];
    for (final script in document.querySelectorAll(
      'script[type="application/ld+json"]',
    )) {
      final raw = script.text.trim();
      if (raw.isEmpty) continue;
      try {
        blocks.add(jsonDecode(raw));
      } catch (_) {}
    }
    return blocks;
  }

  String _extractTitle(
    dom.Document document,
    List<Object?> jsonLdBlocks, {
    required String brandName,
  }) {
    String? jsonLdName;
    void scanName(Object? node) {
      if (jsonLdName != null) return;
      if (node is List) {
        for (final item in node) {
          scanName(item);
        }
        return;
      }
      if (node is! Map) return;
      final type = node['@type']?.toString().toLowerCase() ?? '';
      if (type.contains('product')) {
        final n = node['name']?.toString().trim();
        if (n != null && n.isNotEmpty) {
          jsonLdName = n;
          return;
        }
      }
      for (final v in node.values) {
        if (v is Map || v is List) scanName(v);
      }
    }

    for (final b in jsonLdBlocks) {
      scanName(b);
    }
    if (jsonLdName != null && _isValidProductTitle(jsonLdName!)) {
      return _cleanTitle(jsonLdName!, brandName);
    }

    const explicitTitleSelectors =
        '#productTitle, [data-testid*="product-title"], '
        '[data-testid*="productTitle"], [itemprop="name"], '
        '[class*="product-title"], [class*="product_title"], '
        '[class*="productTitle"], [class*="pdp-title"]';
    for (final el in document.querySelectorAll(explicitTitleSelectors)) {
      if (el.localName?.toLowerCase() == 'meta' || _isInsideChrome(el)) {
        continue;
      }
      final t = el.text.replaceAll(RegExp(r'\s+'), ' ').trim();
      if (_isValidProductTitle(t)) {
        return _cleanTitle(t, brandName);
      }
    }

    for (final el in document.querySelectorAll('h1')) {
      if (_isInsideChrome(el)) continue;
      final t = el.text.replaceAll(RegExp(r'\s+'), ' ').trim();
      if (_isValidProductTitle(t)) {
        return _cleanTitle(t, brandName);
      }
    }

    final ogTitle =
        document
            .querySelector('meta[property="og:title"]')
            ?.attributes['content']
            ?.trim() ??
        document
            .querySelector('meta[name="twitter:title"]')
            ?.attributes['content']
            ?.trim();
    if (ogTitle != null && ogTitle.isNotEmpty) {
      return _cleanTitle(ogTitle, brandName);
    }

    final docTitle = document
        .querySelector('title')
        ?.text
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (docTitle != null && docTitle.isNotEmpty) {
      return _cleanTitle(docTitle, brandName);
    }
    return '';
  }

  static bool _isInsideChrome(dom.Element el) {
    dom.Element? cur = el;
    while (cur != null) {
      final tag = cur.localName?.toLowerCase() ?? '';
      if (tag == 'header' ||
          tag == 'nav' ||
          tag == 'footer' ||
          tag == 'aside') {
        return true;
      }
      final role = cur.attributes['role']?.toLowerCase() ?? '';
      if (role == 'banner' || role == 'navigation' || role == 'contentinfo') {
        return true;
      }
      final cls = cur.className;
      if (RegExp(
        r'(?:breadcrumb|navbar|site-header|site-footer|header-logo)',
        caseSensitive: false,
      ).hasMatch(cls)) {
        return true;
      }
      cur = cur.parent;
    }
    return false;
  }

  static bool _isValidProductTitle(String raw) {
    final s = raw.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (s.length < 2 || s.length > 200) return false;
    if (RegExp(r'^[\s₹$€£¥₩.,0-9%+\-–—★☆()\/]+$').hasMatch(s)) return false;
    if (RegExp(
      r'^(?:[₹$€£¥₩]|rs\.?|inr|usd|eur|gbp)\s*[\d,.\s]+$',
      caseSensitive: false,
    ).hasMatch(s)) {
      return false;
    }
    if (RegExp(
      r'^(?:buy now|add to cart|out of stock|in stock|free delivery|sold out|reviews?|\d+%?\s*off)$',
      caseSensitive: false,
    ).hasMatch(s)) {
      return false;
    }
    return true;
  }

  static String _cleanTitle(String raw, String brandName) {
    var s = raw.replaceAll(RegExp(r'\s+'), ' ').trim();
    // Strip trailing storefront suffixes (`| Amazon.in`, `- Flipkart`, `– Best Buy`).
    s = s.replaceAll(
      RegExp(
        r'\s*[:|\-–—]\s*(?:Buy\s+Online.*|Amazon(?:\.[a-z.]+)?|Flipkart(?:\.com)?|Walmart(?:\.com)?|Best\s*Buy|Target|eBay|Myntra|Croma)\s*$',
        caseSensitive: false,
      ),
      '',
    );
    if (brandName.isNotEmpty) {
      s = s.replaceAll(
        RegExp(
          '\\s*[:|\\-–—]\\s*${RegExp.escape(brandName)}\\s*\$',
          caseSensitive: false,
        ),
        '',
      );
    }
    return s.trim();
  }

  String _extractProductImage(
    dom.Document document,
    List<Object?> jsonLdBlocks, {
    required String url,
  }) {
    String? resolveUrl(String? raw) {
      if (raw == null) return null;
      final trimmed = raw.trim();
      if (trimmed.isEmpty || trimmed.startsWith('data:')) return null;
      try {
        final resolved = Uri.parse(url).resolve(trimmed);
        if (resolved.scheme == 'http' || resolved.scheme == 'https') {
          return resolved.toString();
        }
      } catch (_) {}
      return null;
    }

    String? jsonLdImage;
    void scanImage(Object? node) {
      if (jsonLdImage != null) return;
      if (node is List) {
        for (final item in node) {
          scanImage(item);
        }
        return;
      }
      if (node is! Map) return;
      final type = node['@type']?.toString().toLowerCase() ?? '';
      if (type.contains('product')) {
        final img = node['image'];
        if (img is String) {
          jsonLdImage = resolveUrl(img);
        } else if (img is List && img.isNotEmpty) {
          for (final entry in img) {
            if (entry is String) {
              jsonLdImage ??= resolveUrl(entry);
            } else if (entry is Map && entry['url'] != null) {
              jsonLdImage ??= resolveUrl(entry['url']?.toString());
            }
          }
        } else if (img is Map && img['url'] != null) {
          jsonLdImage = resolveUrl(img['url']?.toString());
        }
      }
      if (jsonLdImage == null) {
        for (final v in node.values) {
          if (v is Map || v is List) scanImage(v);
        }
      }
    }

    for (final b in jsonLdBlocks) {
      scanImage(b);
    }
    if (jsonLdImage != null) return jsonLdImage!;

    for (final sel in const [
      'meta[property="og:image:secure_url"]',
      'meta[property="og:image"]',
      'meta[name="twitter:image"]',
      'link[rel="image_src"]',
      'img[data-old-hires]',
      'img#landingImage',
    ]) {
      final el = document.querySelector(sel);
      if (el == null) continue;
      final raw =
          el.attributes['content'] ??
          el.attributes['href'] ??
          el.attributes['data-old-hires'] ??
          el.attributes['src'];
      final resolved = resolveUrl(raw);
      if (resolved != null) return resolved;
    }

    for (final img in document.querySelectorAll('img')) {
      final alt = (img.attributes['alt'] ?? '').toLowerCase();
      final cls = (img.attributes['class'] ?? '').toLowerCase();
      if (cls.contains('logo') ||
          cls.contains('icon') ||
          alt.contains('logo')) {
        continue;
      }
      final resolved = resolveUrl(
        img.attributes['src'] ?? img.attributes['data-src'],
      );
      if (resolved != null) return resolved;
    }
    return '';
  }

  String _extractSiteLogo(
    dom.Document document,
    List<Object?> jsonLdBlocks, {
    required String url,
  }) {
    String? resolveUrl(String? raw) {
      if (raw == null) return null;
      final trimmed = raw.trim();
      if (trimmed.isEmpty || trimmed.startsWith('data:')) return null;
      try {
        final resolved = Uri.parse(url).resolve(trimmed);
        if (resolved.scheme == 'http' || resolved.scheme == 'https') {
          return resolved.toString();
        }
      } catch (_) {}
      return null;
    }

    for (final sel in const [
      'link[rel="apple-touch-icon"]',
      'link[rel="apple-touch-icon-precomposed"]',
      'link[rel="icon"]',
      'link[rel="shortcut icon"]',
    ]) {
      final el = document.querySelector(sel);
      final resolved = resolveUrl(el?.attributes['href']);
      if (resolved != null) return resolved;
    }

    String? orgLogo;
    void scanOrgLogo(Object? node) {
      if (orgLogo != null) return;
      if (node is List) {
        for (final item in node) {
          scanOrgLogo(item);
        }
        return;
      }
      if (node is! Map) return;
      final logo = node['logo'];
      if (logo is String) {
        orgLogo = resolveUrl(logo);
      } else if (logo is Map && logo['url'] != null) {
        orgLogo = resolveUrl(logo['url']?.toString());
      }
      if (orgLogo == null) {
        for (final v in node.values) {
          if (v is Map || v is List) scanOrgLogo(v);
        }
      }
    }

    for (final b in jsonLdBlocks) {
      scanOrgLogo(b);
    }
    if (orgLogo != null) return orgLogo!;

    final baseUri = Uri.tryParse(url);
    if (baseUri != null && baseUri.host.isNotEmpty) {
      return '${baseUri.scheme}://${baseUri.host}/favicon.ico';
    }
    return '';
  }

  bool _detectPageOutOfStock(List<Object?> jsonLdBlocks) {
    var oos = false;
    void scan(Object? node) {
      if (oos) return;
      if (node is List) {
        for (final item in node) {
          scan(item);
        }
        return;
      }
      if (node is! Map) return;
      final avail = node['availability']?.toString().toLowerCase() ?? '';
      if (avail.contains('outofstock') || avail.contains('soldout')) {
        oos = true;
        return;
      }
      for (final v in node.values) {
        if (v is Map || v is List) scan(v);
      }
    }

    for (final b in jsonLdBlocks) {
      scan(b);
    }
    return oos;
  }

  List<PriceCandidate> _extractSavedSelectorCandidates(
    dom.Document document,
    List<String> selectors, {
    required String url,
    String? fallbackCurrency,
  }) {
    final out = <PriceCandidate>[];
    for (final selector in selectors) {
      final trimmed = selector.trim();
      if (trimmed.isEmpty) continue;
      try {
        for (final el in document.querySelectorAll(trimmed)) {
          final text = _cleanVisibleSaleText(el);
          final parsed = PriceCleaner.parsePrice(text);
          if (parsed == null) continue;
          final currency = CurrencyDetector.detect(
            rawText: text,
            pageUrl: url,
            fallbackCode: fallbackCurrency,
          );
          out.add(
            PriceCandidate(
              price: parsed,
              rawText: text,
              currencyCode: currency,
              source: 'dom',
              confidence: 78,
              cssSelector: trimmed,
              label: 'Selected Element',
            ),
          );
          break;
        }
      } catch (_) {}
    }
    return out;
  }

  List<PriceCandidate> _extractJsonLdCandidates(
    List<Object?> blocks, {
    required String url,
    String? fallbackCurrency,
  }) {
    final out = <PriceCandidate>[];
    void scan(Object? node) {
      if (node is List) {
        for (final item in node) {
          scan(item);
        }
        return;
      }
      if (node is! Map) return;

      final typeRaw = node['@type']?.toString().toLowerCase() ?? '';
      if (typeRaw.contains('offer') || typeRaw.contains('product')) {
        final rawPrice = node['price'] ?? node['lowPrice'] ?? node['highPrice'];
        final parsed = rawPrice == null
            ? null
            : PriceCleaner.parsePrice(rawPrice.toString());
        if (parsed != null) {
          final explicit = node['priceCurrency']?.toString().trim();
          final currency = CurrencyDetector.detect(
            explicitCode: explicit,
            rawText: rawPrice.toString(),
            pageUrl: url,
            fallbackCode: fallbackCurrency,
          );
          final avail = node['availability']?.toString().toLowerCase() ?? '';
          final oos = avail.contains('outofstock') || avail.contains('soldout');
          out.add(
            PriceCandidate(
              price: parsed,
              rawText: '$explicit $parsed'.trim(),
              currencyCode: currency,
              source: 'json_ld',
              confidence: 92,
              label: 'Structured Data (JSON-LD)',
              isOutOfStock: oos,
            ),
          );
        }
      }

      if (node['offers'] != null) scan(node['offers']);
      if (node['@graph'] != null) scan(node['@graph']);
      for (final value in node.values) {
        if (value is Map || value is List) scan(value);
      }
    }

    for (final b in blocks) {
      scan(b);
    }
    return out;
  }

  List<PriceCandidate> _extractEmbeddedJsonCandidates(
    dom.Document document, {
    required String url,
    String? fallbackCurrency,
  }) {
    final out = <PriceCandidate>[];

    // Next.js __NEXT_DATA__ and script state JSON objects.
    final nextScript = document.querySelector('script#__NEXT_DATA__');
    if (nextScript != null && nextScript.text.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(nextScript.text.trim());
        _scanGenericPriceJson(
          decoded,
          out,
          url: url,
          fallbackCurrency: fallbackCurrency,
          depth: 0,
        );
      } catch (_) {}
    }

    for (final script in document.querySelectorAll('script')) {
      final type = (script.attributes['type'] ?? '').toLowerCase();
      if (type == 'application/ld+json') continue;
      final raw = script.text;
      if (raw.length < 10 || raw.length > 250000) continue;

      // Shopify product JSON / meta.product patterns (prices often in cents or string).
      final shopifyCurrency = RegExp(r'"currency"\s*:\s*"([A-Z]{3})"')
          .firstMatch(raw)
          ?.group(1);

      for (final key in const [
        'sellingPrice',
        'finalPrice',
        'salePrice',
        'currentPrice',
        'offerPrice',
        'priceAmount',
      ]) {
        final m = RegExp(
          '"$key"\\s*:\\s*(?:\\{[^}]*"value"\\s*:\\s*)?"?(\\d+(?:\\.\\d{1,2})?)"?',
        ).firstMatch(raw);
        if (m != null) {
          final parsed = double.tryParse(m.group(1)!);
          if (parsed != null && parsed > 0) {
            out.add(
              PriceCandidate(
                price: parsed,
                rawText: m.group(1)!,
                currencyCode: CurrencyDetector.detect(
                  explicitCode: shopifyCurrency,
                  pageUrl: url,
                  fallbackCode: fallbackCurrency,
                ),
                source: 'embedded_json',
                confidence: 88,
                label: 'Page JSON State',
              ),
            );
            break;
          }
        }
      }
    }
    return out;
  }

  void _scanGenericPriceJson(
    Object? node,
    List<PriceCandidate> out, {
    required String url,
    String? fallbackCurrency,
    required int depth,
  }) {
    if (depth > 8 || out.length >= 6) return;
    if (node is List) {
      for (final item in node) {
        _scanGenericPriceJson(
          item,
          out,
          url: url,
          fallbackCurrency: fallbackCurrency,
          depth: depth + 1,
        );
      }
      return;
    }
    if (node is! Map) return;

    final currency =
        node['currency']?.toString() ?? node['priceCurrency']?.toString();
    for (final key in const [
      'currentPrice',
      'salePrice',
      'sellingPrice',
      'finalPrice',
      'price',
    ]) {
      final val = node[key];
      double? parsed;
      if (val is num) {
        parsed = val.toDouble();
      } else if (val is String) {
        parsed = PriceCleaner.parsePrice(val);
      } else if (val is Map && val['value'] != null) {
        parsed = PriceCleaner.parsePrice(val['value'].toString());
      }
      if (parsed != null && parsed > 0 && parsed < 1e8) {
        out.add(
          PriceCandidate(
            price: parsed,
            rawText: '$parsed',
            currencyCode: CurrencyDetector.detect(
              explicitCode: currency,
              pageUrl: url,
              fallbackCode: fallbackCurrency,
            ),
            source: 'embedded_json',
            confidence: 88,
            label: 'App State Data',
          ),
        );
        return;
      }
    }

    for (final v in node.values) {
      if (v is Map || v is List) {
        _scanGenericPriceJson(
          v,
          out,
          url: url,
          fallbackCurrency: fallbackCurrency,
          depth: depth + 1,
        );
      }
    }
  }

  List<PriceCandidate> _extractMetaCandidates(
    dom.Document document, {
    required String url,
    String? fallbackCurrency,
  }) {
    final out = <PriceCandidate>[];
    const selectors = [
      'meta[property="product:price:amount"]',
      'meta[property="og:price:amount"]',
      'meta[name="twitter:data1"]',
      'meta[itemprop="price"]',
      '[itemprop="price"]',
    ];

    final explicitCurrency =
        document
            .querySelector('meta[property="product:price:currency"]')
            ?.attributes['content'] ??
        document
            .querySelector('meta[property="og:price:currency"]')
            ?.attributes['content'] ??
        document
            .querySelector('[itemprop="priceCurrency"]')
            ?.attributes['content'];

    for (final selector in selectors) {
      for (final el in document.querySelectorAll(selector)) {
        final candidateText = el.attributes['content'] ?? el.text;
        final parsed = PriceCleaner.parsePrice(candidateText);
        if (parsed == null) continue;
        final currency = CurrencyDetector.detect(
          explicitCode: explicitCurrency,
          rawText: candidateText,
          pageUrl: url,
          fallbackCode: fallbackCurrency,
        );
        out.add(
          PriceCandidate(
            price: parsed,
            rawText: candidateText.trim(),
            currencyCode: currency,
            source: 'meta',
            confidence: 85,
            label: 'Page Meta Tag',
          ),
        );
      }
    }
    return out;
  }

  List<PriceCandidate> _extractSplitWholeFractionCandidates(
    dom.Document document, {
    required String url,
    String? fallbackCurrency,
  }) {
    final out = <PriceCandidate>[];
    for (final container in document.querySelectorAll('.a-price')) {
      if (_isStruckElement(container) || _inBadAncestor(container)) continue;
      if ((container.attributes['class'] ?? '').contains('a-text-price')) {
        continue;
      }
      final wholeEl = container.querySelector('.a-price-whole');
      if (wholeEl == null) continue;
      final symText =
          container.querySelector('.a-price-symbol')?.text.trim() ?? '';
      final wholeDigits = wholeEl.text.replaceAll(RegExp(r'[^0-9]'), '');
      final fracDigits =
          container
              .querySelector('.a-price-fraction')
              ?.text
              .replaceAll(RegExp(r'[^0-9]'), '') ??
          '';
      if (wholeDigits.isEmpty) continue;
      final combined = fracDigits.isNotEmpty
          ? '$wholeDigits.$fracDigits'
          : wholeDigits;
      final parsed = double.tryParse(combined);
      if (parsed == null || parsed <= 0) continue;

      final currency = CurrencyDetector.detect(
        rawText: '$symText $combined',
        pageUrl: url,
        fallbackCode: fallbackCurrency,
      );
      out.add(
        PriceCandidate(
          price: parsed,
          rawText: '$symText$combined',
          currencyCode: currency,
          source: 'dom',
          confidence: 82,
          cssSelector: '.a-price .a-price-whole',
          label: 'Store Price Display',
        ),
      );
    }
    return out;
  }

  List<PriceCandidate> _extractDomHeuristicCandidates(
    dom.Document document, {
    required String url,
    String? fallbackCurrency,
  }) {
    final out = <PriceCandidate>[];
    final nodes = document.querySelectorAll(
      'span, div, p, b, strong, ins, bdi, data, td',
    );
    var scanned = 0;

    for (final el in nodes) {
      if (scanned >= 35) break;
      if (_isStruckElement(el) || _inBadAncestor(el)) continue;

      final text = _cleanVisibleSaleText(el);
      if (text.isEmpty || text.length > 85 || _noiseTextRx.hasMatch(text)) {
        continue;
      }

      final tokens = PriceCleaner.extractPriceTokens(text)
          .where((t) => t.hasCurrencyMarker && !t.inSavingsOrDiscountContext)
          .toList();
      if (tokens.isEmpty) continue;

      // Skip broad container elements that repeat an inner child's exact price.
      if (el.children.any((c) {
        final childText = _cleanVisibleSaleText(c);
        return childText.isNotEmpty &&
            PriceCleaner.extractPriceTokens(
              childText,
            ).any((t) => t.hasCurrencyMarker && t.value == tokens.first.value);
      })) {
        continue;
      }

      scanned++;
      final firstToken = tokens.first;
      final currency = CurrencyDetector.detect(
        rawText: text,
        pageUrl: url,
        fallbackCode: fallbackCurrency,
      );

      final clsAndId = '${el.attributes['class'] ?? ''} ${el.id}'.toLowerCase();
      var confidence = 60;
      if (clsAndId.contains('price') ||
          clsAndId.contains('amount') ||
          clsAndId.contains('big-pr')) {
        confidence += 16;
      }
      if (el.localName == 'ins' ||
          clsAndId.contains('sale') ||
          clsAndId.contains('special')) {
        confidence += 6;
      }

      out.add(
        PriceCandidate(
          price: firstToken.value,
          rawText: text,
          currencyCode: currency,
          source: 'dom',
          confidence: confidence.clamp(10, 84),
          cssSelector: _simpleSelectorFor(el),
          label: 'Detected Page Price',
        ),
      );
    }
    return out;
  }

  List<PriceCandidate> _dedupeAndRankCandidates(
    List<PriceCandidate> rawCandidates,
  ) {
    // Boost saved/DOM candidate confidence when structured oracle confirms within 2%.
    final oracles = rawCandidates
        .where(
          (c) =>
              c.source == 'json_ld' ||
              c.source == 'embedded_json' ||
              c.source == 'meta',
        )
        .toList();

    final scored = rawCandidates.map((c) {
      if (c.source == 'dom' && oracles.isNotEmpty) {
        final agrees = oracles.any(
          (o) => o.price > 0 && (c.price - o.price).abs() / o.price <= 0.02,
        );
        if (agrees) {
          return PriceCandidate(
            price: c.price,
            rawText: c.rawText,
            currencyCode: c.currencyCode,
            source: c.source,
            confidence: (c.confidence + 18).clamp(0, 96),
            cssSelector: c.cssSelector,
            label: c.label,
            isOutOfStock: c.isOutOfStock,
          );
        }
      }
      return c;
    }).toList();

    final byKey = <String, PriceCandidate>{};
    for (final c in scored) {
      final rounded = (c.price * 100).round();
      final key = '$rounded|${c.currencyCode}';
      final prev = byKey[key];
      if (prev == null || c.confidence > prev.confidence) {
        byKey[key] = c;
      }
    }

    final list = byKey.values.toList()
      ..sort((a, b) => b.confidence.compareTo(a.confidence));
    return list;
  }

  String _cleanVisibleSaleText(dom.Element el) {
    final buf = StringBuffer();
    void walk(dom.Node node) {
      if (node.nodeType == dom.Node.TEXT_NODE) {
        buf.write(' ${node.text} ');
        return;
      }
      if (node is dom.Element) {
        if (_isStruckElement(node) || _isHiddenElement(node)) return;
        for (final child in node.nodes) {
          walk(child);
        }
      }
    }

    walk(el);
    return buf
        .toString()
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAll(RegExp(r'(\d)\s+\.\s+(\d{1,2})\b'), r'$1.$2')
        .trim();
  }

  static bool _isHiddenElement(dom.Element el) {
    final cls = (el.attributes['class'] ?? '').toLowerCase();
    final style = (el.attributes['style'] ?? '').toLowerCase();
    return cls.contains('sr-only') ||
        cls.contains('visually-hidden') ||
        cls.contains('a-offscreen') ||
        style.contains('display:none') ||
        style.contains('display: none') ||
        style.contains('visibility:hidden');
  }

  static bool _isStruckElement(dom.Element el) {
    dom.Element? cur = el;
    for (var depth = 0; cur != null && depth < 5; depth++) {
      final tag = cur.localName?.toLowerCase() ?? '';
      if (tag == 'del' || tag == 's' || tag == 'strike') return true;
      final cls = cur.attributes['class'] ?? '';
      final style = (cur.attributes['style'] ?? '').toLowerCase();
      if (_struckClassRx.hasMatch(cls) || style.contains('line-through')) {
        return true;
      }
      cur = cur.parent;
    }
    return false;
  }

  static bool _inBadAncestor(dom.Element el) {
    dom.Element? cur = el;
    for (var depth = 0; cur != null && depth < 6; depth++) {
      final cls = cur.attributes['class'] ?? '';
      final id = cur.id;
      final role = (cur.attributes['role'] ?? '').toLowerCase();
      if (role == 'dialog' ||
          role == 'banner' ||
          role == 'navigation' ||
          role == 'contentinfo' ||
          _badAncestorClassRx.hasMatch(cls) ||
          _badAncestorClassRx.hasMatch(id)) {
        return true;
      }
      cur = cur.parent;
    }
    return false;
  }

  static String? _simpleSelectorFor(dom.Element el) {
    final tag = el.localName ?? 'span';
    if (el.id.trim().isNotEmpty) return '#${el.id.trim()}';
    final cls = (el.attributes['class'] ?? '').trim();
    if (cls.isNotEmpty) {
      final first = cls.split(RegExp(r'\s+')).first;
      return '$tag.$first';
    }
    return tag;
  }
}
