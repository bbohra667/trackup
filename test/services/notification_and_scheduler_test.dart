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
import 'package:trackup/data/preferences/background_status_store.dart';
import 'package:trackup/features/home/home_screen.dart';
import 'package:trackup/services/background/background_scheduler.dart';
import 'package:trackup/services/notifications/notification_service.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    BackgroundScheduler.setInitializedForTest(false);
  });

  group('Android heads-up NotificationChannels & store defaults', () {
    test('uses _v4 heads-up channels and deprecates _v3 channels', () {
      expect(NotificationChannels.priceDrops, 'price_drops_v4');
      expect(NotificationChannels.targetReached, 'target_reached_v4');
      expect(NotificationChannels.priceRises, 'price_rises_v4');
      expect(NotificationChannels.priceRisesHeadsUp, 'price_rises_heads_up_v4');
      expect(
        NotificationChannels.deprecatedChannelIds,
        containsAll(const [
          'price_drops_v3',
          'target_reached_v3',
          'price_rises_v3',
          'price_rises_heads_up_v3',
        ]),
      );
    });

    test('BackgroundStatusStore.getHeadsUpForPriceRises defaults to true and toggles', () async {
      final store = BackgroundStatusStore();
      expect(await store.getHeadsUpForPriceRises(), isTrue);

      await store.setHeadsUpForPriceRises(false);
      expect(await store.getHeadsUpForPriceRises(), isFalse);

      await store.setHeadsUpForPriceRises(true);
      expect(await store.getHeadsUpForPriceRises(), isTrue);
    });
  });

  group('BackgroundScheduler background isolate initialization', () {
    test('markInitializedInBackground enables follow-up scheduling in background isolates', () {
      expect(BackgroundScheduler.isInitializedForTest, isFalse);
      BackgroundScheduler.markInitializedInBackground();
      expect(BackgroundScheduler.isInitializedForTest, isTrue);
    });
  });

  group('HomeScreen live product checking indicator', () {
    testWidgets(
      'displays Checking... indicator and progress bar on active card',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final now = DateTime.now().millisecondsSinceEpoch;
        final id = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Wireless Earbuds',
            url: 'https://www.amazon.in/dp/EAR1',
            currentPrice: 3999,
            currency: const Value('INR'),
            createdAt: now,
          ),
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWith((ref) {
                ref.onDispose(db.close);
                return db;
              }),
              checkingProductIdsProvider.overrideWith(
                (ref) => Stream<Set<int>>.value(<int>{id}),
              ),
            ],
            child: MaterialApp(
              theme: TrackUpTheme.build(
                brightness: Brightness.light,
                accentKey: 'red',
              ),
              home: const HomeScreen(),
            ),
          ),
        );

        // Pump frames without pumpAndSettle because indeterminate indicators animate continuously.
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pump(const Duration(milliseconds: 100));

        expect(find.text('Wireless Earbuds'), findsOneWidget);
        expect(find.text('Checking...'), findsAtLeastNWidgets(2));
        expect(find.byType(LinearProgressIndicator), findsAtLeastNWidgets(2));

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
      },
    );
  });
}
