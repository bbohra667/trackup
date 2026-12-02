import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/app.dart';
import 'package:trackup/app/providers.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/core/diagnostics/diagnostic_logger.dart';
import 'package:trackup/core/tracking/domain_health_tracker.dart';
import 'package:trackup/core/tracking/headless_price_checker.dart';
import 'package:trackup/core/tracking/http_price_fetcher.dart';
import 'package:trackup/core/tracking/js_bundle_loader.dart';
import 'package:trackup/core/tracking/price_tracking_config.dart';
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/data/preferences/background_status_store.dart';
import 'package:trackup/data/preferences/product_image_style_store.dart';
import 'package:trackup/data/preferences/timeout_store.dart';
import 'package:trackup/data/preferences/user_preferences.dart';
import 'package:trackup/data/preferences/user_preferences_repository.dart';
import 'package:trackup/services/background/background_scheduler.dart';
import 'package:trackup/services/notifications/notification_service.dart';

class _MockHttpAdapter implements HttpClientAdapter {
  _MockHttpAdapter(this.handler);

  final Future<ResponseBody> Function(RequestOptions options) handler;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => handler(options);
}

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('DiagnosticLogger Developer Options gating & ring-buffer', () {
    test('does not write logs when Developer Options is disabled', () async {
      final logger = DiagnosticLogger();
      await logger.log(
        category: 'parser',
        level: 'info',
        productId: 1,
        message: 'Should be ignored',
      );
      expect(await logger.loadEntries(), isEmpty);
    });

    test('persists and caps at maxEntries when enabled, and clears when turned off', () async {
      final statusStore = BackgroundStatusStore();
      final logger = DiagnosticLogger();

      await statusStore.setDeveloperModeEnabled(true);
      for (var i = 0; i < DiagnosticLogger.maxEntries + 15; i++) {
        await logger.log(
          category: 'parser',
          level: i.isEven ? 'info' : 'error',
          productId: 1,
          message: 'Event $i',
          detail: 'Detail $i',
        );
      }

      final entries = await logger.loadEntries();
      expect(entries.length, DiagnosticLogger.maxEntries);
      expect(
        entries.first.message,
        'Event ${DiagnosticLogger.maxEntries + 14}',
      );
      expect(logger.formatEntries(entries), contains('[ERROR/parser] (#1)'));

      await statusStore.setDeveloperModeEnabled(false);
      expect(await logger.loadEntries(), isEmpty);

      await logger.log(
        category: 'parser',
        level: 'info',
        productId: 1,
        message: 'Post-disable ignored',
      );
      expect(await logger.loadEntries(), isEmpty);
    });
  });

  group('Log pruning and concurrent 15m check deduplication', () {
    test(
      'concurrent background_sweep calls on a 15m product run only once',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        final now = DateTime.now().millisecondsSinceEpoch;
        const config = PriceTrackingConfig(
          cssSelectors: ['#price'],
          originalPriceText: '\$499.00',
          price: '499.00',
        );
        final id = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Phone',
            url: 'https://shop.example.com/phone',
            currentPrice: 499.0,
            createdAt: now - 30 * 60 * 1000,
            nextCheckAt: Value(now - 1000),
            priceExtractionConfigJson: Value(config.toJsonString()),
          ),
        );

        var fetchCount = 0;
        final dio = Dio()
          ..httpClientAdapter = _MockHttpAdapter((options) async {
            fetchCount++;
            return ResponseBody.fromString(
              '<html><body><span id="price">\$449.00</span></body></html>',
              200,
              headers: {
                Headers.contentTypeHeader: ['text/html'],
              },
            );
          });

        final checker = HeadlessPriceChecker(
          database: db,
          jsBundleLoader: JsBundleLoader(),
          timeoutStore: TimeoutStore(),
          domainHealthTracker: DomainHealthTracker(),
          notificationService: NotificationService(),
          backgroundScheduler: BackgroundScheduler(),
          httpFetcher: HttpPriceFetcher(dio: dio),
        );

        const prefs = UserPreferences(checkIntervalMinutes: 15);
        final outcomes = await Future.wait([
          checker.checkProduct(
            id,
            prefs: prefs,
            allowWebViewFallback: false,
            trigger: 'background_sweep',
          ),
          checker.checkProduct(
            id,
            prefs: prefs,
            allowWebViewFallback: false,
            trigger: 'foreground_timer',
          ),
        ]);

        expect(fetchCount, 1);
        expect(outcomes.where((o) => o != CheckOutcome.skipped).length, 1);
        expect(outcomes.where((o) => o == CheckOutcome.skipped).length, 1);

        final logs = await db.getWatchLogsForProduct(id);
        expect(logs.length, 1);

        await db.close();
      },
    );

    test('insertNotificationHistory prunes rows beyond 200', () async {
      final db = AppDatabase(NativeDatabase.memory());
      final now = DateTime.now().millisecondsSinceEpoch;
      final productId = await db.insertProduct(
        ProductsCompanion.insert(
          name: 'Headphones',
          url: 'https://shop.example.com/hp',
          currentPrice: 100.0,
          createdAt: now,
        ),
      );

      for (var i = 0; i < 210; i++) {
        await db.insertNotificationHistory(
          NotificationHistoryEntriesCompanion.insert(
            productId: productId,
            productName: 'Headphones',
            productUrl: 'https://shop.example.com/hp',
            oldPrice: 120.0,
            newPrice: 100.0,
            currency: 'USD',
            timestamp: now + i,
            changeType: 'DROP',
          ),
        );
      }

      final rows = await db.getNotificationsForProduct(productId);
      expect(rows.length, 200);
      expect(rows.first.timestamp, now + 209);

      await db.close();
    });
  });

  group('ProductImageStyleStore', () {
    test('round-trips custom fit/crop styles and removes defaults', () async {
      final store = ProductImageStyleStore();
      expect(await store.loadAll(), isEmpty);

      const custom = ProductImageStyle(
        fit: ProductImageFit.crop,
        zoom: 1.75,
        offsetX: 0.2,
        offsetY: -0.15,
      );
      await store.setStyle(42, custom);
      final loaded = await store.loadAll();
      expect(loaded[42], custom);

      await store.setStyle(42, ProductImageStyle.defaultStyle);
      expect(await store.loadAll(), isEmpty);

      await store.setStyle(
        7,
        const ProductImageStyle(fit: ProductImageFit.cover),
      );
      expect((await store.loadAll())[7]?.fit, ProductImageFit.cover);
      await store.removeStyle(7);
      expect(await store.loadAll(), isEmpty);
    });
  });

  group('User-friendly failure classification', () {
    test('avoids exposing raw technical HTTP codes or stack jargon', () {
      final tracker = DomainHealthTracker();
      final http503 = tracker.classifyFailure(
        CheckFailureKind.httpError,
        httpStatus: 503,
      );
      expect(http503.toLowerCase(), isNot(contains('http 503')));
      expect(http503, contains('temporarily unavailable'));

      final http404 = tracker.classifyFailure(
        CheckFailureKind.httpError,
        httpStatus: 404,
      );
      expect(http404.toLowerCase(), isNot(contains('404')));
      expect(http404, contains('could not be found'));

      final timeout = tracker.classifyFailure(CheckFailureKind.timeout);
      expect(timeout.toLowerCase(), isNot(contains('timed out')));
      expect(timeout, contains('try again'));
    });
  });

  group('BackgroundStatusStore UI scale', () {
    test(
      'defaults to 1.0, persists scale, and clamps out-of-range values',
      () async {
        final store = BackgroundStatusStore();
        expect(await store.getUiScale(), BackgroundStatusStore.defaultUiScale);

        await store.setUiScale(0.9);
        expect(await store.getUiScale(), closeTo(0.9, 0.0001));

        await store.setUiScale(2.5);
        expect(await store.getUiScale(), BackgroundStatusStore.maxUiScale);

        await store.setUiScale(0.2);
        expect(await store.getUiScale(), BackgroundStatusStore.minUiScale);
      },
    );

    testWidgets('hit-tests edge buttons reliably at 85% DPI scale', (
      tester,
    ) async {
      await UserPreferencesRepository().setHasCompletedOnboarding(true);
      await BackgroundStatusStore().setUiScale(0.85);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWith((ref) {
              final db = AppDatabase(NativeDatabase.memory());
              ref.onDispose(db.close);
              return db;
            }),
          ],
          child: const TrackUpApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Bottom-right Track Product FAB sits beyond unscaled edge unless
      // FittedBox properly expands child layout bounds.
      await tester.tap(find.text('Track Product'));
      await tester.pumpAndSettle();
      expect(find.text('Product URL'), findsOneWidget);

      // Dismiss bottom sheet, then tap top-right Settings icon.
      Navigator.of(tester.element(find.text('Product URL'))).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      expect(find.text('Display Size (DPI)'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    });
  });

  group('BackgroundStatusStore UI scale', () {
    test(
      'defaults to 1.0, persists scale, and clamps out-of-range values',
      () async {
        final store = BackgroundStatusStore();
        expect(await store.getUiScale(), BackgroundStatusStore.defaultUiScale);

        await store.setUiScale(0.9);
        expect(await store.getUiScale(), closeTo(0.9, 0.0001));

        await store.setUiScale(2.5);
        expect(await store.getUiScale(), BackgroundStatusStore.maxUiScale);

        await store.setUiScale(0.2);
        expect(await store.getUiScale(), BackgroundStatusStore.minUiScale);
      },
    );
  });

  group('UserPreferences accelerated test interval', () {
    test(
      'switches cleanly between production minutes and debug test seconds',
      () async {
        final repo = UserPreferencesRepository();
        var prefs = await repo.load();
        expect(prefs.debugCheckIntervalSeconds, 0);
        expect(
          prefs.effectiveIntervalDurationFor(1),
          const Duration(minutes: 60),
        );

        await repo.setDebugCheckIntervalSeconds(10);
        prefs = await repo.load();
        expect(prefs.debugCheckIntervalSeconds, 10);
        expect(
          prefs.effectiveIntervalDurationFor(1),
          const Duration(seconds: 10),
        );

        await repo.setDebugCheckIntervalSeconds(0);
        prefs = await repo.load();
        expect(
          prefs.effectiveIntervalDurationFor(1),
          const Duration(minutes: 60),
        );
      },
    );
  });
}
