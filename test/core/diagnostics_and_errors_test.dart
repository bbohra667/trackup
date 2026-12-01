import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/core/diagnostics/diagnostic_logger.dart';
import 'package:trackup/core/tracking/domain_health_tracker.dart';
import 'package:trackup/data/preferences/user_preferences_repository.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('DiagnosticLogger ring-buffer', () {
    test('persists, caps at maxEntries, formats, and clears entries', () async {
      final logger = DiagnosticLogger();
      for (var i = 0; i < DiagnosticLogger.maxEntries + 15; i++) {
        await logger.log(
          category: 'parser',
          level: i.isEven ? 'info' : 'error',
          productId: 1,
          message: 'Event $i',
          detail: 'Detail $i',
        );
      }

      final entries = await logger.loadEntries();
      expect(entries.length, DiagnosticLogger.maxEntries);
      expect(
        entries.first.message,
        'Event ${DiagnosticLogger.maxEntries + 14}',
      );
      expect(logger.formatEntries(entries), contains('[ERROR/parser] (#1)'));

      await logger.clear();
      expect(await logger.loadEntries(), isEmpty);
    });
  });

  group('User-friendly failure classification', () {
    test('avoids exposing raw technical HTTP codes or stack jargon', () {
      final tracker = DomainHealthTracker();
      final http503 = tracker.classifyFailure(
        CheckFailureKind.httpError,
        httpStatus: 503,
      );
      expect(http503.toLowerCase(), isNot(contains('http 503')));
      expect(http503, contains('temporarily unavailable'));

      final http404 = tracker.classifyFailure(
        CheckFailureKind.httpError,
        httpStatus: 404,
      );
      expect(http404.toLowerCase(), isNot(contains('404')));
      expect(http404, contains('could not be found'));

      final timeout = tracker.classifyFailure(CheckFailureKind.timeout);
      expect(timeout.toLowerCase(), isNot(contains('timed out')));
      expect(timeout, contains('try again'));
    });
  });

  group('UserPreferences accelerated test interval', () {
    test(
      'switches cleanly between production minutes and debug test seconds',
      () async {
        final repo = UserPreferencesRepository();
        var prefs = await repo.load();
        expect(prefs.debugCheckIntervalSeconds, 0);
        expect(
          prefs.effectiveIntervalDurationFor(1),
          const Duration(minutes: 60),
        );

        await repo.setDebugCheckIntervalSeconds(10);
        prefs = await repo.load();
        expect(prefs.debugCheckIntervalSeconds, 10);
        expect(
          prefs.effectiveIntervalDurationFor(1),
          const Duration(seconds: 10),
        );

        await repo.setDebugCheckIntervalSeconds(0);
        prefs = await repo.load();
        expect(
          prefs.effectiveIntervalDurationFor(1),
          const Duration(minutes: 60),
        );
      },
    );
  });
}
