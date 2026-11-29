import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/core/tracking/domain_health_tracker.dart';
import 'package:trackup/core/tracking/headless_price_checker.dart';
import 'package:trackup/core/tracking/http_price_fetcher.dart';
import 'package:trackup/core/tracking/js_bundle_loader.dart';
import 'package:trackup/core/tracking/price_tracking_config.dart';
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/data/preferences/timeout_store.dart';
import 'package:trackup/data/preferences/user_preferences.dart';
import 'package:trackup/services/background/background_scheduler.dart';
import 'package:trackup/services/notifications/notification_service.dart';

class _MockAdapter implements HttpClientAdapter {
  _MockAdapter(this.handler);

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
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  tearDown(() {
    BackgroundScheduler.setInitializedForTest(false);
  });

  group('WatchLogEntries & due-queue queries', () {
    test(
      'prunes watch logs to latest 100 entries and cascades on delete',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        final now = DateTime.now().millisecondsSinceEpoch;
        final productId = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Watch Log Item',
            url: 'https://example.com/item',
            currentPrice: 100.0,
            createdAt: now,
          ),
        );

        for (var i = 0; i < 105; i++) {
          await db.insertWatchLog(
            WatchLogEntriesCompanion.insert(
              productId: productId,
              timestamp: now + i,
              trigger: 'background_sweep',
              status: 'unchanged',
              observedPrice: const Value(100.0),
            ),
          );
        }

        final logs = await db.getWatchLogsForProduct(productId);
        expect(logs.length, 100);
        expect(logs.first.timestamp, now + 104);
        expect(logs.last.timestamp, now + 5);

        await db.hardDeleteProduct(productId);
        expect(await db.getWatchLogsForProduct(productId), isEmpty);
        await db.close();
      },
    );

    test(
      'getDueActiveProducts filters paused, deleted, and future items',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        final now = DateTime.now().millisecondsSinceEpoch;

        final dueNullId = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Due Null',
            url: 'https://example.com/1',
            currentPrice: 50.0,
            createdAt: now,
          ),
        );
        final duePastId = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Due Past',
            url: 'https://example.com/2',
            currentPrice: 50.0,
            createdAt: now,
            nextCheckAt: Value(now - 5000),
          ),
        );
        await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Future Active',
            url: 'https://example.com/3',
            currentPrice: 50.0,
            createdAt: now,
            nextCheckAt: Value(now + 600000),
          ),
        );
        await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Paused Due',
            url: 'https://example.com/4',
            currentPrice: 50.0,
            createdAt: now,
            isActive: const Value(false),
            nextCheckAt: Value(now - 5000),
          ),
        );

        final due = await db.getDueActiveProducts(now);
        expect(due.map((p) => p.id).toSet(), {dueNullId, duePastId});
        await db.close();
      },
    );
  });

  group('Tier 1 background sweep & offline deduplication', () {
    const validConfig = PriceTrackingConfig(cssSelectors: ['.price']);

    test(
      'checkDueProducts updates price via HTTP and writes dropped watch log',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        final now = DateTime.now().millisecondsSinceEpoch;
        final id = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Camera Tripod',
            url: 'https://shop.example.com/tripod',
            currentPrice: 100.0,
            createdAt: now,
            nextCheckAt: Value(now - 10000),
            priceExtractionConfigJson: Value(validConfig.toJsonString()),
          ),
        );

        final dio = Dio()
          ..httpClientAdapter = _MockAdapter((_) async {
            return ResponseBody.fromString(
              '<html><body><span class="price">85.00</span></body></html>',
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

        final summary = await checker.checkDueProducts(
          prefs: const UserPreferences(checkIntervalMinutes: 30),
          allowWebViewFallback: false,
          trigger: 'background_sweep',
        );

        expect(summary.checked, 1);
        expect(summary.updated, 1);

        final updated = await db.getProductById(id);
        expect(updated!.currentPrice, 85.0);
        expect(updated.nextCheckAt, isNotNull);
        expect(updated.nextCheckAt!, greaterThan(now + 29 * 60 * 1000));

        final logs = await db.getWatchLogsForProduct(id);
        expect(logs.length, 1);
        expect(logs.first.status, 'dropped');
        expect(logs.first.fetchMethod, 'http');
        expect(logs.first.deltaAmount, closeTo(-15.0, 0.01));
        expect(logs.first.deltaPercent, closeTo(-15.0, 0.01));

        await db.close();
      },
    );

    test('logs offline_skipped only once per offline stretch and deduplicates rapid checks', () async {
      final db = AppDatabase(NativeDatabase.memory());
      final now = DateTime.now().millisecondsSinceEpoch;
      final id = await db.insertProduct(
        ProductsCompanion.insert(
          name: 'Offline Monitor',
          url: 'https://shop.example.com/monitor',
          currentPrice: 250.0,
          createdAt: now,
          nextCheckAt: Value(now - 10000),
          priceExtractionConfigJson: Value(validConfig.toJsonString()),
        ),
      );

      final dio = Dio()
        ..httpClientAdapter = _MockAdapter((options) {
          throw DioException(
            requestOptions: options,
            type: DioExceptionType.connectionError,
            message: 'No internet connection',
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

      // First offline sweep records offline_skipped without poisoning failureReason.
      final first = await checker.checkProduct(
        id,
        prefs: const UserPreferences(),
        allowWebViewFallback: false,
        trigger: 'background_sweep',
      );
      expect(first, CheckOutcome.failed);

      // Simulate passing cooldown while still offline (2nd sweep -> shouldn't duplicate log).
      await (db.update(db.products)..where((p) => p.id.equals(id))).write(
        ProductsCompanion(lastCheckStartedAt: Value(now - 120000)),
      );
      final second = await checker.checkProduct(
        id,
        prefs: const UserPreferences(),
        allowWebViewFallback: false,
        trigger: 'background_sweep',
      );
      expect(second, CheckOutcome.failed);

      // Third call inside 60s cooldown for non-manual trigger is skipped immediately.
      final skipped = await checker.checkProduct(
        id,
        prefs: const UserPreferences(),
        allowWebViewFallback: false,
        trigger: 'foreground_catchup',
      );
      expect(skipped, CheckOutcome.skipped);

      final logs = await db.getWatchLogsForProduct(id);
      expect(logs.length, 1);
      expect(logs.first.status, 'offline_skipped');

      final reloaded = await db.getProductById(id);
      expect(reloaded!.failureReason, isNull);
      expect(reloaded.nextCheckAt, lessThan(now));

      await db.close();
    });

    test(
      'BackgroundScheduler initialization flag is shared across instances',
      () {
        BackgroundScheduler.setInitializedForTest(false);
        expect(BackgroundScheduler.isInitializedForTest, isFalse);

        BackgroundScheduler.setInitializedForTest(true);
        expect(BackgroundScheduler.isInitializedForTest, isTrue);
      },
    );
  });
}
