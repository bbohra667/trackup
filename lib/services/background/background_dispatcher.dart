import 'package:material_ui/material_ui.dart';
import 'package:workmanager/workmanager.dart';

import '../../core/tracking/domain_health_tracker.dart';
import '../../core/tracking/headless_price_checker.dart';
import '../../core/tracking/js_bundle_loader.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/timeout_store.dart';
import '../../data/preferences/user_preferences_repository.dart';
import '../notifications/notification_service.dart';
import 'background_scheduler.dart';

/// Top-level WorkManager isolate entrypoint executing headless product checks.
@pragma('vm:entry-point')
void trackUpCallbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();

    final db = AppDatabase();
    try {
      final prefsRepo = UserPreferencesRepository();
      final prefs = await prefsRepo.load();
      final notifications = NotificationService();
      await notifications.initialize();

      final checker = HeadlessPriceChecker(
        database: db,
        jsBundleLoader: JsBundleLoader(),
        timeoutStore: TimeoutStore(),
        domainHealthTracker: DomainHealthTracker(),
        notificationService: notifications,
        backgroundScheduler: BackgroundScheduler(),
      );

      if (task == BackgroundTasks.priceCheckTask) {
        final rawId = inputData?['productId'];
        final productId = rawId is int ? rawId : int.tryParse('$rawId');
        final retryCount = (inputData?['RETRY_COUNT'] as num?)?.toInt() ?? 0;
        if (productId != null) {
          await checker.checkProduct(
            productId,
            prefs: prefs,
            retryCount: retryCount,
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
