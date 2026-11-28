import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/currency/price_cleaner.dart';
import 'package:trackup/core/currency/supported_currencies.dart';

void main() {
  group('SupportedCurrencies', () {
    test('defines all 54 unique currency codes', () {
      expect(SupportedCurrencies.all.length, 54);
      final codes = SupportedCurrencies.all.map((c) => c.code).toSet();
      expect(codes.length, 54);
      expect(
        codes,
        containsAll(['USD', 'EUR', 'GBP', 'JPY', 'PKR', 'INR', 'MAD']),
      );
    });

    test('builds longest-first escaped regex alternation', () {
      final alternation = SupportedCurrencies.buildCurrencyRegexAlternation();
      final parts = alternation.split('|');

      expect(parts, isNotEmpty);
      // Multi-char tokens come before single-char symbols such as `$`.
      expect(parts.indexOf(r'US\$'), lessThan(parts.indexOf(r'\$')));
      expect(parts.indexOf('Rs\\.'), lessThan(parts.indexOf('Rs')));
      expect(parts.indexOf('PKR'), lessThan(parts.indexOf(r'\$')));
    });

    test('maps locale country codes and falls back to USD', () {
      expect(SupportedCurrencies.defaultCurrencyForLocale('pk'), 'PKR');
      expect(SupportedCurrencies.defaultCurrencyForLocale('DE'), 'EUR');
      expect(SupportedCurrencies.defaultCurrencyForLocale('JP'), 'JPY');
      expect(SupportedCurrencies.defaultCurrencyForLocale(null), 'USD');
      expect(SupportedCurrencies.defaultCurrencyForLocale('ZZ'), 'USD');
    });

    test('formats decimal and zero-decimal currencies', () {
      final usd = SupportedCurrencies.formatPrice(1299.5, 'USD');
      final jpy = SupportedCurrencies.formatPrice(1500, 'JPY');
      expect(usd, contains('1,299.50'));
      expect(jpy, contains('1,500'));
      expect(jpy, isNot(contains('.00')));
    });
  });

  group('PriceCleaner', () {
    test('normalizes US, European, and South Asian formats', () {
      expect(PriceCleaner.parsePrice(r'$1,299.99'), 1299.99);
      expect(PriceCleaner.parsePrice('€ 1.299,99'), 1299.99);
      expect(PriceCleaner.parsePrice('Rs. 45,900'), 45900.0);
      expect(PriceCleaner.parsePrice('1 299,50 EUR'), 1299.5);
      expect(PriceCleaner.parsePrice('1 299'), 1299.0);
      expect(PriceCleaner.parsePrice('19,99'), 19.99);
      expect(PriceCleaner.parsePrice('0,995'), 0.995);
    });

    test('rejects zero, negative, or non-numeric strings', () {
      expect(PriceCleaner.parsePrice('0'), isNull);
      expect(PriceCleaner.parsePrice('0.00'), isNull);
      expect(PriceCleaner.parsePrice('Out of stock'), isNull);
      expect(PriceCleaner.parsePrice(''), isNull);
    });
  });
}
