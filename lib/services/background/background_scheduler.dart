import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

import '../../core/tracking/price_evaluation_service.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';

/// Task names and unique work identifiers for coordinated background sweeps.
abstract final class BackgroundTasks {
  static const String periodicSweepTask = 'trackup.periodicSweep';
  static const String priceCheckTask = 'trackup.priceCheck';
  static const String seasonalReminderTask = 'trackup.seasonalReminder';

  static const String periodicSweepUniqueName = 'trackup_periodic_sweep';
  static String productConfirmName(int productId) =>
      'PriceCheckConfirm_$productId';
  static String productRetryName(int productId) => 'PriceCheckRetry_$productId';
  static const String seasonalUniqueName = 'black_friday_reminder';
}

/// Schedules a single coordinated WorkManager / `BGAppRefreshTask` periodic
/// due-product sweep alongside one-off confirmation and deferred retry passes.
class BackgroundScheduler {
  static bool _initialized = false;
  static int? _lastScheduledSweepMinutes;

  @visibleForTesting
  static bool get isInitializedForTest => _initialized;

  @visibleForTesting
  static void setInitializedForTest(bool value) {
    _initialized = value;
  }

  bool get _isMobilePlatform {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  Future<void> initialize(Function callbackDispatcher) async {
    if (_initialized || !_isMobilePlatform) return;
    try {
      await Workmanager().initialize(callbackDispatcher);
      _initialized = true;
    } catch (_) {
      // Safe no-op in tests or unsupported desktop shells.
    }
  }

  /// Registers or updates the single periodic sweep task at [minIntervalMinutes]
  /// (clamped `>= 15` per Android WorkManager `PeriodicWorkRequest` minimum).
  Future<void> syncPeriodicSweep({
    required int minIntervalMinutes,
    bool forceUpdate = false,
  }) async {
    if (!_initialized || !_isMobilePlatform) return;
    final clampedMinutes = minIntervalMinutes.clamp(15, 1440);
    if (!forceUpdate && _lastScheduledSweepMinutes == clampedMinutes) {
      return;
    }
    try {
      await Workmanager().registerPeriodicTask(
        BackgroundTasks.periodicSweepUniqueName,
        BackgroundTasks.periodicSweepTask,
        frequency: Duration(minutes: clampedMinutes),
        initialDelay: Duration(minutes: clampedMinutes),
        existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
        backoffPolicy: BackoffPolicy.exponential,
        backoffPolicyDelay: const Duration(seconds: 10),
        constraints: Constraints(networkType: NetworkType.connected),
      );
      _lastScheduledSweepMinutes = clampedMinutes;
    } catch (_) {}
  }

  /// Reconciles the periodic sweep cadence from all currently active products
  /// and [prefs], or cancels the sweep if no active products remain.
  Future<void> reconcileForProducts({
    required List<Product> activeProducts,
    required UserPreferences prefs,
  }) async {
    final active = activeProducts.where((p) => p.isActive && !p.isDeleted);
    if (active.isEmpty) {
      await cancelPeriodicSweep();
      return;
    }
    var shortest = prefs.checkIntervalMinutes;
    for (final product in active) {
      final candidate = prefs.effectiveIntervalMinutesFor(product.id);
      if (candidate < shortest) {
        shortest = candidate;
      }
    }
    await syncPeriodicSweep(minIntervalMinutes: shortest);
  }

  /// Compatibility helper updating the shared periodic sweep cadence.
  Future<void> scheduleProductCheck(
    int productId, {
    required int intervalMinutes,
  }) async {
    await syncPeriodicSweep(minIntervalMinutes: intervalMinutes);
  }

  Future<void> scheduleConfirmationCheck(int productId) async {
    if (!_initialized || !_isMobilePlatform) return;
    try {
      await Workmanager().registerOneOffTask(
        BackgroundTasks.productConfirmName(productId),
        BackgroundTasks.priceCheckTask,
        initialDelay: PriceEvaluationService.confirmationDelay,
        inputData: <String, dynamic>{'productId': productId},
        existingWorkPolicy: ExistingWorkPolicy.replace,
        constraints: Constraints(networkType: NetworkType.connected),
      );
    } catch (_) {}
  }

  Future<void> scheduleDeferredRetry(int productId, int retryCount) async {
    if (retryCount >= PriceEvaluationService.maxDeferredRetries) return;
    if (!_initialized || !_isMobilePlatform) return;
    try {
      await Workmanager().registerOneOffTask(
        BackgroundTasks.productRetryName(productId),
        BackgroundTasks.priceCheckTask,
        initialDelay: PriceEvaluationService.deferredRetryDelay,
        inputData: <String, dynamic>{
          'productId': productId,
          'RETRY_COUNT': retryCount + 1,
        },
        existingWorkPolicy: ExistingWorkPolicy.replace,
        constraints: Constraints(networkType: NetworkType.connected),
      );
    } catch (_) {}
  }

  Future<void> cancelPeriodicSweep() async {
    if (!_initialized || !_isMobilePlatform) return;
    try {
      await Workmanager().cancelByUniqueName(
        BackgroundTasks.periodicSweepUniqueName,
      );
      _lastScheduledSweepMinutes = null;
    } catch (_) {}
  }
}
