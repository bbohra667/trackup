import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/tracking/price_tracking_config.dart';

void main() {
  group('PriceTrackingConfig', () {
    test('serializes and deserializes all 13 fields', () {
      const config = PriceTrackingConfig(
        elementXPath: '//*[@id="priceblock_ourprice"]',
        cssSelectors: ['.a-price-whole', '.a-offscreen'],
        textSignature: r'$199.99',
        positionHash: '412|18|94|24',
        pricePattern: r'\$\d+\.\d{2}',
        contextElements: {
          'currencySymbol': r'$',
          'elementTag': 'SPAN',
          'relativeTop': '0.450',
        },
        originalPriceText: r'$199.99',
        positionTop: 412,
        positionLeft: 18,
        fontSize: 22.0,
        fontWeight: 700,
        color: 'rgb(17, 17, 17)',
        price: '199.99',
      );

      final jsonString = config.toJsonString();
      final decoded = PriceTrackingConfig.tryParseJsonString(jsonString);

      expect(decoded, equals(config));
      expect(config.toJson().length, 13);
      expect(decoded!.isValid, isTrue);
    });

    test('validates presence of elementXPath or cssSelectors', () {
      expect(const PriceTrackingConfig().isValid, isFalse);
      expect(
        const PriceTrackingConfig(
          elementXPath: '   ',
          cssSelectors: [],
        ).isValid,
        isFalse,
      );
      expect(
        const PriceTrackingConfig(elementXPath: '//*[@id="p"]').isValid,
        isTrue,
      );
      expect(
        const PriceTrackingConfig(cssSelectors: ['.price']).isValid,
        isTrue,
      );
    });
  });
}
