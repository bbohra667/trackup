import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/tracking/scraped_price_result.dart';

void main() {
  group('ScrapedPriceResult', () {
    test('parses full payload and numeric tokens cleanly', () {
      const json = '''
      {
        "price": "€ 1.299,99",
        "source": "dom",
        "currency": "EUR",
        "symbol": "€",
        "availability": "OUT_OF_STOCK",
        "score": 87,
        "oraclePrice": "1299.99"
      }
      ''';

      final result = ScrapedPriceResult.tryParseJsonString(json);
      expect(result, isNotNull);
      expect(result!.parsedPrice, 1299.99);
      expect(result.parsedOraclePrice, 1299.99);
      expect(result.score, 87);
      expect(result.isOutOfStock, isTrue);
      expect(result.isChallenge, isFalse);
    });

    test('identifies bot challenges and handles malformed JSON safely', () {
      final challenge = ScrapedPriceResult.tryParseJsonString(
        '{"price":"","source":"challenge","score":-1}',
      );
      expect(challenge, isNotNull);
      expect(challenge!.isChallenge, isTrue);
      expect(challenge.parsedPrice, isNull);
      expect(ScrapedPriceResult.tryParseJsonString('not-json'), isNull);
    });
  });
}
