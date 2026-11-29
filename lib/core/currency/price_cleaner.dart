import 'supported_currencies.dart';

/// Isolated numeric candidate extracted from a price string without bridging
/// across whitespace into discount percentages, ratings, or unit suffixes.
class PriceTokenMatch {
  const PriceTokenMatch({
    required this.rawToken,
    required this.normalized,
    required this.value,
    required this.hasCurrencyMarker,
    required this.inSavingsOrDiscountContext,
  });

  final String rawToken;
  final String normalized;
  final double value;
  final bool hasCurrencyMarker;
  final bool inSavingsOrDiscountContext;
}

/// Locale-aware price string normalizer with strict token boundaries so
/// `"₹19,979 ₹30,270 34% off"` yields `19979.0` rather than concatenating digits.
abstract final class PriceCleaner {
  static final String _currencyAlt =
      SupportedCurrencies.buildCurrencyRegexAlternation();

  static final RegExp _currencyRx = RegExp(_currencyAlt, caseSensitive: false);

  static final RegExp _leadingOrTrailingCurrencyRx = RegExp(
    '^(?:$_currencyAlt)\\s*|\\s*(?:$_currencyAlt)\$',
    caseSensitive: false,
  );

  // Strict isolated number patterns ordered from most specific grouped forms
  // down to plain decimals/integers. Never bridges spaces into 1–2 digit suffixes.
  static final RegExp _isolatedNumberRx = RegExp(
    r"(?:"
    r"\d{1,3}(?:['’]\d{3})+(?:[.,]\d{1,2})?" // Swiss: 1'290.00
    r"|\d{1,3}(?:\.\d{3})+(?:,\d{1,2})?" // European: 1.299,99 or 15.990.000
    r"|\d{1,3}(?:,\d{2,3})+(?:\.\d{1,3})?" // US / South Asian lakh: 1,25,999.00
    r"|\d{1,3}(?:[\s\u00A0\u202F]\d{3})+(?:[.,]\d{1,2})?" // FR/SE space: 1 299,50
    r"|\d+(?:[.,]\d{1,3})?" // Plain integer or decimal
    r")",
  );

  static final RegExp _disallowedAfterRx = RegExp(
    r'^[\s\u00A0]*(?:%|percent\b|off\b|ratings?\b|reviews?\b|stars?\b|left\b|sold\b|bought\b|(?:\/|per[\s\u00A0]+)(?:\d*[\s\u00A0]*)?(?:g|gm|gms|grams?|kg|mg|ml|l|ltr|litres?|liters?|oz|fl[\s.]*oz|lbs?|count|ct|units?|items?|pcs?|pieces?|sheets?|wash(?:es)?|loads?|tablets?|capsules?|mo|month|months|wk|week|yr|year)\b)',
    caseSensitive: false,
  );

  static final RegExp _savingsBeforeRx = RegExp(
    r'(?:you\s+save|save|saving|discount|mrp|was|regular|list|crossed)\s*[:\-]?\s*(?:' +
        _currencyAlt +
        r')?\s*$',
    caseSensitive: false,
  );

  static final RegExp _ratingBeforeRx = RegExp(
    r'(?:rated|rating|out\s+of|emi\s+from)\s*$',
    caseSensitive: false,
  );

  /// Extracts all valid non-percentage, non-unit numeric price tokens from [raw].
  static List<PriceTokenMatch> extractPriceTokens(String raw) {
    final s = raw.trim();
    if (s.isEmpty) return const [];

    final results = <PriceTokenMatch>[];
    for (final m in _isolatedNumberRx.allMatches(s)) {
      final rawTok = m.group(0)!;
      final start = m.start;
      final end = m.end;

      // Reject negative numbers like `-10.00` (standalone minus sign).
      if (start > 0 && s[start - 1] == '-') continue;
      // Do not split inside decimal fractions (e.g. `12.3456`).
      if (start > 0 && RegExp(r'[0-9A-Za-z.]').hasMatch(s[start - 1])) {
        // Allow currency letter prefix immediately adjacent when uppercase/token.
        final prefix = s.substring(0, start);
        if (!_currencyRx.hasMatch(prefix.substring(prefix.length - 1))) {
          final tail = prefix.length > 6
              ? prefix.substring(prefix.length - 6)
              : prefix;
          final curMatch = RegExp('(?:$_currencyAlt)\$').firstMatch(tail);
          if (curMatch == null) continue;
        }
      }
      if (end < s.length && s[end] == '%') continue;

      final before = s.substring(start > 28 ? start - 28 : 0, start);
      final after = s.substring(end, end + 28 > s.length ? s.length : end + 28);

      if (_disallowedAfterRx.hasMatch(after)) continue;
      if (_ratingBeforeRx.hasMatch(before)) continue;

      final normalized = _normalizeToken(rawTok);
      final parsed = double.tryParse(normalized);
      if (parsed == null || !parsed.isFinite || parsed <= 0.0) continue;

      final beforeWin = s.substring(start > 10 ? start - 10 : 0, start);
      final afterWin = s.substring(
        end,
        end + 8 > s.length ? s.length : end + 8,
      );
      final hasCurrency =
          _hasCurrencyMarker(beforeWin) || _hasCurrencyMarker(afterWin);
      final inSavings = _savingsBeforeRx.hasMatch(before);

      results.add(
        PriceTokenMatch(
          rawToken: rawTok,
          normalized: normalized,
          value: parsed,
          hasCurrencyMarker: hasCurrency,
          inSavingsOrDiscountContext: inSavings,
        ),
      );
    }

    return results;
  }

  /// Normalizes a raw extracted price token (e.g. `"€ 1.299,99"` or
  /// `"₹19,979 34% off"`) into a canonical decimal string (`"1299.99"`, `"19979"`).
  static String cleanPrice(String raw) {
    final tokens = extractPriceTokens(raw);
    if (tokens.isEmpty) return '';

    // Prefer currency-marked non-savings tokens, then non-savings tokens, then first.
    for (final t in tokens) {
      if (t.hasCurrencyMarker && !t.inSavingsOrDiscountContext) {
        return t.normalized;
      }
    }
    for (final t in tokens) {
      if (!t.inSavingsOrDiscountContext) return t.normalized;
    }
    return tokens.first.normalized;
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

  static bool _hasCurrencyMarker(String window) {
    if (window.trim().isEmpty) return false;
    return _currencyRx.hasMatch(window) || window.contains('￥');
  }

  static String _normalizeToken(String rawTok) {
    var s = rawTok.trim();
    for (var i = 0; i < 3; i++) {
      final next = s.replaceAll(_leadingOrTrailingCurrencyRx, '').trim();
      if (next == s) break;
      s = next;
    }

    // Strip Swiss apostrophes and grouping whitespace.
    s = s.replaceAll(RegExp(r"['’\s\u00A0\u2009\u202F]+"), '');
    s = s.replaceAll(RegExp(r'[^0-9.,]'), '');
    if (s.isEmpty) return '';

    final hasDot = s.contains('.');
    final hasComma = s.contains(',');

    if (hasDot && hasComma) {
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
}
