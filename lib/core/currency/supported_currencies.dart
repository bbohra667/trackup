import 'package:intl/intl.dart';

/// Metadata for a supported price-tracking currency.
class SupportedCurrency {
  const SupportedCurrency({
    required this.code,
    required this.symbol,
    required this.name,
    this.decimalDigits = 2,
    this.aliases = const [],
  });

  final String code;
  final String symbol;
  final String name;
  final int decimalDigits;
  final List<String> aliases;

  /// All raw markers matched in DOM strings (ISO code, symbol, and aliases).
  List<String> get tokens => [code, symbol, ...aliases];
}

/// Registry of all 54 supported currencies, locale defaults, formatting, and
/// longest-first regex alternation builder.
abstract final class SupportedCurrencies {
  static const List<SupportedCurrency> all = [
    SupportedCurrency(
      code: 'USD',
      symbol: r'$',
      name: 'US Dollar',
      aliases: [r'US$'],
    ),
    SupportedCurrency(code: 'EUR', symbol: '€', name: 'Euro', aliases: ['EUR']),
    SupportedCurrency(code: 'GBP', symbol: '£', name: 'British Pound'),
    SupportedCurrency(
      code: 'JPY',
      symbol: '¥',
      name: 'Japanese Yen',
      decimalDigits: 0,
      aliases: ['￥'],
    ),
    SupportedCurrency(
      code: 'CNY',
      symbol: '¥',
      name: 'Chinese Yuan',
      aliases: ['RMB', '元'],
    ),
    SupportedCurrency(
      code: 'INR',
      symbol: '₹',
      name: 'Indian Rupee',
      aliases: ['Rs.', 'Rs'],
    ),
    SupportedCurrency(
      code: 'PKR',
      symbol: 'Rs',
      name: 'Pakistani Rupee',
      aliases: ['Rs.', '₨'],
    ),
    SupportedCurrency(
      code: 'BDT',
      symbol: '৳',
      name: 'Bangladeshi Taka',
      aliases: ['Tk'],
    ),
    SupportedCurrency(
      code: 'LKR',
      symbol: 'Rs',
      name: 'Sri Lankan Rupee',
      aliases: ['LKR', 'Rs.'],
    ),
    SupportedCurrency(
      code: 'NPR',
      symbol: 'Rs',
      name: 'Nepalese Rupee',
      aliases: ['NPR', 'Rs.'],
    ),
    SupportedCurrency(
      code: 'AUD',
      symbol: r'A$',
      name: 'Australian Dollar',
      aliases: [r'AU$'],
    ),
    SupportedCurrency(
      code: 'CAD',
      symbol: r'CA$',
      name: 'Canadian Dollar',
      aliases: [r'C$'],
    ),
    SupportedCurrency(code: 'NZD', symbol: r'NZ$', name: 'New Zealand Dollar'),
    SupportedCurrency(code: 'SGD', symbol: r'S$', name: 'Singapore Dollar'),
    SupportedCurrency(code: 'HKD', symbol: r'HK$', name: 'Hong Kong Dollar'),
    SupportedCurrency(
      code: 'TWD',
      symbol: r'NT$',
      name: 'New Taiwan Dollar',
      decimalDigits: 0,
    ),
    SupportedCurrency(
      code: 'CHF',
      symbol: 'CHF',
      name: 'Swiss Franc',
      aliases: ['Fr.'],
    ),
    SupportedCurrency(code: 'SEK', symbol: 'kr', name: 'Swedish Krona'),
    SupportedCurrency(code: 'NOK', symbol: 'kr', name: 'Norwegian Krone'),
    SupportedCurrency(code: 'DKK', symbol: 'kr', name: 'Danish Krone'),
    SupportedCurrency(
      code: 'KRW',
      symbol: '₩',
      name: 'South Korean Won',
      decimalDigits: 0,
    ),
    SupportedCurrency(code: 'MYR', symbol: 'RM', name: 'Malaysian Ringgit'),
    SupportedCurrency(code: 'THB', symbol: '฿', name: 'Thai Baht'),
    SupportedCurrency(
      code: 'IDR',
      symbol: 'Rp',
      name: 'Indonesian Rupiah',
      decimalDigits: 0,
    ),
    SupportedCurrency(code: 'PHP', symbol: '₱', name: 'Philippine Peso'),
    SupportedCurrency(
      code: 'VND',
      symbol: '₫',
      name: 'Vietnamese Dong',
      decimalDigits: 0,
    ),
    SupportedCurrency(code: 'TRY', symbol: '₺', name: 'Turkish Lira'),
    SupportedCurrency(code: 'RUB', symbol: '₽', name: 'Russian Ruble'),
    SupportedCurrency(code: 'UAH', symbol: '₴', name: 'Ukrainian Hryvnia'),
    SupportedCurrency(
      code: 'UZS',
      symbol: 'soʻm',
      name: 'Uzbekistani Som',
      aliases: ["so'm", 'сум'],
    ),
    SupportedCurrency(code: 'PLN', symbol: 'zł', name: 'Polish Zloty'),
    SupportedCurrency(code: 'CZK', symbol: 'Kč', name: 'Czech Koruna'),
    SupportedCurrency(
      code: 'HUF',
      symbol: 'Ft',
      name: 'Hungarian Forint',
      decimalDigits: 0,
    ),
    SupportedCurrency(code: 'RON', symbol: 'lei', name: 'Romanian Leu'),
    SupportedCurrency(code: 'BRL', symbol: r'R$', name: 'Brazilian Real'),
    SupportedCurrency(code: 'MXN', symbol: r'Mex$', name: 'Mexican Peso'),
    SupportedCurrency(code: 'ARS', symbol: r'ARS$', name: 'Argentine Peso'),
    SupportedCurrency(
      code: 'CLP',
      symbol: r'CLP$',
      name: 'Chilean Peso',
      decimalDigits: 0,
    ),
    SupportedCurrency(
      code: 'COP',
      symbol: r'COL$',
      name: 'Colombian Peso',
      decimalDigits: 0,
    ),
    SupportedCurrency(
      code: 'PEN',
      symbol: 'S/',
      name: 'Peruvian Sol',
      aliases: ['S/.'],
    ),
    SupportedCurrency(
      code: 'AED',
      symbol: 'AED',
      name: 'UAE Dirham',
      aliases: ['د.إ'],
    ),
    SupportedCurrency(
      code: 'SAR',
      symbol: 'SAR',
      name: 'Saudi Riyal',
      aliases: ['ر.س'],
    ),
    SupportedCurrency(
      code: 'QAR',
      symbol: 'QAR',
      name: 'Qatari Riyal',
      aliases: ['ر.ق'],
    ),
    SupportedCurrency(
      code: 'KWD',
      symbol: 'KWD',
      name: 'Kuwaiti Dinar',
      decimalDigits: 3,
      aliases: ['د.ك'],
    ),
    SupportedCurrency(
      code: 'BHD',
      symbol: 'BHD',
      name: 'Bahraini Dinar',
      decimalDigits: 3,
      aliases: ['د.ب'],
    ),
    SupportedCurrency(
      code: 'OMR',
      symbol: 'OMR',
      name: 'Omani Rial',
      decimalDigits: 3,
      aliases: ['ر.ع.'],
    ),
    SupportedCurrency(
      code: 'JOD',
      symbol: 'JOD',
      name: 'Jordanian Dinar',
      decimalDigits: 3,
      aliases: ['د.أ'],
    ),
    SupportedCurrency(code: 'ILS', symbol: '₪', name: 'Israeli New Shekel'),
    SupportedCurrency(
      code: 'EGP',
      symbol: 'EGP',
      name: 'Egyptian Pound',
      aliases: ['ج.م', r'E£'],
    ),
    SupportedCurrency(code: 'ZAR', symbol: 'R', name: 'South African Rand'),
    SupportedCurrency(code: 'NGN', symbol: '₦', name: 'Nigerian Naira'),
    SupportedCurrency(code: 'KES', symbol: 'KSh', name: 'Kenyan Shilling'),
    SupportedCurrency(
      code: 'GHS',
      symbol: '₵',
      name: 'Ghanaian Cedi',
      aliases: ['GH₵'],
    ),
    SupportedCurrency(
      code: 'MAD',
      symbol: 'MAD',
      name: 'Moroccan Dirham',
      aliases: ['د.م.'],
    ),
  ];

