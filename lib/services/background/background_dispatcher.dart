import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workmanager/workmanager.dart';

import '../../core/tracking/domain_health_tracker.dart';
import '../../core/tracking/headless_price_checker.dart';
import '../../core/tracking/http_price_fetcher.dart';
import '../../core/tracking/js_bundle_loader.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/background_status_store.dart';
import '../../data/preferences/timeout_store.dart';
import '../../data/preferences/user_preferences_repository.dart';
import '../notifications/notification_service.dart';
import 'background_scheduler.dart';

/// Top-level WorkManager isolate entrypoint executing background due-product
/// sweeps and one-off confirmation/retry checks via pure-Dart Tier 1 HTTP.
@pragma('vm:entry-point')
void trackUpCallbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();
    BackgroundScheduler.markInitializedInBackground();

    final db = AppDatabase();
    try {
      final prefsRepo = UserPreferencesRepository();
      final prefs = await prefsRepo.load();
      final notifications = NotificationService();
      await notifications.initialize();
      final statusStore = BackgroundStatusStore();
      final scheduler = BackgroundScheduler();

      final checker = HeadlessPriceChecker(
        database: db,
        jsBundleLoader: JsBundleLoader(),
        timeoutStore: TimeoutStore(),
        domainHealthTracker: DomainHealthTracker(),
        notificationService: notifications,
        backgroundScheduler: scheduler,
        httpFetcher: HttpPriceFetcher(),
      );

      if (task == BackgroundTasks.periodicSweepTask ||
          task == BackgroundTasks.nextDueCheckTask) {
        final budget = defaultTargetPlatform == TargetPlatform.iOS
            ? const Duration(seconds: 22)
            : null;
        final summary = await checker.checkDueProducts(
          prefs: prefs,
          allowWebViewFallback: false,
          trigger: 'background_sweep',
          timeBudget: budget,
        );
        await statusStore.recordSweep(
          timestampMs: DateTime.now().millisecondsSinceEpoch,
          outcome:
              'Checked ${summary.checked} due (${summary.updated} updated, ${summary.failed} failed)',
        );
        final active = await db.getActiveTrackedProducts();
        await scheduler.reconcileForProducts(
          activeProducts: active,
          prefs: prefs,
        );
      } else if (task == BackgroundTasks.priceCheckTask) {
        final rawId = inputData?['productId'];
        final productId = rawId is int ? rawId : int.tryParse('$rawId');
        final retryCount = (inputData?['RETRY_COUNT'] as num?)?.toInt() ?? 0;
        if (productId != null) {
          await checker.checkProduct(
            productId,
            prefs: prefs,
            retryCount: retryCount,
            allowWebViewFallback: false,
            trigger: retryCount > 0 ? 'retry' : 'confirm_pass',
          );
        }
      }
      return true;
    } catch (_) {
      return false;
    } finally {
      await db.close();
    }
  });
}
