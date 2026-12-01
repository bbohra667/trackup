import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workmanager/workmanager.dart';

import '../../core/diagnostics/diagnostic_logger.dart';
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
/// sweeps and one-off confirmation/retry checks via Tier 1 HTTP + Android
/// offscreen WebView fallback.
@pragma('vm:entry-point')
void trackUpCallbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();
    BackgroundScheduler.markInitializedInBackground();

    final db = AppDatabase();
    final allowAndroidBgWebView =
        defaultTargetPlatform == TargetPlatform.android;
    final statusStore = BackgroundStatusStore();
    try {
      final prefsRepo = UserPreferencesRepository();
      final prefs = await prefsRepo.load();
      final notifications = NotificationService();
      await notifications.initialize();
      final scheduler = BackgroundScheduler();

      await DiagnosticLogger.record(
        category: 'background',
        level: 'info',
        message: 'Started WorkManager task: $task',
        detail:
            'debugSec=${prefs.debugCheckIntervalSeconds} webView=$allowAndroidBgWebView',
      );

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
          allowWebViewFallback: allowAndroidBgWebView,
          trigger: 'background_sweep',
          timeBudget: budget,
        );
        final outcomeText =
            'Checked ${summary.checked} due (${summary.updated} updated, ${summary.failed} failed)';
        await statusStore.recordSweep(
          timestampMs: DateTime.now().millisecondsSinceEpoch,
          outcome: outcomeText,
        );
        await DiagnosticLogger.record(
          category: 'background',
          level: 'info',
          message: 'Completed $task: $outcomeText',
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
          final outcome = await checker.checkProduct(
            productId,
            prefs: prefs,
            retryCount: retryCount,
            allowWebViewFallback: allowAndroidBgWebView,
            trigger: retryCount > 0 ? 'retry' : 'confirm_pass',
          );
          await DiagnosticLogger.record(
            category: 'background',
            level: 'info',
            productId: productId,
            message: 'Completed $task (${outcome.name})',
            detail: 'retryCount=$retryCount',
          );
        }
      }
      return true;
    } catch (err, st) {
      await statusStore.recordSweep(
        timestampMs: DateTime.now().millisecondsSinceEpoch,
        outcome: 'Background sweep error recorded internally',
      );
      await DiagnosticLogger.record(
        category: 'background',
        level: 'error',
        message: 'Background task $task failed',
        detail: '$err\n$st',
      );
      return false;
    } finally {
      await db.close();
    }
  });
}