  static final Map<String, SupportedCurrency> _byCode = {
    for (final c in all) c.code: c,
  };

  static const Map<String, String> _countryToCurrency = {
    'US': 'USD',
    'DE': 'EUR',
    'FR': 'EUR',
    'ES': 'EUR',
    'IT': 'EUR',
    'NL': 'EUR',
    'BE': 'EUR',
    'AT': 'EUR',
    'IE': 'EUR',
    'PT': 'EUR',
    'FI': 'EUR',
    'GR': 'EUR',
    'GB': 'GBP',
    'UK': 'GBP',
    'JP': 'JPY',
    'CN': 'CNY',
    'IN': 'INR',
    'PK': 'PKR',
    'BD': 'BDT',
    'LK': 'LKR',
    'NP': 'NPR',
    'AU': 'AUD',
    'CA': 'CAD',
    'NZ': 'NZD',
    'SG': 'SGD',
    'HK': 'HKD',
    'TW': 'TWD',
    'CH': 'CHF',
    'SE': 'SEK',
    'NO': 'NOK',
    'DK': 'DKK',
    'KR': 'KRW',
    'MY': 'MYR',
    'TH': 'THB',
    'ID': 'IDR',
    'PH': 'PHP',
    'VN': 'VND',
    'TR': 'TRY',
    'RU': 'RUB',
    'UA': 'UAH',
    'UZ': 'UZS',
    'PL': 'PLN',
    'CZ': 'CZK',
    'HU': 'HUF',
    'RO': 'RON',
    'BR': 'BRL',
    'MX': 'MXN',
    'AR': 'ARS',
    'CL': 'CLP',
    'CO': 'COP',
    'PE': 'PEN',
    'AE': 'AED',
    'SA': 'SAR',
    'QA': 'QAR',
    'KW': 'KWD',
    'BH': 'BHD',
    'OM': 'OMR',
    'JO': 'JOD',
    'IL': 'ILS',
    'EG': 'EGP',
    'ZA': 'ZAR',
    'NG': 'NGN',
    'KE': 'KES',
    'GH': 'GHS',
    'MA': 'MAD',
  };

