import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/providers.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/data/preferences/user_preferences_repository.dart';
import 'package:trackup/features/permissions/permissions_screen.dart';
import 'package:trackup/features/product_details/product_details_screen.dart';
import 'package:trackup/features/settings/settings_screen.dart';
import 'package:trackup/features/shared/cadence_slider.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('CadenceStops & CadenceSlider', () {
    test('snaps and formats all 13 curated stops from 15m to 24h', () {
      expect(CadenceStops.minutes.length, 13);
      expect(CadenceStops.minutes.first, 15);
      expect(CadenceStops.minutes.last, 1440);
      expect(CadenceStops.formatMinutes(15), '15m');
      expect(CadenceStops.formatMinutes(90), '1.5h');
      expect(CadenceStops.formatMinutes(1440), '24h');
      expect(CadenceStops.indexForMinutes(55), 3); // 60m
    });

    testWidgets('SettingsScreen slider updates global interval to 15m', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: TrackUpTheme.build(
              brightness: Brightness.light,
              accentKey: 'red',
            ),
            home: const SettingsScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final cadenceSlider = find.descendant(
        of: find.byType(CadenceSlider),
        matching: find.byType(Slider),
      );
      await tester.scrollUntilVisible(
        cadenceSlider,
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      final sliderRect = tester.getRect(cadenceSlider);
      await tester.tapAt(Offset(sliderRect.left + 8, sliderRect.center.dy));
      await tester.pumpAndSettle();

      final prefs = await UserPreferencesRepository().load();
      expect(prefs.checkIntervalMinutes, 15);
    });
  });

  group('ProductDetailsScreen Watch Log tab & PermissionsScreen', () {
    testWidgets('switches to Watch Log tab and filters Changes vs Errors', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final now = DateTime.now().millisecondsSinceEpoch;
      final id = await db.insertProduct(
        ProductsCompanion.insert(
          name: 'Wireless Keyboard',
          url: 'https://keys.example.com/pro',
          currentPrice: 85.0,
          createdAt: now,
        ),
      );

      await db.insertWatchLog(
        WatchLogEntriesCompanion.insert(
          productId: id,
          timestamp: now,
          scheduledFor: Value(now - 600000),
          trigger: 'background_sweep',
          status: 'dropped',
          previousPrice: const Value(100.0),
          observedPrice: const Value(85.0),
          deltaAmount: const Value(-15.0),
          deltaPercent: const Value(-15.0),
          currency: const Value('USD'),
          fetchMethod: const Value('http'),
          durationMs: const Value(240),
        ),
      );
      await db.insertWatchLog(
        WatchLogEntriesCompanion.insert(
          productId: id,
          timestamp: now - 300000,
          trigger: 'background_sweep',
          status: 'failed',
          fetchMethod: const Value('http'),
          durationMs: const Value(500),
          message: const Value('Bot challenge'),
        ),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWith((ref) {
              ref.onDispose(db.close);
              return db;
            }),
          ],
          child: MaterialApp(
            theme: TrackUpTheme.build(
              brightness: Brightness.light,
              accentKey: 'red',
            ),
            home: ProductDetailsScreen(productId: id),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Watch Log'));
      await tester.tap(find.text('Watch Log'));
      await tester.pumpAndSettle();

      expect(find.text('Watch Log (2)'), findsOneWidget);
      expect(find.textContaining('Dropped'), findsOneWidget);
      expect(find.text('Check Failed'), findsOneWidget);

      await tester.tap(find.widgetWithText(ChoiceChip, 'Errors'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Dropped'), findsNothing);
      expect(find.text('Check Failed'), findsOneWidget);

      await tester.tap(find.widgetWithText(ChoiceChip, 'Changes'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Dropped'), findsOneWidget);
      expect(find.text('Check Failed'), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    });

    testWidgets(
      'PermissionsScreen displays Play-safe battery deep-link & sweep card',
      (tester) async {
        await tester.pumpWidget(
          ProviderScope(
            child: MaterialApp(
              theme: TrackUpTheme.build(
                brightness: Brightness.light,
                accentKey: 'teal',
              ),
              home: const PermissionsScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Open Battery Settings'), findsOneWidget);
        await tester.scrollUntilVisible(
          find.text('Last Background Sweep'),
          200,
          scrollable: find.byType(Scrollable),
        );
        expect(find.text('Last Background Sweep'), findsOneWidget);
      },
    );
  });
}
