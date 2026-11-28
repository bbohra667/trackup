import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/data/preferences/timeout_store.dart';
import 'package:trackup/data/preferences/user_preferences.dart';
import 'package:trackup/data/preferences/user_preferences_repository.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('UserPreferences & Repository', () {
    test('contains all 42 unique preference keys and exact defaults', () {
      expect(PreferenceKeys.all.length, 42);
      expect(PreferenceKeys.all.toSet().length, 42);

      const defaults = UserPreferences();
      expect(defaults.checkIntervalMinutes, 60);
      expect(defaults.currencyCode, 'USD');
      expect(defaults.significantChangePercent, 5);
      expect(defaults.accentColor, 'red');
      expect(defaults.quietHoursStart, 22);
      expect(defaults.quietHoursEnd, 8);
      expect(defaults.sortOption, 'DATE_ADDED_NEWEST');
      expect(defaults.materialThemeMode, ThemeMode.system);
    });

    test('persists updates through SharedPreferencesAsync', () async {
      final repo = UserPreferencesRepository();
      final initial = await repo.load();
      expect(initial.hasCompletedOnboarding, isFalse);

      await repo.setThemeMode('DARK');
      await repo.setAccentColor('teal');
      await repo.setUseDynamicColors(true);
      await repo.setHasCompletedOnboarding(true);
      await repo.setCurrencyCode('EUR');

      final updated = await repo.load();
      expect(updated.themeMode, 'DARK');
      expect(updated.materialThemeMode, ThemeMode.dark);
      expect(updated.accentColor, 'teal');
      expect(updated.useDynamicColors, isTrue);
      expect(updated.hasCompletedOnboarding, isTrue);
      expect(updated.currencyCode, 'EUR');
    });
  });

  group('TimeoutStore', () {
    test(
      'clamps timeouts within [25000, 45000] ms and resets to base',
      () async {
        final store = TimeoutStore();
        expect(await store.getTimeoutMs(7), 25000);

        expect(await store.persistTimeoutMs(7, 10000), 25000);
        expect(await store.escalateTimeout(7), 35000);
        expect(await store.escalateTimeout(7), 45000);
        expect(await store.escalateTimeout(7), 45000);

        await store.resetToDefault(7);
        expect(await store.getTimeoutMs(7), 25000);
      },
    );
  });
}
