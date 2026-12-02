import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/features/add_product/add_product_draft.dart';
import 'package:trackup/features/add_product/add_product_screen.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('AddProductUrlHelper', () {
    test('normalizes valid URLs and rejects invalid ones', () {
      expect(
        AddProductUrlHelper.normalizeUrlString('store.example.com/item'),
        'https://store.example.com/item',
      );
      expect(
        AddProductUrlHelper.normalizeUrlString('http://shop.test/p/1'),
        'http://shop.test/p/1',
      );
      expect(AddProductUrlHelper.normalizeUrlString('not a url'), isNull);
      expect(AddProductUrlHelper.normalizeUrlString('ftp://a.com/x'), isNull);
    });
  });

  group('AddProductScreen', () {
    testWidgets('validates URL and allows picking from all 54 currencies', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: TrackUpTheme.build(
              brightness: Brightness.light,
              accentKey: 'red',
            ),
            home: const AddProductScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Open currency modal bottom sheet, filter for PKR, and select it.
      await tester.tap(find.text('USD'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).last, 'PKR');
      await tester.pumpAndSettle();

      await tester.tap(find.text('PKR — Pakistani Rupee'));
      await tester.pumpAndSettle();

      expect(find.text('PKR'), findsOneWidget);

      // Submitting blank URL shows inline validation error.
      await tester.drag(find.byType(ListView), const Offset(0, -400));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Select Price on Page'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Select Price on Page'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a valid http/https product URL'), findsOneWidget);
    });
  });
}
