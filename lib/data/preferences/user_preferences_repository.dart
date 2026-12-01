import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'user_preferences.dart';

/// Persistence wrapper over [SharedPreferencesAsync] covering all 42
/// application preference keys.
class UserPreferencesRepository {
  UserPreferencesRepository({SharedPreferencesAsync? prefs})
    : _prefs = prefs ?? SharedPreferencesAsync();

  static const String debugCheckIntervalSecondsKey =
      'debug_check_interval_seconds';

  final SharedPreferencesAsync _prefs;

  Future<UserPreferences> load() async {
    return UserPreferences(
      checkIntervalMinutes:
          await _prefs.getInt(PreferenceKeys.checkIntervalMinutes) ?? 60,
      currencyCode:
          await _prefs.getString(PreferenceKeys.currencyCode) ?? 'USD',
      notifyOnDecrease:
          await _prefs.getBool(PreferenceKeys.notifyOnDecrease) ?? true,
      notifyOnIncrease:
          await _prefs.getBool(PreferenceKeys.notifyOnIncrease) ?? false,
      notifyOnSignificantChange:
          await _prefs.getBool(PreferenceKeys.notifyOnSignificantChange) ??
          false,
      significantChangePercent:
          await _prefs.getInt(PreferenceKeys.significantChangePercent) ?? 5,
      useDesktopMode:
          await _prefs.getBool(PreferenceKeys.useDesktopMode) ?? false,
      themeMode: await _prefs.getString(PreferenceKeys.themeMode) ?? 'SYSTEM',
      useDynamicColors:
          await _prefs.getBool(PreferenceKeys.useDynamicColors) ?? false,
      accentColor: await _prefs.getString(PreferenceKeys.accentColor) ?? 'red',
      hasSeenWelcomeTooltip:
          await _prefs.getBool(PreferenceKeys.hasSeenWelcomeTooltip) ?? false,
      hasSeenAddProductTooltip:
          await _prefs.getBool(PreferenceKeys.hasSeenAddProductTooltip) ??
          false,
      hasSeenWebviewTooltip:
          await _prefs.getBool(PreferenceKeys.hasSeenWebviewTooltip) ?? false,
      hasSeenStatsTooltip:
          await _prefs.getBool(PreferenceKeys.hasSeenStatsTooltip) ?? false,
      hasCompletedOnboarding:
          await _prefs.getBool(PreferenceKeys.hasCompletedOnboarding) ?? false,
      hasRequestedNotificationPermission:
          await _prefs.getBool(
            PreferenceKeys.hasRequestedNotificationPermission,
          ) ??
          false,
      isPremium: await _prefs.getBool(PreferenceKeys.isPremium) ?? false,
      premiumExpirationDate: await _prefs.getInt(
        PreferenceKeys.premiumExpirationDate,
      ),
      hasSeenPaywall:
          await _prefs.getBool(PreferenceKeys.hasSeenPaywall) ?? false,
      productAddCount: await _prefs.getInt(PreferenceKeys.productAddCount) ?? 0,
      launchPaywallLastShown:
          await _prefs.getInt(PreferenceKeys.launchPaywallLastShown) ?? 0,
      firstProductPaywallState:
          await _prefs.getString(PreferenceKeys.firstProductPaywallState) ??
          '{}',
      blackFridayReminderYear:
          await _prefs.getInt(PreferenceKeys.blackFridayReminderYear) ?? 0,
      temporaryProductSlots:
          await _prefs.getInt(PreferenceKeys.temporaryProductSlots) ?? 0,
      temporaryProductSlotsExpiry:
          await _prefs.getInt(PreferenceKeys.temporaryProductSlotsExpiry) ?? 0,
      lastTemporarySlotsGrantTimestamp:
          await _prefs.getInt(
            PreferenceKeys.lastTemporarySlotsGrantTimestamp,
          ) ??
          0,
      lastPremiumTrialTimestamp:
          await _prefs.getInt(PreferenceKeys.lastPremiumTrialTimestamp) ?? 0,
      premiumTrialExpiry:
          await _prefs.getInt(PreferenceKeys.premiumTrialExpiry) ?? 0,
      perProductFasterIntervals:
          await _prefs.getString(PreferenceKeys.perProductFasterIntervals) ??
          '{}',
      lastInstantCheckDate:
          await _prefs.getInt(PreferenceKeys.lastInstantCheckDate) ?? 0,
      instantCheckUsedToday:
          await _prefs.getBool(PreferenceKeys.instantCheckUsedToday) ?? false,
      sortOption:
          await _prefs.getString(PreferenceKeys.sortOption) ??
          'DATE_ADDED_NEWEST',
      lastReviewPromptTimestamp:
          await _prefs.getInt(PreferenceKeys.lastReviewPromptTimestamp) ?? 0,
      reviewPromptsThisMonth:
          await _prefs.getInt(PreferenceKeys.reviewPromptsThisMonth) ?? 0,
      reviewMonthYear:
          await _prefs.getString(PreferenceKeys.reviewMonthYear) ?? '',
      productsSavedSinceLastReview:
          await _prefs.getInt(PreferenceKeys.productsSavedSinceLastReview) ?? 0,
      appOpenCount: await _prefs.getInt(PreferenceKeys.appOpenCount) ?? 0,
      firstOpenDate: await _prefs.getInt(PreferenceKeys.firstOpenDate) ?? 0,
      notifyOnTargetHit:
          await _prefs.getBool(PreferenceKeys.notifyOnTargetHit) ?? false,
      quietHoursEnabled:
          await _prefs.getBool(PreferenceKeys.quietHoursEnabled) ?? false,
      quietHoursStart:
          await _prefs.getInt(PreferenceKeys.quietHoursStart) ?? 22,
      quietHoursEnd: await _prefs.getInt(PreferenceKeys.quietHoursEnd) ?? 8,
      debugCheckIntervalSeconds:
          await _prefs.getInt(debugCheckIntervalSecondsKey) ?? 0,
    );
  }

