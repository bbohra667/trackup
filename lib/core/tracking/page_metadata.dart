import 'package:flutter/foundation.dart';

/// A single extracted price candidate with confidence score (`0..100`) and provenance.
@immutable
class PriceCandidate {
  const PriceCandidate({
    required this.price,
    required this.rawText,
    required this.currencyCode,
    required this.source,
    required this.confidence,
    this.cssSelector,
    this.label,
    this.isOutOfStock = false,
  });

  final double price;
  final String rawText;
  final String currencyCode;
  final String source;
  final int confidence;
  final String? cssSelector;
  final String? label;
  final bool isOutOfStock;
}

/// Complete structured metadata and ranked price candidates extracted from a page.
@immutable
class ExtractedPageData {
  const ExtractedPageData({
    required this.url,
    required this.domain,
    required this.brandName,
    required this.detectedCurrency,
    this.title = '',
    this.imageUrl = '',
    this.siteLogoUrl = '',
    this.candidates = const [],
    this.isChallenge = false,
    this.isOutOfStock = false,
    this.requiresJsRender = false,
  });

  final String url;
  final String domain;
  final String brandName;
  final String detectedCurrency;
  final String title;
  final String imageUrl;
  final String siteLogoUrl;
  final List<PriceCandidate> candidates;
  final bool isChallenge;
  final bool isOutOfStock;
  final bool requiresJsRender;

  PriceCandidate? get bestCandidate =>
      candidates.isEmpty ? null : candidates.first;
}

/// Extracts clean storefront brand names and domains from product URLs.
abstract final class DomainBrandHelper {
  static const Map<String, String> _knownBrands = {
    'flipkart.com': 'Flipkart',
    'amazon.in': 'Amazon',
    'amazon.com': 'Amazon',
    'amazon.co.uk': 'Amazon',
    'amazon.de': 'Amazon',
    'amazon.fr': 'Amazon',
    'amazon.it': 'Amazon',
    'amazon.es': 'Amazon',
    'amazon.ca': 'Amazon',
    'amazon.com.au': 'Amazon',
    'amazon.co.jp': 'Amazon',
    'amazon.ae': 'Amazon',
    'myntra.com': 'Myntra',
    'ajio.com': 'AJIO',
    'nykaa.com': 'Nykaa',
    'croma.com': 'Croma',
    'meesho.com': 'Meesho',
    'tatacliq.com': 'Tata CLiQ',
    'reliancedigital.in': 'Reliance Digital',
    'bestbuy.com': 'Best Buy',
    'bestbuy.ca': 'Best Buy',
    'walmart.com': 'Walmart',
    'target.com': 'Target',
    'ebay.com': 'eBay',
    'ebay.co.uk': 'eBay',
    'apple.com': 'Apple',
    'ikea.com': 'IKEA',
    'nike.com': 'Nike',
    'adidas.com': 'Adidas',
    'etsy.com': 'Etsy',
    'aliexpress.com': 'AliExpress',
    'newegg.com': 'Newegg',
    'bhphotovideo.com': 'B&H Photo',
    'store.steampowered.com': 'Steam',
    'steampowered.com': 'Steam',
    'costco.com': 'Costco',
    'homedepot.com': 'Home Depot',
    'lowes.com': "Lowe's",
    'zara.com': 'Zara',
    'hm.com': 'H&M',
    'uniqlo.com': 'Uniqlo',
    'sephora.com': 'Sephora',
  };

  static const Set<String> _multiPartTlds = {
    'co.uk',
    'co.jp',
    'co.in',
    'com.au',
    'com.br',
    'com.mx',
    'com.tr',
    'co.za',
    'co.nz',
    'com.sg',
  };

  /// Returns normalized host without leading `www.` or `m.` subdomain.
  static String cleanDomainForUrl(String url) {
    final host = (Uri.tryParse(url.trim())?.host ?? url).toLowerCase();
    for (final prefix in const ['www.', 'm.', 'shop.']) {
      if (host.startsWith(prefix) && host.length > prefix.length) {
        return host.substring(prefix.length);
      }
    }
    return host;
  }

  /// Returns a human-friendly store/group name (e.g. `"Flipkart"`, `"Amazon"`).
  static String brandNameForUrl(String url) {
    final host = (Uri.tryParse(url.trim())?.host ?? url).toLowerCase();
    final stripped = host.startsWith('www.') ? host.substring(4) : host;
    for (final entry in _knownBrands.entries) {
      if (stripped == entry.key || stripped.endsWith('.${entry.key}')) {
        return entry.value;
      }
    }

    final clean = cleanDomainForUrl(url);
    if (clean.isEmpty) return 'Store';
    if (RegExp(r'^\d{1,3}(\.\d{1,3}){3}$').hasMatch(clean)) {
      return clean;
    }
    final parts = clean.split('.').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return 'Store';

    var root = parts.first;
    if (parts.length >= 3) {
      final lastTwo = '${parts[parts.length - 2]}.${parts.last}';
      root = _multiPartTlds.contains(lastTwo)
          ? parts[parts.length - 3]
          : parts[parts.length - 2];
    } else if (parts.length == 2) {
      root = parts.first;
    }

    if (root.isEmpty) return 'Store';
    return root[0].toUpperCase() + root.substring(1);
  }
}
