import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trackup_native_scraper/trackup_native_scraper.dart';

import '../../data/database/app_database.dart';
import '../../data/preferences/timeout_store.dart';
import '../../data/preferences/user_preferences.dart';
import '../../services/background/background_scheduler.dart';
import '../../services/notifications/notification_service.dart';
import '../diagnostics/diagnostic_logger.dart';
import 'domain_health_tracker.dart';
import 'http_price_fetcher.dart';
import 'js_bundle_loader.dart';
import 'price_evaluation_service.dart';
import 'price_tracking_config.dart';
import 'scraped_price_result.dart';
import 'screenshot_diff_service.dart';
import 'tracking_types.dart';
import 'visual_tracking_config.dart';
import 'webview_config.dart';

/// Simple async FIFO semaphore capping concurrent headless WebView checks.
class AsyncSemaphore {
  AsyncSemaphore(this.maxCount);

  final int maxCount;
  int _active = 0;
  final Queue<Completer<void>> _waiters = Queue<Completer<void>>();

  Future<T> run<T>(Future<T> Function() action) async {
    if (_active >= maxCount) {
      final completer = Completer<void>();
      _waiters.addLast(completer);
      await completer.future;
    }
    _active++;
    try {
      return await action();
    } finally {
      _active--;
      if (_waiters.isNotEmpty) {
        _waiters.removeFirst().complete();
      }
    }
  }
}

enum CheckOutcome { updated, quarantined, unchanged, failed, skipped }

/// Coordinates Tier 1 pure-Dart HTTP + HTML/JSON-LD extraction and Tier 2
/// foreground WebView extraction, quarantine evaluation, Watch Logs, and alerts.
class HeadlessPriceChecker {
  HeadlessPriceChecker({
    required AppDatabase database,
    required JsBundleLoader jsBundleLoader,
    required TimeoutStore timeoutStore,
    required DomainHealthTracker domainHealthTracker,
    required NotificationService notificationService,
    required BackgroundScheduler backgroundScheduler,
    HttpPriceFetcher? httpFetcher,
    PriceEvaluationService evaluationService = const PriceEvaluationService(),
    ScreenshotStore? screenshotStore,
    this.screenshotCaptureOverride,
  }) : _db = database,
       _jsLoader = jsBundleLoader,
       _timeouts = timeoutStore,
       _healthTracker = domainHealthTracker,
       _notifications = notificationService,
       _scheduler = backgroundScheduler,
       _httpFetcher = httpFetcher ?? HttpPriceFetcher(),
       _evaluation = evaluationService,
       _screenshotStore = screenshotStore ?? ScreenshotStore();

  static const int _dedupCooldownMs = 60 * 1000;

  final AppDatabase _db;
  final JsBundleLoader _jsLoader;
  final TimeoutStore _timeouts;
  final DomainHealthTracker _healthTracker;
  final NotificationService _notifications;
  final BackgroundScheduler _scheduler;
  final HttpPriceFetcher _httpFetcher;
  final PriceEvaluationService _evaluation;
  final ScreenshotStore _screenshotStore;
  final Future<Uint8List?> Function(
    Product product,
    VisualTrackingConfig config,
    bool desktopMode,
  )?
  screenshotCaptureOverride;

  final AsyncSemaphore _semaphore = AsyncSemaphore(
    WebViewConfig.maxConcurrentChecks,
  );

  /// Live IDs of products currently undergoing a foreground/manual/all check
  /// so UI cards can display real-time checking progress.
  final ValueNotifier<Set<int>> activeCheckIds = ValueNotifier<Set<int>>(
    const <int>{},
  );

  /// Sweeps all due active products (`nextCheckAt == null || nextCheckAt <= now`),
  /// respecting optional [timeBudget] (e.g., iOS `BGAppRefreshTask` ~22s cap).
  Future<({int checked, int updated, int failed, bool hitBudget})>
  checkDueProducts({
    required UserPreferences prefs,
    required bool allowWebViewFallback,
    required String trigger,
    Duration? timeBudget,
  }) async {
    final startMs = DateTime.now().millisecondsSinceEpoch;
    final dueProducts = await _db.getDueActiveProducts(startMs);
    var checked = 0;
    var updated = 0;
    var failed = 0;
    var hitBudget = false;

    for (final product in dueProducts) {
      if (timeBudget != null) {
        final elapsed = DateTime.now().millisecondsSinceEpoch - startMs;
        if (elapsed >= timeBudget.inMilliseconds) {
          hitBudget = true;
          break;
        }
      }

      final outcome = await checkProduct(
        product.id,
        prefs: prefs,
        allowWebViewFallback: allowWebViewFallback,
        trigger: trigger,
      );
      if (outcome == CheckOutcome.skipped) continue;
      checked++;
      if (outcome == CheckOutcome.updated ||
          outcome == CheckOutcome.quarantined) {
        updated++;
      } else if (outcome == CheckOutcome.failed) {
        failed++;
      }
    }

    return (
      checked: checked,
      updated: updated,
      failed: failed,
      hitBudget: hitBudget,
    );
  }

  /// Checks every active tracked product sequentially and emits live progress.
  Future<({int checked, int updated, int failed})> checkAllActiveProducts({
    required UserPreferences prefs,
    bool allowWebViewFallback = true,
    String trigger = 'manual_all',
    void Function(int completed, int total)? onProgress,
  }) async {
    final active = await _db.getActiveTrackedProducts();
    var checked = 0;
    var updated = 0;
    var failed = 0;

    for (var i = 0; i < active.length; i++) {
      final outcome = await checkProduct(
        active[i].id,
        prefs: prefs,
        allowWebViewFallback: allowWebViewFallback,
        trigger: trigger,
      );
      if (outcome != CheckOutcome.skipped) {
        checked++;
        if (outcome == CheckOutcome.updated) {
          updated++;
        } else if (outcome == CheckOutcome.failed) {
          failed++;
        }
      }
      onProgress?.call(i + 1, active.length);
    }

    return (checked: checked, updated: updated, failed: failed);
  }