  Future<void> setDebugCheckIntervalSeconds(int seconds) =>
      _prefs.setInt(debugCheckIntervalSecondsKey, seconds <= 0 ? 0 : seconds);

  Future<void> setThemeMode(String mode) =>
      _prefs.setString(PreferenceKeys.themeMode, mode);

  Future<void> setAccentColor(String accentKey) =>
      _prefs.setString(PreferenceKeys.accentColor, accentKey);

  Future<void> setUseDynamicColors(bool enabled) =>
      _prefs.setBool(PreferenceKeys.useDynamicColors, enabled);

  Future<void> setHasCompletedOnboarding(bool completed) =>
      _prefs.setBool(PreferenceKeys.hasCompletedOnboarding, completed);

  Future<void> setCurrencyCode(String code) =>
      _prefs.setString(PreferenceKeys.currencyCode, code);

  Future<void> setCheckIntervalMinutes(int minutes) =>
      _prefs.setInt(PreferenceKeys.checkIntervalMinutes, minutes);

  Future<void> setUseDesktopMode(bool enabled) =>
      _prefs.setBool(PreferenceKeys.useDesktopMode, enabled);

  Future<void> setSortOption(String option) =>
      _prefs.setString(PreferenceKeys.sortOption, option);

  Future<String> setPerProductCustomInterval({
    required int productId,
    int? minutes,
  }) async {
    final raw =
        await _prefs.getString(PreferenceKeys.perProductFasterIntervals) ??
        '{}';
    final map = <String, dynamic>{};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        decoded.forEach((k, v) => map[k.toString()] = v);
      }
    } catch (_) {}

    final key = productId.toString();
    if (minutes == null || minutes <= 0) {
      map.remove(key);
    } else {
      map[key] = minutes < 15 ? 15 : minutes;
    }

    final encoded = jsonEncode(map);
    await _prefs.setString(PreferenceKeys.perProductFasterIntervals, encoded);
    return encoded;
  }

  Future<void> clearPerProductCustomIntervals() =>
      _prefs.setString(PreferenceKeys.perProductFasterIntervals, '{}');

  Future<void> setQuietHours({
    required bool enabled,
    required int startHour,
    required int endHour,
  }) async {
    await _prefs.setBool(PreferenceKeys.quietHoursEnabled, enabled);
    await _prefs.setInt(PreferenceKeys.quietHoursStart, startHour);
    await _prefs.setInt(PreferenceKeys.quietHoursEnd, endHour);
  }
}
