import 'dart:math' as math;

import '../../data/database/app_database.dart';
import 'scraped_price_result.dart';

sealed class PriceEvaluationDecision {
  const PriceEvaluationDecision();
}

class RejectReading extends PriceEvaluationDecision {
  const RejectReading(this.reason);
  final String reason;
}

class QuarantinePending extends PriceEvaluationDecision {
  const QuarantinePending({required this.pendingPrice, required this.reason});
  final double pendingPrice;
  final String reason;
}

class SwitchCurrencySilently extends PriceEvaluationDecision {
  const SwitchCurrencySilently({
    required this.newPrice,
    required this.newCurrency,
  });
  final double newPrice;
  final String newCurrency;
}

class CommitPrice extends PriceEvaluationDecision {
  const CommitPrice({
    required this.newPrice,
    required this.oldPrice,
    required this.isOutOfStock,
    this.alertType,
  });
  final double newPrice;
  final double oldPrice;
  final bool isOutOfStock;
  final String? alertType;
}

/// Pure domain evaluator enforcing TrackUp's structured-data cross-check,
/// anomaly quarantine gate, re-anchoring cooldown, and quiet hours.
class PriceEvaluationService {
  const PriceEvaluationService();

  static const double oracleTolerance = 0.02;
  static const double quarantineDropRatio = 0.65;
  static const int lowConfidenceScore = 50;
  static const int pendingWindowMs = 259200000; // 72 hours
  static const int reanchorCooldownMs = 43200000; // 12 hours
  static const Duration confirmationDelay = Duration(minutes: 10);
  static const Duration deferredRetryDelay = Duration(minutes: 5);
  static const int maxDeferredRetries = 2;

  PriceEvaluationDecision evaluate({
    required Product product,
    required ScrapedPriceResult result,
    bool isFreshReanchor = false,
    int? nowMs,
  }) {
    final newPrice = result.parsedPrice;
    if (newPrice == null || newPrice <= 0.0) {
      return const RejectReading('Extracted price is missing or non-positive');
    }

    final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
    final oldPrice = product.currentPrice;
    final hasValidOld = oldPrice > 0.0;
    final oraclePrice = result.parsedOraclePrice;

    // 1. Structured-data misread-locator cross-check.
    if (hasValidOld &&
        oraclePrice != null &&
        result.source == 'dom' &&
        result.score < lowConfidenceScore) {
      final oracleVsOld = (oraclePrice - oldPrice).abs() / oldPrice;
      final newVsOracle = (newPrice - oraclePrice).abs() / oraclePrice;
      if (oracleVsOld <= oracleTolerance && newVsOracle > oracleTolerance) {
        return const RejectReading(
          'Structured data confirms current price within 2%; weak DOM reading rejected',
        );
      }
    }

    // 2. Anomaly quarantine gates.
    final dropRatio = hasValidOld && newPrice < oldPrice
        ? (oldPrice - newPrice) / oldPrice
        : 0.0;
    final deltaRatio = hasValidOld
        ? (newPrice - oldPrice).abs() / oldPrice
        : 0.0;

    final bigDrop = hasValidOld && dropRatio >= quarantineDropRatio;
    final lowScore =
        hasValidOld &&
        result.score >= 0 &&
        result.score < lowConfidenceScore &&
        deltaRatio > 0.001;
    final unverifiedReanchor =
        isFreshReanchor && hasValidOld && deltaRatio > 0.001;

    if (bigDrop || lowScore || unverifiedReanchor) {
      final oracleAgreesWithNew =
          oraclePrice != null &&
          ((newPrice - oraclePrice).abs() / oraclePrice) <= oracleTolerance;

      final pendingValid =
          product.pendingPriceTimestamp != null &&
          (now - product.pendingPriceTimestamp!) <= pendingWindowMs;
      final tolerance = math.max(
        0.01,
        (product.pendingPrice ?? 0.0) * oracleTolerance,
      );
      final pendingConfirmsNew =
          product.pendingPrice != null &&
          pendingValid &&
          (newPrice - product.pendingPrice!).abs() <= tolerance;

      if (!oracleAgreesWithNew && !pendingConfirmsNew) {
        final reason = bigDrop
            ? 'Drop >= 65% quarantined for 10m confirmation'
            : unverifiedReanchor
            ? 'Freshly re-anchored reading awaiting confirmation'
            : 'Low confidence score (${result.score}) quarantined';
        return QuarantinePending(pendingPrice: newPrice, reason: reason);
      }
    }

    // 3. Currency switch guard.
    final detectedIso = result.currency.trim().toUpperCase();
    if (detectedIso.length == 3 &&
        detectedIso != product.currency.toUpperCase()) {
      return SwitchCurrencySilently(
        newPrice: newPrice,
        newCurrency: detectedIso,
      );
    }

    // 4. Commit & determine notification alert type.
    String? alertType;
    if (hasValidOld &&
        !result.isOutOfStock &&
        (newPrice - oldPrice).abs() > 0.009) {
      final target = product.targetPrice;
      if (product.notifyOnTargetHit &&
          target != null &&
          newPrice <= target &&
          oldPrice > target) {
        alertType = 'TARGET';
      } else if (newPrice < oldPrice) {
        final pctDrop = ((oldPrice - newPrice) / oldPrice) * 100.0;
        if (product.notifyOnDecrease ||
            (product.notifyOnSignificantChange &&
                pctDrop >= product.significantChangePercent)) {
          alertType = 'DROP';
        }
      } else if (newPrice > oldPrice) {
        final pctRise = ((newPrice - oldPrice) / oldPrice) * 100.0;
        if (product.notifyOnIncrease ||
            (product.notifyOnSignificantChange &&
                pctRise >= product.significantChangePercent)) {
          alertType = 'RISE';
        }
      }
    }

    return CommitPrice(
      newPrice: newPrice,
      oldPrice: oldPrice,
      isOutOfStock: result.isOutOfStock,
      alertType: alertType,
    );
  }

  bool canAttemptReanchor(Product product, {int? nowMs}) {
    final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
    final last = product.lastReanchorTimestamp ?? 0;
    return (now - last) >= reanchorCooldownMs;
  }

  static bool isWithinQuietHours(
    DateTime timestamp, {
    required bool enabled,
    required int startHour,
    required int endHour,
  }) {
    if (!enabled) return false;
    final hour = timestamp.hour;
    if (startHour == endHour) return true;
    if (startHour > endHour) {
      return hour >= startHour || hour < endHour;
    }
    return hour >= startHour && hour < endHour;
  }
}
