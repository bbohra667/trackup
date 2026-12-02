import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

import '../../core/diagnostics/diagnostic_logger.dart';
import '../../core/tracking/price_evaluation_service.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/background_status_store.dart';
import '../../data/preferences/user_preferences.dart';
import '../notifications/notification_service.dart';

/// Task names and unique work identifiers for coordinated background sweeps.
abstract final class BackgroundTasks {
  static const String periodicSweepTask = 'trackup.periodicSweep';
  static const String nextDueCheckTask = 'trackup.nextDueCheck';
  static const String priceCheckTask = 'trackup.priceCheck';
  static const String seasonalReminderTask = 'trackup.seasonalReminder';

  static const String periodicSweepUniqueName = 'trackup_periodic_sweep';
  static const String nextDueCheckUniqueName = 'trackup_next_due_check';
  static String productConfirmName(int productId) =>
      'PriceCheckConfirm_$productId';
  static String productRetryName(int productId) => 'PriceCheckRetry_$productId';
  static const String seasonalUniqueName = 'black_friday_reminder';
}

/// Schedules a single coordinated WorkManager / `BGAppRefreshTask` periodic
/// due-product sweep alongside one-off confirmation and deferred retry passes.
class BackgroundScheduler {
  BackgroundScheduler({BackgroundStatusStore? statusStore})
    : _statusStore = statusStore ?? BackgroundStatusStore();

  final BackgroundStatusStore _statusStore;
  static bool _initialized = false;
  static int? _lastScheduledSweepMinutes;