  Future<CheckOutcome> checkProduct(
    int productId, {
    required UserPreferences prefs,
    int retryCount = 0,
    bool allowWebViewFallback = true,
    String trigger = 'manual',
  }) async {
    return _semaphore.run(() async {
      final startedAt = DateTime.now().millisecondsSinceEpoch;
      final product = await _db.getProductById(productId);
      if (product == null || !product.isActive || product.isDeleted) {
        return CheckOutcome.skipped;
      }

      // Atomically claim a check slot in SQLite so overlapping WorkManager
      // sweeps and foreground timers cannot both check the same product.
      final intervalMs = prefs
          .effectiveIntervalDurationFor(productId)
          .inMilliseconds;
      final effectiveCooldownMs = math.min(
        _dedupCooldownMs,
        math.max(1000, intervalMs ~/ 2),
      );
      final ignoreCooldown =
          trigger == 'manual' ||
          trigger == 'manual_all' ||
          trigger == 'connectivity_restored';
      final requireDue =
          trigger == 'background_sweep' ||
          trigger == 'foreground_timer' ||
          trigger == 'foreground_catchup';
      final claimed = await _db.tryClaimProductCheck(
        productId: productId,
        nowMs: startedAt,
        cooldownMs: effectiveCooldownMs,
        ignoreCooldown: ignoreCooldown,
        requireDue: requireDue,
      );
      if (!claimed) {
        return CheckOutcome.skipped;
      }

      activeCheckIds.value = <int>{...activeCheckIds.value, productId};
      try {
        return await _performProductCheck(
          product: product,
          prefs: prefs,
          retryCount: retryCount,
          allowWebViewFallback: allowWebViewFallback,
          trigger: trigger,
          startedAt: startedAt,
        );
      } finally {
        activeCheckIds.value = <int>{...activeCheckIds.value}
          ..remove(productId);
      }
    });
  }

