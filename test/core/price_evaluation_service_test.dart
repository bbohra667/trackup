import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/tracking/price_evaluation_service.dart';
import 'package:trackup/core/tracking/scraped_price_result.dart';
import 'package:trackup/core/tracking/tracking_types.dart';
import 'package:trackup/data/database/app_database.dart';

Product _makeProduct({
  double currentPrice = 100.0,
  double? targetPrice,
  String currency = 'USD',
  double? pendingPrice,
  int? pendingPriceTimestamp,
  int? lastReanchorTimestamp,
  bool notifyOnDecrease = true,
  bool notifyOnTargetHit = true,
  bool notifyOnIncrease = false,
  bool notifyOnSignificantChange = false,
  int significantChangePercent = 5,
}) {
  return Product(
    id: 1,
    name: 'Test Item',
    url: 'https://store.example.com/item',
    currency: currency,
    currentPrice: currentPrice,
    targetPrice: targetPrice,
    lastChecked: 1000,
    isActive: true,
    notifyOnDecrease: notifyOnDecrease,
    notifyOnIncrease: notifyOnIncrease,
    notifyOnSignificantChange: notifyOnSignificantChange,
    significantChangePercent: significantChangePercent,
    createdAt: 1000,
    notes: '',
    notifyOnTargetHit: notifyOnTargetHit,
    sortOrder: 0,
    priceExtractionConfigJson: null,
    imageUrl: null,
    isDeleted: false,
    deletedAt: null,
    isOutOfStock: false,
    outOfStockSince: null,
    pendingPrice: pendingPrice,
    pendingPriceTimestamp: pendingPriceTimestamp,
    reanchorFailureCount: 0,
    lastReanchorTimestamp: lastReanchorTimestamp,
    failureReason: null,
    pauseReason: null,
    nextCheckAt: null,
    lastCheckStartedAt: null,
    preferredFetchMode: 'auto',
    trackingMode: TrackingMode.price.dbValue,
    visualDiffThreshold: 5,
    isHighPriority: false,
  );
}

void main() {
  const service = PriceEvaluationService();

  group('PriceEvaluationService boundaries', () {
    test('rejects non-positive readings', () {
      final decision = service.evaluate(
        product: _makeProduct(),
        result: const ScrapedPriceResult(
          price: '0.00',
          source: 'dom',
          score: 80,
        ),
      );
      expect(decision, isA<RejectReading>());
    });

    test('rejects weak DOM reading contradicting oracle within 2%', () {
      final decision = service.evaluate(
        product: _makeProduct(currentPrice: 100.0),
        result: const ScrapedPriceResult(
          price: '45.00',
          source: 'dom',
          score: 42,
          oraclePrice: '101.50', // within 2% of old 100.0
        ),
      );
      expect(decision, isA<RejectReading>());
    });

    test('distinguishes score 49 (quarantined) vs score 50 (committed)', () {
      final product = _makeProduct(currentPrice: 100.0);

      final quarantined = service.evaluate(
        product: product,
        result: const ScrapedPriceResult(
          price: '80.00',
          source: 'dom',
          score: 49,
        ),
      );
      expect(quarantined, isA<QuarantinePending>());

      final committed = service.evaluate(
        product: product,
        result: const ScrapedPriceResult(
          price: '80.00',
          source: 'dom',
          score: 50,
        ),
      );
      expect(committed, isA<CommitPrice>());
      expect((committed as CommitPrice).alertType, 'DROP');
    });

    test('distinguishes 64.9% drop vs 65.0% drop quarantine', () {
      final product = _makeProduct(currentPrice: 1000.0);

      final commit649 = service.evaluate(
        product: product,
        result: const ScrapedPriceResult(
          price: '351.00',
          source: 'dom',
          score: 85,
        ),
      );
      expect(commit649, isA<CommitPrice>());

      final quarantine650 = service.evaluate(
        product: product,
        result: const ScrapedPriceResult(
          price: '350.00',
          source: 'dom',
          score: 85,
        ),
      );
      expect(quarantine650, isA<QuarantinePending>());
    });

    test('commits quarantined price after confirmation within 72h window', () {
      const now = 500_000_000;
      final product = _makeProduct(
        currentPrice: 1000.0,
        pendingPrice: 300.0,
        pendingPriceTimestamp: now - 600_000, // 10 minutes earlier
      );

      final confirmed = service.evaluate(
        product: product,
        result: const ScrapedPriceResult(
          price: '302.00',
          source: 'dom',
          score: 80,
        ),
        nowMs: now,
      );
      expect(confirmed, isA<CommitPrice>());

      final expired = service.evaluate(
        product: _makeProduct(
          currentPrice: 1000.0,
          pendingPrice: 300.0,
          pendingPriceTimestamp:
              now - PriceEvaluationService.pendingWindowMs - 1,
        ),
        result: const ScrapedPriceResult(
          price: '302.00',
          source: 'dom',
          score: 80,
        ),
        nowMs: now,
      );
      expect(expired, isA<QuarantinePending>());
    });

    test('quarantines fresh reanchor until second confirmation pass', () {
      final decision = service.evaluate(
        product: _makeProduct(currentPrice: 100.0),
        result: const ScrapedPriceResult(
          price: '92.00',
          source: 'dom',
          score: 75,
        ),
        isFreshReanchor: true,
      );
      expect(decision, isA<QuarantinePending>());
    });

    test('switches currency silently without triggering misleading drop', () {
      final decision = service.evaluate(
        product: _makeProduct(currentPrice: 100.0, currency: 'USD'),
        result: const ScrapedPriceResult(
          price: '27800.00',
          source: 'dom',
          currency: 'PKR',
          score: 80,
        ),
      );
      expect(decision, isA<SwitchCurrencySilently>());
      final sw = decision as SwitchCurrencySilently;
      expect(sw.newCurrency, 'PKR');
      expect(sw.newPrice, 27800.0);
    });

    test('triggers TARGET alert when crossing target threshold', () {
      final decision = service.evaluate(
        product: _makeProduct(currentPrice: 120.0, targetPrice: 100.0),
        result: const ScrapedPriceResult(
          price: '99.00',
          source: 'dom',
          score: 90,
        ),
      );
      expect(decision, isA<CommitPrice>());
      expect((decision as CommitPrice).alertType, 'TARGET');
    });

    test('enforces 12h re-anchor cooldown', () {
      const now = 1_000_000_000;
      expect(
        service.canAttemptReanchor(
          _makeProduct(
            lastReanchorTimestamp:
                now - PriceEvaluationService.reanchorCooldownMs + 1,
          ),
          nowMs: now,
        ),
        isFalse,
      );
      expect(
        service.canAttemptReanchor(
          _makeProduct(
            lastReanchorTimestamp:
                now - PriceEvaluationService.reanchorCooldownMs,
          ),
          nowMs: now,
        ),
        isTrue,
      );
    });

    test('evaluates wrap-around Quiet Hours accurately', () {
      expect(
        PriceEvaluationService.isWithinQuietHours(
          DateTime(2026, 1, 1, 23, 30),
          enabled: true,
          startHour: 22,
          endHour: 8,
        ),
        isTrue,
      );
      expect(
        PriceEvaluationService.isWithinQuietHours(
          DateTime(2026, 1, 1, 7, 15),
          enabled: true,
          startHour: 22,
          endHour: 8,
        ),
        isTrue,
      );
      expect(
        PriceEvaluationService.isWithinQuietHours(
          DateTime(2026, 1, 1, 14, 0),
          enabled: true,
          startHour: 22,
          endHour: 8,
        ),
        isFalse,
      );
    });
  });
}
