import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/database/app_database.dart';
import '../../data/preferences/timeout_store.dart';
import '../../data/preferences/user_preferences.dart';
import '../../services/background/background_scheduler.dart';
import '../../services/notifications/notification_service.dart';
import 'domain_health_tracker.dart';
import 'js_bundle_loader.dart';
import 'price_evaluation_service.dart';
import 'price_tracking_config.dart';
import 'scraped_price_result.dart';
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

/// Coordinates offscreen headless WebView scraping, adaptive timeouts,
/// 12-hour gated structural re-anchoring, quarantine evaluation, and alerts.
class HeadlessPriceChecker {
  HeadlessPriceChecker({
    required AppDatabase database,
    required JsBundleLoader jsBundleLoader,
    required TimeoutStore timeoutStore,
    required DomainHealthTracker domainHealthTracker,
    required NotificationService notificationService,
    required BackgroundScheduler backgroundScheduler,
    PriceEvaluationService evaluationService = const PriceEvaluationService(),
  }) : _db = database,
       _jsLoader = jsBundleLoader,
       _timeouts = timeoutStore,
       _healthTracker = domainHealthTracker,
       _notifications = notificationService,
       _scheduler = backgroundScheduler,
       _evaluation = evaluationService;

  final AppDatabase _db;
  final JsBundleLoader _jsLoader;
  final TimeoutStore _timeouts;
  final DomainHealthTracker _healthTracker;
  final NotificationService _notifications;
  final BackgroundScheduler _scheduler;
  final PriceEvaluationService _evaluation;

  final AsyncSemaphore _semaphore = AsyncSemaphore(
    WebViewConfig.maxConcurrentChecks,
  );

  Future<CheckOutcome> checkProduct(
    int productId, {
    required UserPreferences prefs,
    int retryCount = 0,
  }) async {
    return _semaphore.run(() async {
      final product = await _db.getProductById(productId);
      if (product == null || !product.isActive || product.isDeleted) {
        return CheckOutcome.skipped;
      }

      final config = PriceTrackingConfig.tryParseJsonString(
        product.priceExtractionConfigJson,
      );
      if (config == null || !config.isValid) {
        await _db.recordCheckFailure(
          productId: productId,
          reason: _healthTracker.classifyFailure(
            CheckFailureKind.selectorMissing,
          ),
        );
        return CheckOutcome.failed;
      }

      final host = DomainHealthTracker.hostForUrl(product.url);
      final timeoutMs = await _timeouts.getTimeoutMs(productId);

      final result = await _runHeadlessExtraction(
        url: product.url,
        config: config,
        timeoutMs: timeoutMs,
        desktopMode: prefs.useDesktopMode,
      );

      if (result != null && result.isChallenge) {
        _healthTracker.recordFailure(host);
        await _db.recordCheckFailure(
          productId: productId,
          reason: _healthTracker.classifyFailure(CheckFailureKind.challenge),
        );
        return CheckOutcome.failed;
      }

      if (result != null && result.parsedPrice != null) {
        await _timeouts.resetToDefault(productId);
        _healthTracker.recordSuccess(host);
        return _applyEvaluation(product: product, result: result, prefs: prefs);
      }

      // Extraction timed out or returned null without a bot challenge ->
      // escalate timeout and attempt structural re-anchoring if cooldown passed.
      await _timeouts.escalateTimeout(productId);

      if (_evaluation.canAttemptReanchor(product)) {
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
            return _commitDecision(
              product: product,
              decision: decision,
              prefs: prefs,
            );
          }
        }
        await _db.stampReanchorAttempt(productId, succeeded: false);
      }

      _healthTracker.recordFailure(host);
      await _scheduler.scheduleDeferredRetry(productId, retryCount);
      await _db.recordCheckFailure(
        productId: productId,
        reason: _healthTracker.classifyFailure(
          result == null
              ? CheckFailureKind.timeout
              : CheckFailureKind.selectorMissing,
        ),
      );
      return CheckOutcome.failed;
    });
  }

  Future<CheckOutcome> _applyEvaluation({
    required Product product,
    required ScrapedPriceResult result,
    required UserPreferences prefs,
  }) async {
    final decision = _evaluation.evaluate(product: product, result: result);
    return _commitDecision(product: product, decision: decision, prefs: prefs);
  }

  Future<CheckOutcome> _commitDecision({
    required Product product,
    required PriceEvaluationDecision decision,
    required UserPreferences prefs,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    switch (decision) {
      case RejectReading(:final reason):
        await _db.recordCheckFailure(productId: product.id, reason: reason);
        return CheckOutcome.unchanged;

      case QuarantinePending(:final pendingPrice):
        await _db.storePendingPrice(
          productId: product.id,
          pendingPrice: pendingPrice,
          timestampMs: now,
        );
        await _scheduler.scheduleConfirmationCheck(product.id);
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

  Future<ScrapedPriceResult?> _runHeadlessExtraction({
    required String url,
    required PriceTrackingConfig config,
    required int timeoutMs,
    required bool desktopMode,
  }) async {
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

  Future<({PriceTrackingConfig config, ScrapedPriceResult result})?>
  _runReanchorPass({
    required String url,
    required PriceTrackingConfig savedConfig,
    required int timeoutMs,
    required bool desktopMode,
  }) async {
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