  static ForegroundServiceConfig? get _androidForegroundConfig {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return null;
    }
    return ForegroundServiceConfig(
      notificationTitle: 'TrackUp',
      notificationText: 'Checking tracked prices...',
      notificationChannelId: NotificationChannels.trackingStatus,
      notificationChannelName: 'Tracking Status',
      notificationId: 10042,
      foregroundServiceType: ForegroundServiceType.dataSync,
    );
  }

  @visibleForTesting
  static bool get isInitializedForTest => _initialized;

  @visibleForTesting
  static void setInitializedForTest(bool value) {
    _initialized = value;
  }

  /// Marks [Workmanager] as active inside a native background isolate so
  /// follow-up sweeps, confirmation passes, and retries can be enqueued.
  static void markInitializedInBackground() {
    _initialized = true;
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
    Duration? initialDelay,
    bool forceUpdate = false,
  }) async {
    if (!_initialized || !_isMobilePlatform) return;
    final clampedMinutes = minIntervalMinutes.clamp(15, 1440);
    final previousMinutes = await _statusStore.getScheduledSweepMinutes();
    final intervalChanged =
        previousMinutes != null && previousMinutes != clampedMinutes;
    if (!forceUpdate &&
        !intervalChanged &&
        _lastScheduledSweepMinutes == clampedMinutes) {
      return;
    }
    final resolvedDelay = initialDelay != null
        ? (initialDelay.isNegative ? Duration.zero : initialDelay)
        : Duration(minutes: clampedMinutes);
    try {
      await Workmanager().registerPeriodicTask(
        BackgroundTasks.periodicSweepUniqueName,
        BackgroundTasks.periodicSweepTask,
        frequency: Duration(minutes: clampedMinutes),
        initialDelay: resolvedDelay,
        existingWorkPolicy: (forceUpdate || intervalChanged)
            ? ExistingPeriodicWorkPolicy.update
            : ExistingPeriodicWorkPolicy.keep,
        backoffPolicy: BackoffPolicy.exponential,
        backoffPolicyDelay: const Duration(seconds: 10),
        constraints: Constraints(networkType: NetworkType.connected),
        foregroundServiceConfig: _androidForegroundConfig,
      );
      _lastScheduledSweepMinutes = clampedMinutes;
      await _statusStore.setScheduledSweepMinutes(clampedMinutes);
    } catch (err) {
      await DiagnosticLogger.record(
        category: 'background',
        level: 'error',
        message: 'Failed to schedule periodic WorkManager sweep',
        detail: err.toString(),
      );
    }
  }

  /// Enqueues an exact-delay `OneTimeWorkRequest` targeting the next due
  /// product timestamp so checks run promptly when their due time arrives.
  Future<void> scheduleNextDueSweep({
    required Duration delay,
    Duration minimumDelay = const Duration(seconds: 15),
  }) async {
    if (!_initialized || !_isMobilePlatform) return;
    final safeDelay = delay < minimumDelay ? minimumDelay : delay;
    try {
      await Workmanager().registerOneOffTask(
        BackgroundTasks.nextDueCheckUniqueName,
        BackgroundTasks.nextDueCheckTask,
        initialDelay: safeDelay,
        existingWorkPolicy: ExistingWorkPolicy.replace,
        backoffPolicy: BackoffPolicy.exponential,
        backoffPolicyDelay: const Duration(seconds: 10),
        constraints: Constraints(networkType: NetworkType.connected),
        foregroundServiceConfig: _androidForegroundConfig,
      );
    } catch (err) {
      await DiagnosticLogger.record(
        category: 'background',
        level: 'error',
        message: 'Failed to schedule next due sweep',
        detail: err.toString(),
      );
    }
  }

  /// Reconciles the periodic sweep cadence and next due one-off trigger from
  /// all currently active products and [prefs], or cancels if none remain.
  Future<void> reconcileForProducts({
    required List<Product> activeProducts,
    required UserPreferences prefs,
  }) async {
    final active = activeProducts.where((p) => p.isActive && !p.isDeleted);
    if (active.isEmpty) {
      await cancelPeriodicSweep();
      return;
    }
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    var shortestMinutes = prefs.checkIntervalMinutes;
    Duration? shortestDuration;
    int? earliestDueMs;
    for (final product in active) {
      final candidateMin = prefs.effectiveIntervalMinutesFor(product.id);
      if (candidateMin < shortestMinutes) {
        shortestMinutes = candidateMin;
      }
      final candidateDur = prefs.effectiveIntervalDurationFor(product.id);
      if (shortestDuration == null || candidateDur < shortestDuration) {
        shortestDuration = candidateDur;
      }
      final dueAt = product.nextCheckAt;
      if (dueAt != null && (earliestDueMs == null || dueAt < earliestDueMs)) {
        earliestDueMs = dueAt;
      }
    }

    final isDebugAccelerated = prefs.debugCheckIntervalSeconds > 0;
    final minDelay = isDebugAccelerated
        ? const Duration(seconds: 5)
        : const Duration(seconds: 15);
    final delayUntilNextDue = earliestDueMs == null
        ? (shortestDuration ??
              Duration(minutes: shortestMinutes.clamp(15, 1440)))
        : (earliestDueMs <= nowMs
              ? minDelay
              : Duration(milliseconds: earliestDueMs - nowMs));

    await syncPeriodicSweep(
      minIntervalMinutes: shortestMinutes,
      initialDelay: delayUntilNextDue + const Duration(minutes: 5),
    );
    await scheduleNextDueSweep(
      delay: delayUntilNextDue,
      minimumDelay: minDelay,
    );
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
        foregroundServiceConfig: _androidForegroundConfig,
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
        foregroundServiceConfig: _androidForegroundConfig,
      );
    } catch (_) {}
  }

  Future<void> cancelPeriodicSweep() async {
    if (!_initialized || !_isMobilePlatform) return;
    try {
      await Workmanager().cancelByUniqueName(
        BackgroundTasks.periodicSweepUniqueName,
      );
      await Workmanager().cancelByUniqueName(
        BackgroundTasks.nextDueCheckUniqueName,
      );
      _lastScheduledSweepMinutes = null;
      await _statusStore.setScheduledSweepMinutes(null);
    } catch (_) {}
  }
}
