import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/tracking/js_bundle_loader.dart';
import 'package:trackup/core/tracking/price_tracking_config.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('JsBundleLoader', () {
    test(
      'loads all 9 JS modules and substitutes placeholders cleanly',
      () async {
        final loader = JsBundleLoader();
        const config = PriceTrackingConfig(
          elementXPath: '//*[@id="price"]',
          cssSelectors: ['.price-tag'],
          price: '199.99',
        );

        final bg = await loader.buildBackgroundExtractorScript(
          config,
          jsBudgetMs: 99999,
        );
        expect(bg, contains('TU_CURRENCY_RX = /'));
        expect(bg, contains('45000'));
        expect(bg, contains('".price-tag"'));
        expect(bg, isNot(contains('/*CURRENCY_RX*/')));
        expect(bg, isNot(contains('/*CONFIG_JSON*/')));
        expect(bg, isNot(contains('/*JS_BUDGET_MS*/')));

        final point = await loader.buildPointPickScript(x: 120.5, y: 340.25);
        expect(point, contains('120.50'));
        expect(point, contains('340.25'));
        expect(point, isNot(contains('/*POINT_X*/')));
        expect(point, isNot(contains('/*POINT_Y*/')));

        final autoDetect = await loader.buildAutoDetectorScript(
          existingConfig: config,
        );
        expect(autoDetect, contains('".price-tag"'));
        expect(autoDetect, isNot(contains('/*CONFIG_JSON*/')));

        final tap = await loader.buildTapPickerScript();
        expect(tap, contains('__trackupTapPickerActive__'));

        final highlighter = await loader.loadHighlighterScript();
        final dismisser = await loader.loadPopupDismisserScript();
        final imageExtractor = await loader.loadImageExtractorScript();
        final readConfigs = await loader.loadReadDetectedConfigsScript();

        for (final script in [
          bg,
          point,
          autoDetect,
          tap,
          highlighter,
          dismisser,
          imageExtractor,
          readConfigs,
        ]) {
          expect(script.trim(), isNotEmpty);
          expect(
            script.toLowerCase(),
            isNot(
              contains(
                'drop'
                'lert',
              ),
            ),
          );
          expect(
            script.toLowerCase(),
            isNot(
              contains(
                'shah'
                'zaman',
              ),
            ),
          );
        }
      },
    );
  });
}