  static SupportedCurrency byCode(String code) =>
      _byCode[code.trim().toUpperCase()] ?? all.first;

  static String defaultCurrencyForLocale(String? countryCode) {
    if (countryCode == null || countryCode.trim().isEmpty) return 'USD';
    return _countryToCurrency[countryCode.trim().toUpperCase()] ?? 'USD';
  }

  /// Deduplicated union of all currency codes and symbols, sorted longest-first
  /// and escaped for regex alternation (`PT_CURRENCY_RX`).
  static String buildCurrencyRegexAlternation() {
    final uniqueTokens = <String>{};
    for (final currency in all) {
      for (final token in currency.tokens) {
        final trimmed = token.trim();
        if (trimmed.isNotEmpty) {
          uniqueTokens.add(trimmed);
        }
      }
    }

    final sorted = uniqueTokens.toList()
      ..sort((a, b) {
        final lengthCmp = b.length.compareTo(a.length);
        return lengthCmp != 0 ? lengthCmp : a.compareTo(b);
      });

    return sorted.map(escapeRegexToken).join('|');
  }

  /// Escapes regex metacharacters (`\^$.|?*+()[]{}/`) identically to the
  /// core tracking specification.
  static String escapeRegexToken(String raw) {
    return raw.replaceAllMapped(
      RegExp(r'[\\\^\$\.\|\?\*\+\(\)\[\]\{\}\/]'),
      (match) => '\\${match[0]}',
    );
  }

  static String formatPrice(double value, String currencyCode) {
    final currency = byCode(currencyCode);
    final formatter = NumberFormat.currency(
      name: currency.code,
      symbol: '${currency.symbol} ',
      decimalDigits: currency.decimalDigits,
    );
    return formatter.format(value).trim();
  }
}
