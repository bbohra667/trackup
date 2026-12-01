import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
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
import 'package:trackup_native_scraper/trackup_native_scraper.dart';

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

    test(
      'BackgroundStatusStore persists scheduled sweep interval minutes cleanly',
      () async {
        final store = BackgroundStatusStore();
        expect(await store.getScheduledSweepMinutes(), isNull);

        await store.setScheduledSweepMinutes(15);
        expect(await store.getScheduledSweepMinutes(), 15);

        await store.setScheduledSweepMinutes(60);
        expect(await store.getScheduledSweepMinutes(), 60);

        await store.setScheduledSweepMinutes(null);
        expect(await store.getScheduledSweepMinutes(), isNull);
      },
    );

    test(
      'TrackUpNativeScraper sends expected MethodChannel arguments',
      () async {
        TestWidgetsFlutterBinding.ensureInitialized();
        const channel = MethodChannel('com.trackup.app/native_scraper');
        final recorded = <MethodCall>[];
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, (call) async {
              recorded.add(call);
              if (call.method == 'extractPrice') {
                return '{"price":"249.00","source":"dom"}';
              }
              if (call.method == 'evaluateScript') {
                return '[{"price":"249.00"}]';
              }
              return null;
            });
        addTearDown(() {
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
              .setMockMethodCallHandler(channel, null);
        });

        final extracted = await TrackUpNativeScraper.extractPrice(
          url: 'https://example.com/#p-1',
          script: 'window.PriceBridge.onPriceResult("{}")',
          timeoutMs: 25000,
          userAgent: 'TestUA',
          blockedHosts: const ['doubleclick.net'],
          blockedExtensions: const ['.mp4'],
        );
        expect(extracted, '{"price":"249.00","source":"dom"}');

        final evaluated = await TrackUpNativeScraper.evaluateScript(
          url: 'https://example.com/#p-1',
          script: 'JSON.stringify([])',
          settleMs: 1500,
          timeoutMs: 25000,
          userAgent: 'TestUA',
        );
        expect(evaluated, '[{"price":"249.00"}]');
        expect(recorded.length, 2);
        expect(recorded[0].method, 'extractPrice');
        expect(
          (recorded[0].arguments as Map)['url'],
          'https://example.com/#p-1',
        );
        expect(recorded[1].method, 'evaluateScript');
        expect((recorded[1].arguments as Map)['settleMs'], 1500);
      },
    );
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
