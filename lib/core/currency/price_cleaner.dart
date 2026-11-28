import 'supported_currencies.dart';

/// Locale-aware price string normalizer ported from the core tracking engine.
/// Strips currency tokens via the longest-first `PT_CURRENCY_RX` alternation and
/// disambiguates `,` vs `.` thousands/decimal separators before parsing.
abstract final class PriceCleaner {
  static final String _currencyAlt =
      SupportedCurrencies.buildCurrencyRegexAlternation();

  static final RegExp _leadingOrTrailingCurrencyRx = RegExp(
    '^(?:$_currencyAlt)\\s*|\\s*(?:$_currencyAlt)\$',
    caseSensitive: false,
  );

  static final RegExp _spacesRx = RegExp(r'[\s\u00A0\u2009\u202F]+');

  /// Normalizes a raw extracted price token (e.g. `"€ 1.299,99"` or
  /// `"Rs. 1,299.00"`) into a canonical decimal string (`"1299.99"`).
  static String cleanPrice(String raw) {
    var s = raw.trim();
    if (s.isEmpty) return '';

    // Iteratively strip leading/trailing currency tokens (handles double tags
    // such as "US $199.99" or "PKR Rs. 1,200").
    for (var i = 0; i < 3; i++) {
      final next = s.replaceAll(_leadingOrTrailingCurrencyRx, '').trim();
      if (next == s) break;
      s = next;
    }

    // Remove whitespace / non-breaking grouping spaces (`1 299` -> `1299`).
    s = s.replaceAll(_spacesRx, '');

    // Keep only digits, dots, and commas.
    s = s.replaceAll(RegExp(r'[^0-9.,]'), '');
    if (s.isEmpty) return '';

    final hasDot = s.contains('.');
    final hasComma = s.contains(',');

    if (hasDot && hasComma) {
      // Whichever separator appears last is the decimal mark.
      if (s.lastIndexOf(',') > s.lastIndexOf('.')) {
        return s.replaceAll('.', '').replaceAll(',', '.');
      }
      return s.replaceAll(',', '');
    }

    if (hasComma) {
      final commas = ','.allMatches(s).length;
      if (commas > 1) {
        return s.replaceAll(',', '');
      }
      final parts = s.split(',');
      final integerPart = parts[0];
      final trailing = parts[1];
      // Treat `1,299` as thousands grouping unless leading integer is `0`.
      if (trailing.length == 3 &&
          integerPart.isNotEmpty &&
          integerPart != '0') {
        return '$integerPart$trailing';
      }
      return '$integerPart.$trailing';
    }

    if (hasDot) {
      final dots = '.'.allMatches(s).length;
      if (dots > 1) {
        return s.replaceAll('.', '');
      }
    }

    return s;
  }

  /// Parses [raw] into a positive finite `double`, returning `null` if empty,
  /// non-numeric, or non-positive (`<= 0`).
  static double? parsePrice(String raw) {
    final cleaned = cleanPrice(raw);
    if (cleaned.isEmpty) return null;
    final value = double.tryParse(cleaned);
    if (value == null || !value.isFinite || value <= 0.0) return null;
    return value;
  }
}