  Future<CheckOutcome> _performProductCheck({
    required Product product,
    required UserPreferences prefs,
    required int retryCount,
    required bool allowWebViewFallback,
    required String trigger,
    required int startedAt,
  }) async {
    final productId = product.id;
    final scheduledFor = product.nextCheckAt;
    if (product.isScreenshotTracking) {
      return _performVisualCheck(
        product: product,
        prefs: prefs,
        allowWebViewFallback: allowWebViewFallback,
        trigger: trigger,
        startedAt: startedAt,
        scheduledFor: scheduledFor,
      );
    }
    final config = PriceTrackingConfig.tryParseJsonString(
      product.priceExtractionConfigJson,
    );
    if (config == null || !config.isValid) {
      final reason = _healthTracker.classifyFailure(
        CheckFailureKind.selectorMissing,
      );
      await DiagnosticLogger.record(
        category: 'parser',
        level: 'error',
        productId: productId,
        message: 'Invalid or empty extraction config',
        detail: product.priceExtractionConfigJson,
      );
      await _db.recordCheckFailure(productId: productId, reason: reason);
      await _insertWatchLog(
        product: product,
        scheduledFor: scheduledFor,
        trigger: trigger,
        status: WatchLogStatus.failed,
        durationMs: DateTime.now().millisecondsSinceEpoch - startedAt,
        message: reason,
      );
      return CheckOutcome.failed;
    }

    final host = DomainHealthTracker.hostForUrl(product.url);
    final intervalMs = prefs
        .effectiveIntervalDurationFor(productId)
        .inMilliseconds;
    final timeoutMs = await _timeouts.getTimeoutMs(productId);

    ScrapedPriceResult? result;
    String? usedMethod;
    var httpRequiresJs = false;
    var httpChallenge = false;
    String? httpTechDetail;

    // Tier 1: Pure-Dart HTTP + HTML/JSON-LD extraction (works in background).
    if (product.preferredFetchMode != 'webview_foreground') {
      final httpOutcome = await _httpFetcher.fetchPrice(
        url: product.url,
        config: config,
        desktopMode: prefs.useDesktopMode,
        timeout: Duration(milliseconds: math.min(timeoutMs, 15000)),
      );

      if (httpOutcome.isOffline) {
        await DiagnosticLogger.record(
          category: 'network',
          level: 'warn',
          productId: productId,
          message: 'HTTP check skipped offline ($trigger)',
          detail: httpOutcome.errorMessage,
        );
        final latestLog = await _db.getLatestWatchLogForProduct(productId);
        if (latestLog?.status != WatchLogStatus.offlineSkipped) {
          await _insertWatchLog(
            product: product,
            scheduledFor: scheduledFor,
            trigger: trigger,
            status: WatchLogStatus.offlineSkipped,
            fetchMethod: FetchMethod.http,
            durationMs: DateTime.now().millisecondsSinceEpoch - startedAt,
            message: 'Offline — will check once back online',
          );
        }
        await _db.markOfflineDeferred(productId, startedAt);
        return CheckOutcome.failed;
      }

      if (httpOutcome.result != null &&
          httpOutcome.result!.parsedPrice != null) {
        result = httpOutcome.result;
        usedMethod = 'http';
      } else {
        httpChallenge = httpOutcome.isChallenge;
        httpRequiresJs = httpOutcome.requiresJsRender;
        httpTechDetail = httpOutcome.errorMessage;
      }
    }

    // Tier 2: WebView extraction (foreground or Android offscreen background).
    if (result == null &&
        allowWebViewFallback &&
        product.preferredFetchMode != 'http_only') {
      final webViewResult = await _runHeadlessExtraction(
        url: product.url,
        config: config,
        timeoutMs: timeoutMs,
        desktopMode: prefs.useDesktopMode,
        productId: productId,
      );
      if (webViewResult != null) {
        result = webViewResult;
        usedMethod = 'webview';
      }
    }

    if (result != null && result.isChallenge) {
      _healthTracker.recordFailure(host);
      await DiagnosticLogger.record(
        category: 'network',
        level: 'warn',
        productId: productId,
        message: 'Store returned challenge page ($usedMethod)',
        detail: product.url,
      );
      final reason = _healthTracker.classifyFailure(CheckFailureKind.challenge);
      await _db.recordCheckFailure(productId: productId, reason: reason);
      await _db.scheduleNextCheck(productId, startedAt + intervalMs);
      await _insertWatchLog(
        product: product,
        scheduledFor: scheduledFor,
        trigger: trigger,
        status: WatchLogStatus.failed,
        fetchMethod: usedMethod ?? FetchMethod.http,
        durationMs: DateTime.now().millisecondsSinceEpoch - startedAt,
        message: reason,
      );
      return CheckOutcome.failed;
    }

    if (result != null && result.parsedPrice != null) {
      await _timeouts.resetToDefault(productId);
      _healthTracker.recordSuccess(host);
      final outcome = await _applyEvaluation(
        product: product,
        result: result,
        prefs: prefs,
        scheduledFor: scheduledFor,
        trigger: trigger,
        fetchMethod: usedMethod ?? 'http',
        startedAt: startedAt,
      );
      await _db.scheduleNextCheck(productId, startedAt + intervalMs);
      return outcome;
    }

    // When WebView fallback is unavailable in this execution context and HTTP
    // hit JS-required/challenge, record clean user message & internal details.
    if (!allowWebViewFallback && (httpRequiresJs || httpChallenge)) {
      await DiagnosticLogger.record(
        category: 'background',
        level: 'info',
        productId: productId,
        message: httpChallenge
            ? 'Background HTTP hit challenge'
            : 'Background HTTP deferred JS-rendered page',
        detail: httpTechDetail ?? product.url,
      );
      final reason = httpChallenge
          ? _healthTracker.classifyFailure(CheckFailureKind.challenge)
          : 'Needs quick in-app refresh — will update next check';
      await _db.recordCheckFailure(productId: productId, reason: reason);
      await _db.scheduleNextCheck(productId, startedAt + intervalMs);
      await _insertWatchLog(
        product: product,
        scheduledFor: scheduledFor,
        trigger: trigger,
        status: WatchLogStatus.failed,
        fetchMethod: FetchMethod.http,
        durationMs: DateTime.now().millisecondsSinceEpoch - startedAt,
        message: reason,
      );
      return CheckOutcome.failed;
    }

    // Extraction timed out or returned null without challenge ->
    // escalate timeout and attempt structural re-anchoring if eligible.
    await _timeouts.escalateTimeout(productId);

    if (allowWebViewFallback && _evaluation.canAttemptReanchor(product)) {
      final reanchored = await _runReanchorPass(
        url: product.url,
        savedConfig: config,
        timeoutMs: await _timeouts.getTimeoutMs(productId),
        desktopMode: prefs.useDesktopMode,
      );
      if (reanchored != null && reanchored.config.isValid) {
        final decision = _evaluation.evaluate(
          product: product,
          result: reanchored.result,
          isFreshReanchor: true,
        );
        if (decision is! RejectReading) {
          await _db.updateProductExtractionConfig(
            productId: productId,
            config: reanchored.config,
            currency: reanchored.result.currency.isNotEmpty
                ? reanchored.result.currency
                : null,
          );
          await _db.stampReanchorAttempt(productId, succeeded: true);
          final outcome = await _commitDecision(
            product: product,
            decision: decision,
            prefs: prefs,
            scheduledFor: scheduledFor,
            trigger: trigger,
            fetchMethod: 'webview',
            startedAt: startedAt,
          );
          await _db.scheduleNextCheck(productId, startedAt + intervalMs);
          return outcome;
        }
      }
      await _db.stampReanchorAttempt(productId, succeeded: false);
    }

    _healthTracker.recordFailure(host);
    await _scheduler.scheduleDeferredRetry(productId, retryCount);
    final isHttpError =
        httpTechDetail != null && httpTechDetail.startsWith('HTTP ');
    final httpCode = isHttpError
        ? int.tryParse(httpTechDetail.replaceFirst('HTTP ', '').trim())
        : null;
    final failureKind = isHttpError
        ? CheckFailureKind.httpError
        : (result == null
              ? CheckFailureKind.timeout
              : CheckFailureKind.selectorMissing);
    await DiagnosticLogger.record(
      category: 'parser',
      level: 'error',
      productId: productId,
      message: 'Price extraction failed ($trigger)',
      detail:
          'kind=${failureKind.name} http=${httpTechDetail ?? 'none'} url=${product.url}',
    );
    final reason = _healthTracker.classifyFailure(
      failureKind,
      httpStatus: httpCode,
    );
    await _db.recordCheckFailure(productId: productId, reason: reason);
    await _db.scheduleNextCheck(productId, startedAt + intervalMs);
    await _insertWatchLog(
      product: product,
      scheduledFor: scheduledFor,
      trigger: trigger,
      status: WatchLogStatus.failed,
      fetchMethod: allowWebViewFallback ? 'webview' : FetchMethod.http,
      durationMs: DateTime.now().millisecondsSinceEpoch - startedAt,
      message: reason,
    );
    return CheckOutcome.failed;
  }

  Future<CheckOutcome> _applyEvaluation({
    required Product product,
    required ScrapedPriceResult result,
    required UserPreferences prefs,
    required int? scheduledFor,
    required String trigger,
    required String fetchMethod,
    required int startedAt,
  }) async {
    final decision = _evaluation.evaluate(product: product, result: result);
    return _commitDecision(
      product: product,
      decision: decision,
      prefs: prefs,
      scheduledFor: scheduledFor,
      trigger: trigger,
      fetchMethod: fetchMethod,
      startedAt: startedAt,
    );
  }

