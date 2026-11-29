import 'supported_currencies.dart';

/// Multi-signal currency detector resolving ISO 4217 currency codes from
/// explicit metadata, currency symbols/tokens, and domain/TLD heuristics.
abstract final class CurrencyDetector {
  static const Map<String, String> _unambiguousSymbolToCode = {
    'AU\$': 'AUD',
    'CA\$': 'CAD',
    'NZ\$': 'NZD',
    'HK\$': 'HKD',
    'SG\$': 'SGD',
    'MX\$': 'MXN',
    'NT\$': 'TWD',
    'US\$': 'USD',
    'A\$': 'AUD',
    'C\$': 'CAD',
    'S\$': 'SGD',
    'R\$': 'BRL',
    'GH₵': 'GHS',
    'KSh': 'KES',
    'CHF': 'CHF',
    'AED': 'AED',
    'SAR': 'SAR',
    'QAR': 'QAR',
    'KWD': 'KWD',
    'BHD': 'BHD',
    'OMR': 'OMR',
    'JOD': 'JOD',
    'EGP': 'EGP',
    'MAD': 'MAD',
    'PKR': 'PKR',
    'INR': 'INR',
    'EUR': 'EUR',
    'GBP': 'GBP',
    'USD': 'USD',
    'JPY': 'JPY',
    'CNY': 'CNY',
    'KRW': 'KRW',
    'TRY': 'TRY',
    'RUB': 'RUB',
    'PLN': 'PLN',
    'SEK': 'SEK',
    'NOK': 'NOK',
    'DKK': 'DKK',
    'VND': 'VND',
    'PHP': 'PHP',
    'THB': 'THB',
    'IDR': 'IDR',
    'MYR': 'MYR',
    'ZAR': 'ZAR',
    'NGN': 'NGN',
    'ILS': 'ILS',
    'E£': 'EGP',
    '₺': 'TRY',
    '₹': 'INR',
    '€': 'EUR',
    '£': 'GBP',
    '₩': 'KRW',
    '₽': 'RUB',
    '₫': 'VND',
    '₱': 'PHP',
    '฿': 'THB',
    '₦': 'NGN',
    '₵': 'GHS',
    '₪': 'ILS',
    '₴': 'UAH',
    'zł': 'PLN',
    'Rp': 'IDR',
    'RM': 'MYR',
    'د.إ': 'AED',
    'ر.س': 'SAR',
    'د.ك': 'KWD',
  };

  static final List<MapEntry<String, String>> _sortedSymbols = () {
    final entries = _unambiguousSymbolToCode.entries.toList()
      ..sort((a, b) => b.key.length.compareTo(a.key.length));
    return entries;
  }();

  static const Map<String, String> _knownRetailerHosts = {
    'flipkart.com': 'INR',
    'amazon.in': 'INR',
    'myntra.com': 'INR',
    'croma.com': 'INR',
    'nykaa.com': 'INR',
    'meesho.com': 'INR',
    'reliancedigital.in': 'INR',
    'ajio.com': 'INR',
    'tatacliq.com': 'INR',
    'amazon.co.uk': 'GBP',
    'argos.co.uk': 'GBP',
    'currys.co.uk': 'GBP',
    'johnlewis.com': 'GBP',
    'amazon.de': 'EUR',
    'amazon.fr': 'EUR',
    'amazon.it': 'EUR',
    'amazon.es': 'EUR',
    'amazon.nl': 'EUR',
    'mediamarkt.de': 'EUR',
    'fnac.com': 'EUR',
    'amazon.co.jp': 'JPY',
    'rakuten.co.jp': 'JPY',
    'amazon.ca': 'CAD',
    'bestbuy.ca': 'CAD',
    'amazon.com.au': 'AUD',
    'jbhifi.com.au': 'AUD',
    'amazon.com.br': 'BRL',
    'mercadolivre.com.br': 'BRL',
    'amazon.com.mx': 'MXN',
    'amazon.ae': 'AED',
    'noon.com': 'AED',
    'amazon.sa': 'SAR',
    'amazon.sg': 'SGD',
    'shopee.sg': 'SGD',
    'daraz.pk': 'PKR',
    'amazon.com.tr': 'TRY',
    'trendyol.com': 'TRY',
    'coupang.com': 'KRW',
    'galaxus.ch': 'CHF',
    'digitec.ch': 'CHF',
  };

