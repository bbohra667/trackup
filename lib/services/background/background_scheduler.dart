import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

import '../../core/tracking/price_evaluation_service.dart';

/// Task names and unique work identifiers mirrored from the background topology.
abstract final class BackgroundTasks {
  static const String priceCheckTask = 'trackup.priceCheck';
  static const String autoPauseTask = 'trackup.autoPauseCheck';
  static const String seasonalReminderTask = 'trackup.seasonalReminder';

  static String productPeriodicName(int productId) =>
      'PriceCheckWorker_product_$productId';
  static String productConfirmName(int productId) =>
      'PriceCheckConfirm_$productId';
  static String productRetryName(int productId) => 'PriceCheckRetry_$productId';
  static const String autoPauseUniqueName = 'auto_pause_check';
  static const String seasonalUniqueName = 'black_friday_reminder';
}

/// Schedules WorkManager background price checks, confirmation passes, deferred
/// retries, and watchlist limit checks on mobile targets.
class BackgroundScheduler {
  bool _initialized = false;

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

  Future<void> scheduleProductCheck(
    int productId, {
    required int intervalMinutes,
  }) async {
    if (!_initialized || !_isMobilePlatform) return;
    final clampedMinutes = intervalMinutes < 15 ? 15 : intervalMinutes;
    try {
      await Workmanager().registerPeriodicTask(
        BackgroundTasks.productPeriodicName(productId),
        BackgroundTasks.priceCheckTask,
        frequency: Duration(minutes: clampedMinutes),
        inputData: <String, dynamic>{'productId': productId},
        existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
        backoffPolicy: BackoffPolicy.exponential,
        backoffPolicyDelay: const Duration(seconds: 10),
        constraints: Constraints(networkType: NetworkType.connected),
      );
    } catch (_) {}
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

  Future<void> scheduleAutoPauseCheck() async {
    if (!_initialized || !_isMobilePlatform) return;
    try {
      await Workmanager().registerPeriodicTask(
        BackgroundTasks.autoPauseUniqueName,
        BackgroundTasks.autoPauseTask,
        frequency: const Duration(hours: 6),
        existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
      );
    } catch (_) {}
  }

  Future<void> cancelProductCheck(int productId) async {
    if (!_initialized || !_isMobilePlatform) return;
    try {
      await Workmanager().cancelByUniqueName(
        BackgroundTasks.productPeriodicName(productId),
      );
    } catch (_) {}
  }
}