  Future<CheckOutcome> _commitDecision({
    required Product product,
    required PriceEvaluationDecision decision,
    required UserPreferences prefs,
    required int? scheduledFor,
    required String trigger,
    required String fetchMethod,
    required int startedAt,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final durationMs = now - startedAt;

    switch (decision) {
      case RejectReading(:final reason):
        await DiagnosticLogger.record(
          category: 'parser',
          level: 'warn',
          productId: product.id,
          message: 'Rejected price reading',
          detail: '$fetchMethod: $reason',
        );
        const userReason =
            'Could not verify the current price — will retry next check.';
        await _db.recordCheckFailure(productId: product.id, reason: userReason);
        await _insertWatchLog(
          product: product,
          scheduledFor: scheduledFor,
          trigger: trigger,
          status: WatchLogStatus.failed,
          fetchMethod: fetchMethod,
          durationMs: durationMs,
          message: userReason,
        );
        return CheckOutcome.unchanged;

      case QuarantinePending(:final pendingPrice, :final reason):
        await DiagnosticLogger.record(
          category: 'parser',
          level: 'info',
          productId: product.id,
          message: 'Quarantined unusual price reading ($pendingPrice)',
          detail: reason,
        );
        await _db.storePendingPrice(
          productId: product.id,
          pendingPrice: pendingPrice,
          timestampMs: now,
        );
        await _scheduler.scheduleConfirmationCheck(product.id);
        final delta = pendingPrice - product.currentPrice;
        final pct = product.currentPrice > 0
            ? (delta / product.currentPrice) * 100.0
            : null;
        await _insertWatchLog(
          product: product,
          scheduledFor: scheduledFor,
          trigger: trigger,
          status: WatchLogStatus.quarantined,
          previousPrice: product.currentPrice,
          observedPrice: pendingPrice,
          deltaAmount: delta,
          deltaPercent: pct,
          fetchMethod: fetchMethod,
          durationMs: durationMs,
          message: 'Verifying unusual price change',
        );
        return CheckOutcome.quarantined;

      case SwitchCurrencySilently(:final newPrice, :final newCurrency):
        await _db.commitEvaluatedPrice(
          productId: product.id,
          newPrice: newPrice,
          newCurrency: newCurrency,
          isOutOfStock: false,
          recordHistory: false,
          timestampMs: now,
        );
        await _insertWatchLog(
          product: product,
          scheduledFor: scheduledFor,
          trigger: trigger,
          status: WatchLogStatus.unchanged,
          previousPrice: product.currentPrice,
          observedPrice: newPrice,
          currency: newCurrency,
          fetchMethod: fetchMethod,
          durationMs: durationMs,
          message: 'Updated currency to $newCurrency',
        );
        return CheckOutcome.updated;

      case CommitPrice(
        :final newPrice,
        :final oldPrice,
        :final isOutOfStock,
        :final alertType,
      ):
        final changed = (newPrice - oldPrice).abs() > 0.009;
        await _db.commitEvaluatedPrice(
          productId: product.id,
          newPrice: newPrice,
          isOutOfStock: isOutOfStock,
          recordHistory: changed,
          timestampMs: now,
        );

        final delta = newPrice - oldPrice;
        final pct = oldPrice > 0 ? (delta / oldPrice) * 100.0 : null;
        final status = isOutOfStock
            ? WatchLogStatus.outOfStock
            : alertType == AlertChangeType.target
            ? WatchLogStatus.targetHit
            : changed && delta < 0
            ? WatchLogStatus.dropped
            : changed && delta > 0
            ? WatchLogStatus.rose
            : WatchLogStatus.unchanged;

        await _insertWatchLog(
          product: product,
          scheduledFor: scheduledFor,
          trigger: trigger,
          status: status,
          previousPrice: oldPrice,
          observedPrice: newPrice,
          deltaAmount: changed ? delta : 0.0,
          deltaPercent: changed ? pct : 0.0,
          fetchMethod: fetchMethod,
          durationMs: durationMs,
          message: isOutOfStock ? 'Marked out of stock' : null,
        );

        if (alertType != null) {
          await _db.insertNotificationHistory(
            NotificationHistoryEntriesCompanion.insert(
              productId: product.id,
              productName: product.name,
              productUrl: product.url,
              oldPrice: oldPrice,
              newPrice: newPrice,
              currency: product.currency,
              timestamp: now,
              changeType: alertType,
            ),
          );
          await _notifications.showPriceAlert(
            product: product,
            oldPrice: oldPrice,
            newPrice: newPrice,
            changeType: alertType,
            prefs: prefs,
          );
        }
        return changed ? CheckOutcome.updated : CheckOutcome.unchanged;
    }
  }

  Future<void> _insertWatchLog({
    required Product product,
    required int? scheduledFor,
    required String trigger,
    required String status,
    double? previousPrice,
    double? observedPrice,
    double? deltaAmount,
    double? deltaPercent,
    String? currency,
    String? fetchMethod,
    int? durationMs,
    String? message,
  }) async {
    await _db.insertWatchLog(
      WatchLogEntriesCompanion.insert(
        productId: product.id,
        timestamp: DateTime.now().millisecondsSinceEpoch,
        scheduledFor: Value(scheduledFor),
        trigger: trigger,
        status: status,
        previousPrice: Value(previousPrice ?? product.currentPrice),
        observedPrice: Value(observedPrice),
        deltaAmount: Value(deltaAmount),
        deltaPercent: Value(deltaPercent),
        currency: Value(currency ?? product.currency),
        fetchMethod: Value(fetchMethod),
        durationMs: Value(durationMs),
        message: Value(message),
      ),
    );
  }

  Future<CheckOutcome> _performVisualCheck({
    required Product product,
    required UserPreferences prefs,
    required bool allowWebViewFallback,
    required String trigger,
    required int startedAt,
    required int? scheduledFor,
  }) async {
    final productId = product.id;
    final intervalMs = prefs
        .effectiveIntervalDurationFor(productId)
        .inMilliseconds;
    final visualConfig =
        VisualTrackingConfig.tryParseJsonString(product.visualConfigJson) ??
        const VisualTrackingConfig();

    if (!allowWebViewFallback && screenshotCaptureOverride == null) {
      await _db.scheduleNextCheck(productId, startedAt + intervalMs);
      await _insertWatchLog(
        product: product,
        scheduledFor: scheduledFor,
        trigger: trigger,
        status: WatchLogStatus.failed,
        fetchMethod: FetchMethod.webviewScreenshot,
        durationMs: DateTime.now().millisecondsSinceEpoch - startedAt,
        message: 'Needs quick in-app refresh to capture screenshot',
      );
      return CheckOutcome.failed;
    }

    final timeoutMs = await _timeouts.getTimeoutMs(productId);
    final latestBytes = screenshotCaptureOverride != null
        ? await screenshotCaptureOverride!(
            product,
            visualConfig,
            prefs.useDesktopMode,
          )
        : await _captureVisualScreenshot(
            url: product.url,
            config: visualConfig,
            timeoutMs: timeoutMs,
            desktopMode: prefs.useDesktopMode,
            productId: productId,
          );

    final durationMs = DateTime.now().millisecondsSinceEpoch - startedAt;
    if (latestBytes == null || latestBytes.isEmpty) {
      await _timeouts.escalateTimeout(productId);
      const reason = 'Could not capture webpage screenshot';
      await _db.recordCheckFailure(productId: productId, reason: reason);
      await _db.scheduleNextCheck(productId, startedAt + intervalMs);
      await _insertWatchLog(
        product: product,
        scheduledFor: scheduledFor,
        trigger: trigger,
        status: WatchLogStatus.failed,
        fetchMethod: FetchMethod.webviewScreenshot,
        durationMs: durationMs,
        message: reason,
      );
      return CheckOutcome.failed;
    }

    await _timeouts.resetToDefault(productId);
    final baselineBytes = await _screenshotStore.readBaseline(productId);
    if (baselineBytes == null || baselineBytes.isEmpty) {
      final latestPath = await _screenshotStore.saveInitialBaseline(
        productId,
        latestBytes,
      );
      await _db.recordVisualCheckResult(
        productId: productId,
        diffPercent: 0.0,
        checkedAt: startedAt,
        imageUrl: latestPath,
      );
      await _db.scheduleNextCheck(productId, startedAt + intervalMs);
      await _insertWatchLog(
        product: product,
        scheduledFor: scheduledFor,
        trigger: trigger,
        status: WatchLogStatus.visualUnchanged,
        deltaPercent: 0.0,
        fetchMethod: FetchMethod.webviewScreenshot,
        durationMs: durationMs,
        message: 'Baseline screenshot captured',
      );
      return CheckOutcome.unchanged;
    }

    final diff = await ScreenshotDiffService.comparePngs(
      baselineBytes,
      latestBytes,
    );
    final threshold = product.visualDiffThreshold.clamp(1, 50);
    final exceeded = diff.diffPercent >= threshold;
    final latestPath = await _screenshotStore.recordComparison(
      productId,
      latestBytes: latestBytes,
      diffBytes: diff.diffPngBytes,
      exceededThreshold: exceeded,
    );
    await _db.recordVisualCheckResult(
      productId: productId,
      diffPercent: diff.diffPercent,
      checkedAt: startedAt,
      imageUrl: latestPath,
    );
    await _db.scheduleNextCheck(productId, startedAt + intervalMs);

    if (exceeded) {
      await _insertWatchLog(
        product: product,
        scheduledFor: scheduledFor,
        trigger: trigger,
        status: WatchLogStatus.visualChanged,
        deltaPercent: diff.diffPercent,
        fetchMethod: FetchMethod.webviewScreenshot,
        durationMs: durationMs,
        message:
            'Visual change: ${diff.diffPercent.toStringAsFixed(1)}% (threshold $threshold%)',
      );
      await _db.insertNotificationHistory(
        NotificationHistoryEntriesCompanion.insert(
          productId: productId,
          productName: product.name,
          productUrl: product.url,
          oldPrice: 0.0,
          newPrice: diff.diffPercent,
          currency: '%',
          timestamp: startedAt,
          changeType: AlertChangeType.visualChange,
        ),
      );
      await _notifications.showVisualChangeAlert(
        product: product,
        diffPercent: diff.diffPercent,
        thresholdPercent: threshold,
        prefs: prefs,
      );
      return CheckOutcome.updated;
    }

    await _insertWatchLog(
      product: product,
      scheduledFor: scheduledFor,
      trigger: trigger,
      status: WatchLogStatus.visualUnchanged,
      deltaPercent: diff.diffPercent,
      fetchMethod: FetchMethod.webviewScreenshot,
      durationMs: durationMs,
      message:
          'No significant visual change (${diff.diffPercent.toStringAsFixed(1)}%)',
    );
    return CheckOutcome.unchanged;
  }

  Future<Uint8List?> _captureVisualScreenshot({
    required String url,
    required VisualTrackingConfig config,
    required int timeoutMs,
    required bool desktopMode,
    required int productId,
  }) async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        final bytes = await TrackUpNativeScraper.captureScreenshot(
          url: url,
          timeoutMs: timeoutMs,
          userAgent: WebViewConfig.userAgentFor(desktopMode: desktopMode),
          viewportWidth: config.viewportWidth,
          viewportHeight: config.viewportHeight,
          scrollX: config.scrollX,
          scrollY: config.scrollY,
          cropLeft: config.cropLeft,
          cropTop: config.cropTop,
          cropWidth: config.cropWidth,
          cropHeight: config.cropHeight,
          headers: WebViewConfig.navHeaders,
          blockedHosts: WebViewConfig.blockedAnalyticsHosts.toList(
            growable: false,
          ),
          blockedExtensions: WebViewConfig.blockedMediaExtensions.toList(
            growable: false,
          ),
        );
        if (bytes != null && bytes.isNotEmpty) {
          return bytes;
        }
      } on MissingPluginException {
        // Fall through to HeadlessInAppWebView in foreground/unlinked runners.
      } catch (err) {
        await DiagnosticLogger.record(
          category: 'webview',
          level: 'error',
          productId: productId,
          message: 'Offscreen screenshot capture exception',
          detail: err.toString(),
        );
        return null;
      }
    }

    final completer = Completer<Uint8List?>();
    HeadlessInAppWebView? headless;
    Timer? guardTimer;
    Timer? fallbackTimer;
    var loadGeneration = 0;
    var captureStartedForGen = -1;
    final maxWaitMs = (timeoutMs - 4000).clamp(4000, 15000);

    Future<void> captureForGeneration(
      InAppWebViewController controller,
      int gen,
    ) async {
      if (completer.isCompleted || loadGeneration != gen) return;
      if (captureStartedForGen == gen) return;
      captureStartedForGen = gen;
      fallbackTimer?.cancel();
      try {
        final rawShot = await controller.takeScreenshot();
        if (rawShot != null && rawShot.isNotEmpty && config.hasCrop) {
          final cropped = await ScreenshotDiffService.cropPngNormalized(
            rawShot,
            left: config.cropLeft!,
            top: config.cropTop!,
            width: config.cropWidth!,
            height: config.cropHeight!,
          );
          if (!completer.isCompleted) completer.complete(cropped);
          return;
        }
        if (!completer.isCompleted) completer.complete(rawShot);
      } catch (_) {
        if (!completer.isCompleted) completer.complete(null);
      }
    }

    const netTrackerShim = '''
if (!window.__tuNetTracker) {
  window.__tuNetTracker = { inFlight: 0, lastNetAt: Date.now() };
  try {
    var origFetch = window.fetch;
    if (typeof origFetch === 'function') {
      window.fetch = function() {
        var t = window.__tuNetTracker;
        t.inFlight++;
        t.lastNetAt = Date.now();
        var dec = function() { t.inFlight = Math.max(0, t.inFlight - 1); t.lastNetAt = Date.now(); };
        try {
          return origFetch.apply(this, arguments).then(function(r) { dec(); return r; }, function(e) { dec(); throw e; });
        } catch (err) { dec(); throw err; }
      };
    }
  } catch (_) {}
  try {
    var origSend = XMLHttpRequest.prototype.send;
    if (typeof origSend === 'function') {
      XMLHttpRequest.prototype.send = function() {
        var t = window.__tuNetTracker;
        t.inFlight++;
        t.lastNetAt = Date.now();
        var done = false;
        var dec = function() { if (done) return; done = true; t.inFlight = Math.max(0, t.inFlight - 1); t.lastNetAt = Date.now(); };
        this.addEventListener('loadend', dec, { once: true });
        try { return origSend.apply(this, arguments); } catch (err) { dec(); throw err; }
      };
    }
  } catch (_) {}
}
''';

    String buildReadinessJs(int gen) =>
        '''
(function() {
  $netTrackerShim
  if (window.__tuShotGen && window.__tuShotGen === $gen) return;
  window.__tuShotGen = $gen;
  var GEN = $gen, SCROLL_X = ${config.scrollX}, SCROLL_Y = ${config.scrollY};
  var MIN_SETTLE = 1200, MAX_WAIT = $maxWaitMs;
  var start = Date.now(), lastMutAt = start, lastLayoutAt = start;
  var lastHeight = (document.documentElement ? document.documentElement.scrollHeight : 0) || 0;
  var lastResCount = 0, didScroll = (SCROLL_X <= 0 && SCROLL_Y <= 0), scrollSettledAt = 0, finalized = false;
  var tracker = window.__tuNetTracker;
  try { lastResCount = performance.getEntriesByType('resource').length; } catch (_) {}
  var observer = null;
  try {
    observer = new MutationObserver(function() { lastMutAt = Date.now(); });
    if (document.documentElement) observer.observe(document.documentElement, { childList: true, subtree: true, attributes: true, characterData: true });
  } catch (_) {}
  function cleanup() {
    if (observer) { try { observer.disconnect(); } catch (_) {} observer = null; }
    if (timer) { clearInterval(timer); timer = null; }
  }
  function finishReady() {
    if (finalized) return;
    finalized = true;
    cleanup();
    if (!didScroll) { didScroll = true; try { window.scrollTo(SCROLL_X, SCROLL_Y); } catch (_) {} }
    var emit = function() {
      try {
        if (window.flutter_inappwebview && window.flutter_inappwebview.callHandler) {
          window.flutter_inappwebview.callHandler('onScreenshotPageReady', GEN);
        }
      } catch (_) {}
    };
    if (typeof requestAnimationFrame === 'function') {
      requestAnimationFrame(function() { requestAnimationFrame(emit); });
    } else { setTimeout(emit, 120); }
  }
  function hasNonBlankContent() {
    try {
      var body = document.body;
      if (!body) return false;
      if ((body.innerText || body.textContent || '').trim().length > 0) return true;
      var media = body.querySelectorAll('img, canvas, svg, video');
      for (var i = 0; i < media.length && i < 30; i++) {
        var r = media[i].getBoundingClientRect();
        if (r.width >= 20 && r.height >= 20 && (media[i].tagName !== 'IMG' || (media[i].complete && media[i].naturalWidth > 0))) return true;
      }
    } catch (_) {}
    return false;
  }
  function visibleImagesReady() {
    try {
      var imgs = document.querySelectorAll('img'), vh = window.innerHeight || 1920;
      for (var i = 0; i < imgs.length && i < 60; i++) {
        var r = imgs[i].getBoundingClientRect();
        if (r.width < 10 || r.height < 10 || r.bottom < -200 || r.top > vh + 200) continue;
        if (!imgs[i].complete) return false;
      }
    } catch (_) {}
    return true;
  }
  var timer = setInterval(function() {
    if (window.__tuShotGen !== GEN || finalized) { cleanup(); return; }
    var now = Date.now(), elapsed = now - start;
    try { var rc = performance.getEntriesByType('resource').length; if (rc !== lastResCount) { lastResCount = rc; tracker.lastNetAt = now; } } catch (_) {}
    try { var h = (document.documentElement ? document.documentElement.scrollHeight : 0) || 0; if (h !== lastHeight) { lastHeight = h; lastLayoutAt = now; } } catch (_) {}
    if (elapsed >= MAX_WAIT) { finishReady(); return; }
    var netQuiet = tracker.inFlight === 0 && (now - tracker.lastNetAt >= 1000);
    var domQuiet = (now - lastMutAt >= 1000);
    var layoutQuiet = (now - lastLayoutAt >= 800);
    var fontsOk = elapsed >= 5000 || !(document.fonts && document.fonts.status && document.fonts.status !== 'loaded');
    var imgsOk = elapsed >= 8000 || visibleImagesReady();
    if (elapsed >= MIN_SETTLE && document.readyState === 'complete' && netQuiet && domQuiet && layoutQuiet && hasNonBlankContent() && imgsOk && fontsOk) {
      if (!didScroll) {
        didScroll = true; scrollSettledAt = now; lastMutAt = now; tracker.lastNetAt = now;
        try { window.scrollTo(SCROLL_X, SCROLL_Y); } catch (_) {}
        return;
      }
      if (scrollSettledAt > 0 && (now - scrollSettledAt < 700)) return;
      finishReady();
    }
  }, 250);
})();
''';

    try {
      headless = HeadlessInAppWebView(
        initialSize: Size(
          config.viewportWidth.toDouble().clamp(360, 1440),
          config.viewportHeight.toDouble().clamp(480, 2400),
        ),
        initialUrlRequest: URLRequest(
          url: WebUri(url),
          headers: WebViewConfig.navHeaders,
        ),
        initialSettings: InAppWebViewSettings(
          javaScriptEnabled: true,
          domStorageEnabled: true,
          loadsImagesAutomatically: true,
          userAgent: WebViewConfig.userAgentFor(desktopMode: desktopMode),
          contentBlockers: WebViewConfig.buildContentBlockers(),
        ),
        onWebViewCreated: (controller) {
          controller.addJavaScriptHandler(
            handlerName: 'onScreenshotPageReady',
            callback: (args) async {
              final rawGen = args.isNotEmpty ? args.first : null;
              final gen = rawGen is num ? rawGen.toInt() : loadGeneration;
              await captureForGeneration(controller, gen);
            },
          );
        },
        onLoadStart: (controller, _) async {
          loadGeneration++;
          fallbackTimer?.cancel();
          await controller.evaluateJavascript(source: netTrackerShim);
        },
        onLoadStop: (controller, _) async {
          final gen = loadGeneration;
          fallbackTimer?.cancel();
          await controller.evaluateJavascript(source: buildReadinessJs(gen));
          fallbackTimer = Timer(Duration(milliseconds: maxWaitMs + 1500), () {
            unawaited(captureForGeneration(controller, gen));
          });
        },
      );

      guardTimer = Timer(Duration(milliseconds: timeoutMs), () {
        if (!completer.isCompleted) completer.complete(null);
      });

      await headless.run();
      return await completer.future;
    } catch (_) {
      return null;
    } finally {
      guardTimer?.cancel();
      fallbackTimer?.cancel();
      await headless?.dispose();
    }
  }

  Future<ScrapedPriceResult?> _runHeadlessExtraction({
    required String url,
    required PriceTrackingConfig config,
    required int timeoutMs,
    required bool desktopMode,
    int? productId,
  }) async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        final jsBudget = math.max(800, timeoutMs - 3000);
        final script = await _jsLoader.buildBackgroundExtractorScript(
          config,
          jsBudgetMs: jsBudget,
        );
        final rawJson = await TrackUpNativeScraper.extractPrice(
          url: url,
          script: script,
          timeoutMs: timeoutMs,
          userAgent: WebViewConfig.userAgentFor(desktopMode: desktopMode),
          headers: WebViewConfig.navHeaders,
          blockedHosts: WebViewConfig.blockedAnalyticsHosts.toList(
            growable: false,
          ),
          blockedExtensions: WebViewConfig.blockedMediaExtensions.toList(
            growable: false,
          ),
        );
        if (rawJson == null) {
          await DiagnosticLogger.record(
            category: 'webview',
            level: 'warn',
            productId: productId,
            message: 'Offscreen WebView timed out after ${timeoutMs}ms',
            detail: url,
          );
          return null;
        }
        return ScrapedPriceResult.tryParseJsonString(rawJson);
      } on MissingPluginException {
        // Fall through to HeadlessInAppWebView in tests or unlinked runners.
      } catch (err) {
        await DiagnosticLogger.record(
          category: 'webview',
          level: 'error',
          productId: productId,
          message: 'Offscreen WebView exception',
          detail: err.toString(),
        );
        return null;
      }
    }

    final completer = Completer<ScrapedPriceResult?>();
    HeadlessInAppWebView? headless;
    Timer? guardTimer;

    try {
      final startMs = DateTime.now().millisecondsSinceEpoch;
      headless = HeadlessInAppWebView(
        initialSize: const Size(1080, 915),
        initialUrlRequest: URLRequest(
          url: WebUri(url),
          headers: WebViewConfig.navHeaders,
        ),
        initialSettings: InAppWebViewSettings(
          javaScriptEnabled: true,
          domStorageEnabled: true,
          loadsImagesAutomatically: false,
          userAgent: WebViewConfig.userAgentFor(desktopMode: desktopMode),
          contentBlockers: WebViewConfig.buildContentBlockers(),
        ),
        onWebViewCreated: (controller) {
          controller.addJavaScriptHandler(
            handlerName: 'onPriceResult',
            callback: (args) {
              if (!completer.isCompleted) {
                completer.complete(
                  args.isEmpty
                      ? null
                      : ScrapedPriceResult.tryParseJsonString(
                          args.first?.toString(),
                        ),
                );
              }
            },
          );
        },
        onLoadStop: (controller, _) async {
          final elapsed = DateTime.now().millisecondsSinceEpoch - startMs;
          final jsBudget = math.max(800, timeoutMs - elapsed - 1200);
          final script = await _jsLoader.buildBackgroundExtractorScript(
            config,
            jsBudgetMs: jsBudget,
          );
          await controller.evaluateJavascript(source: script);
        },
      );

      guardTimer = Timer(Duration(milliseconds: timeoutMs), () {
        if (!completer.isCompleted) {
          DiagnosticLogger.record(
            category: 'webview',
            level: 'warn',
            productId: productId,
            message: 'Headless WebView timed out after ${timeoutMs}ms',
            detail: url,
          );
          completer.complete(null);
        }
      });

      await headless.run();
      return await completer.future;
    } catch (err) {
      await DiagnosticLogger.record(
        category: 'webview',
        level: 'error',
        productId: productId,
        message: 'Headless WebView exception',
        detail: err.toString(),
      );
      return null;
    } finally {
      guardTimer?.cancel();
      await headless?.dispose();
    }
  }

  Future<({PriceTrackingConfig config, ScrapedPriceResult result})?>
  _runReanchorPass({
    required String url,
    required PriceTrackingConfig savedConfig,
    required int timeoutMs,
    required bool desktopMode,
  }) async {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        final script = await _jsLoader.buildAutoDetectorScript(
          existingConfig: savedConfig,
        );
        final raw = await TrackUpNativeScraper.evaluateScript(
          url: url,
          script: script,
          settleMs: 1500,
          timeoutMs: timeoutMs,
          userAgent: WebViewConfig.userAgentFor(desktopMode: desktopMode),
          headers: WebViewConfig.navHeaders,
          blockedHosts: WebViewConfig.blockedAnalyticsHosts.toList(
            growable: false,
          ),
          blockedExtensions: WebViewConfig.blockedMediaExtensions.toList(
            growable: false,
          ),
        );
        if (raw == null || raw.isEmpty) return null;
        final decoded = jsonDecode(raw);
        if (decoded is List && decoded.isNotEmpty && decoded.first is Map) {
          final map = (decoded.first as Map).map(
            (k, v) => MapEntry(k.toString(), v),
          );
          final candidate = PriceTrackingConfig.fromJson(map);
          final parsed = ScrapedPriceResult(
            price: candidate.price ?? candidate.originalPriceText ?? '',
            source: 'dom',
            symbol: candidate.contextElements['currencySymbol'] ?? '',
            score: 60,
          );
          return (config: candidate, result: parsed);
        }
        return null;
      } on MissingPluginException {
        // Fall through to HeadlessInAppWebView in tests or unlinked runners.
      } catch (_) {
        return null;
      }
    }

    final completer =
        Completer<({PriceTrackingConfig config, ScrapedPriceResult result})?>();
    HeadlessInAppWebView? headless;
    Timer? guardTimer;

    try {
      headless = HeadlessInAppWebView(
        initialSize: const Size(1080, 915),
        initialUrlRequest: URLRequest(
          url: WebUri(url),
          headers: WebViewConfig.navHeaders,
        ),
        initialSettings: InAppWebViewSettings(
          javaScriptEnabled: true,
          domStorageEnabled: true,
          loadsImagesAutomatically: false,
          userAgent: WebViewConfig.userAgentFor(desktopMode: desktopMode),
          contentBlockers: WebViewConfig.buildContentBlockers(),
        ),
        onLoadStop: (controller, _) async {
          await Future<void>.delayed(const Duration(milliseconds: 1500));
          final script = await _jsLoader.buildAutoDetectorScript(
            existingConfig: savedConfig,
          );
          final raw = await controller.evaluateJavascript(source: script);
          final decoded = raw is String ? jsonDecode(raw) : raw;
          if (decoded is List && decoded.isNotEmpty && decoded.first is Map) {
            final map = (decoded.first as Map).map(
              (k, v) => MapEntry(k.toString(), v),
            );
            final candidate = PriceTrackingConfig.fromJson(map);
            final parsed = ScrapedPriceResult(
              price: candidate.price ?? candidate.originalPriceText ?? '',
              source: 'dom',
              symbol: candidate.contextElements['currencySymbol'] ?? '',
              score: 60,
            );
            if (!completer.isCompleted) {
              completer.complete((config: candidate, result: parsed));
              return;
            }
          }
          if (!completer.isCompleted) completer.complete(null);
        },
      );

      guardTimer = Timer(Duration(milliseconds: timeoutMs), () {
        if (!completer.isCompleted) completer.complete(null);
      });

      await headless.run();
      return await completer.future;
    } catch (_) {
      return null;
    } finally {
      guardTimer?.cancel();
      await headless?.dispose();
    }
  }
}
