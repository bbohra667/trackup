import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/tracking/domain_health_tracker.dart';

void main() {
  group('DomainHealthTracker', () {
    test('tracks per-host failure streaks and resets on success', () {
      final tracker = DomainHealthTracker();
      const host = 'store.example.com';

      expect(tracker.failureStreak(host), 0);
      expect(tracker.recordFailure(host), 1);
      expect(tracker.recordFailure(host), 2);
      expect(tracker.failureStreak(host), 2);

      tracker.recordSuccess(host);
      expect(tracker.failureStreak(host), 0);
    });

    test('classifies failures into clear diagnostics', () {
      final tracker = DomainHealthTracker();
      expect(
        tracker.classifyFailure(CheckFailureKind.timeout),
        contains('timed out'),
      );
      expect(
        tracker.classifyFailure(CheckFailureKind.httpError, httpStatus: 503),
        contains('503'),
      );
      expect(
        tracker.classifyFailure(CheckFailureKind.selectorMissing),
        contains('Recapture'),
      );
    });
  });
}