  static const Map<String, String> _tldToCurrency = {
    'in': 'INR',
    'uk': 'GBP',
    'de': 'EUR',
    'fr': 'EUR',
    'it': 'EUR',
    'es': 'EUR',
    'nl': 'EUR',
    'be': 'EUR',
    'at': 'EUR',
    'ie': 'EUR',
    'pt': 'EUR',
    'fi': 'EUR',
    'gr': 'EUR',
    'jp': 'JPY',
    'cn': 'CNY',
    'kr': 'KRW',
    'ca': 'CAD',
    'au': 'AUD',
    'nz': 'NZD',
    'sg': 'SGD',
    'hk': 'HKD',
    'tw': 'TWD',
    'br': 'BRL',
    'mx': 'MXN',
    'ch': 'CHF',
    'se': 'SEK',
    'no': 'NOK',
    'dk': 'DKK',
    'pl': 'PLN',
    'tr': 'TRY',
    'ae': 'AED',
    'sa': 'SAR',
    'pk': 'PKR',
    'id': 'IDR',
    'my': 'MYR',
    'th': 'THB',
    'vn': 'VND',
    'ph': 'PHP',
    'za': 'ZAR',
    'il': 'ILS',
    'ng': 'NGN',
    'ke': 'KES',
    'eg': 'EGP',
    'ru': 'RUB',
    'ua': 'UAH',
  };

  /// Resolves the ISO 4217 currency code from [explicitCode], currency markers
  /// in [rawText], domain/TLD in [pageUrl], or [fallbackCode] (`'USD'`).
  static String detect({
    String? explicitCode,
    String? rawText,
    String? pageUrl,
    String? fallbackCode,
  }) {
    final normalizedExplicit = explicitCode?.trim().toUpperCase() ?? '';
    if (normalizedExplicit.length == 3 &&
        SupportedCurrencies.all.any((c) => c.code == normalizedExplicit)) {
      return normalizedExplicit;
    }

    final text = (rawText ?? '').trim();
    final host = _normalizedHost(pageUrl);

    if (text.isNotEmpty) {
      for (final entry in _sortedSymbols) {
        final sym = entry.key;
        final isAlpha = RegExp(r'^[A-Za-z]+$').hasMatch(sym);
        if (isAlpha) {
          final rx = RegExp(
            '(?:^|[^A-Za-z])${RegExp.escape(sym)}(?=[^A-Za-z]|\$)',
          );
          if (rx.hasMatch(text)) return entry.value;
        } else {
          if (text.contains(sym)) return entry.value;
        }
      }

      // Ambiguous markers disambiguated by site host/TLD.
      if (RegExp(
        r'(?:^|\s)Rs\.?(?=\s|\d)',
        caseSensitive: false,
      ).hasMatch(text)) {
        if (host.endsWith('.pk')) return 'PKR';
        if (host.endsWith('.lk')) return 'LKR';
        if (host.endsWith('.np')) return 'NPR';
        return 'INR';
      }
      if (text.contains('¥') || text.contains('￥')) {
        if (host.endsWith('.cn') ||
            host.contains('aliexpress') ||
            host.contains('taobao')) {
          return 'CNY';
        }
        return 'JPY';
      }
      if (RegExp(r'(?:^|\d|\s)kr\b', caseSensitive: false).hasMatch(text)) {
        if (host.endsWith('.no')) return 'NOK';
        if (host.endsWith('.dk')) return 'DKK';
        return 'SEK';
      }
      if (text.contains(r'$')) {
        if (host.endsWith('.ca')) return 'CAD';
        if (host.endsWith('.au')) return 'AUD';
        if (host.endsWith('.nz')) return 'NZD';
        if (host.endsWith('.sg')) return 'SGD';
        if (host.endsWith('.hk')) return 'HKD';
        if (host.endsWith('.mx')) return 'MXN';
        if (host.endsWith('.tw')) return 'TWD';
        return 'USD';
      }
    }

    final hostCurrency = currencyForHost(host);
    if (hostCurrency != null) return hostCurrency;

    final fb = fallbackCode?.trim().toUpperCase() ?? '';
    if (fb.isNotEmpty && SupportedCurrencies.all.any((c) => c.code == fb)) {
      return fb;
    }
    return 'USD';
  }

  static String? currencyForUrl(String? url) {
    final host = _normalizedHost(url);
    return currencyForHost(host);
  }

  static String? currencyForHost(String host) {
    if (host.isEmpty) return null;
    for (final entry in _knownRetailerHosts.entries) {
      if (host == entry.key || host.endsWith('.${entry.key}')) {
        return entry.value;
      }
    }
    final parts = host.split('.');
    if (parts.length >= 2) {
      final tld = parts.last;
      if (_tldToCurrency.containsKey(tld)) {
        return _tldToCurrency[tld];
      }
    }
    return null;
  }

  static String _normalizedHost(String? url) {
    if (url == null || url.trim().isEmpty) return '';
    final host = (Uri.tryParse(url.trim())?.host ?? url).toLowerCase();
    return host.startsWith('www.') ? host.substring(4) : host;
  }
}
