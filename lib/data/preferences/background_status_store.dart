import 'package:shared_preferences/shared_preferences.dart';

import '../../core/diagnostics/diagnostic_logger.dart';

/// Persists diagnostic background sweep health and notification options
/// without altering [PreferenceKeys.all].
class BackgroundStatusStore {
  BackgroundStatusStore({SharedPreferencesAsync? prefs})
    : _prefs = prefs ?? SharedPreferencesAsync();

  static const String lastSweepAtKey = 'last_background_sweep_at';
  static const String lastSweepOutcomeKey = 'last_background_sweep_outcome';
  static const String headsUpPriceRisesKey = 'heads_up_price_rises';
  static const String groupByStoreKey = 'home_group_by_store';
  static const String scheduledSweepMinutesKey =
      'scheduled_sweep_interval_minutes';
  static const String developerModeEnabledKey = 'developer_mode_enabled';
  static const String uiScaleKey = 'app_ui_scale';
  static const String adBlockerEnabledKey = 'ad_blocker_enabled';
  static const String adFilterSourceKey = 'ad_filter_source';
  static const String adFilterUpdatedAtKey = 'ad_filter_updated_at';
  static const String adFilterDomainCountKey = 'ad_filter_domain_count';
  static const String appLanguageKey = 'app_language_code';
  static const String autoCheckUpdatesKey = 'auto_check_updates';
  static const String skippedUpdateVersionKey = 'skipped_update_version';
  static const String allowHighPriorityAlarmsInQuietHoursKey =
      'allow_high_priority_alarms_in_quiet_hours';

  static const double minUiScale = 0.85;
  static const double maxUiScale = 1.15;
  static const double defaultUiScale = 1.0;
  static const String defaultLanguageCode = 'en';

  final SharedPreferencesAsync _prefs;

  Future<void> recordSweep({
    required int timestampMs,
    required String outcome,
  }) async {
    await _prefs.setInt(lastSweepAtKey, timestampMs);
    await _prefs.setString(lastSweepOutcomeKey, outcome);
  }

  Future<({int? timestampMs, String? outcome})> loadLastSweep() async {
    final ts = await _prefs.getInt(lastSweepAtKey);
    final outcome = await _prefs.getString(lastSweepOutcomeKey);
    return (timestampMs: ts, outcome: outcome);
  }

  Future<bool> getHeadsUpForPriceRises() async {
    return (await _prefs.getBool(headsUpPriceRisesKey)) ?? true;
  }

  Future<void> setHeadsUpForPriceRises(bool enabled) async {
    await _prefs.setBool(headsUpPriceRisesKey, enabled);
  }

  Future<bool> getGroupByStore() async {
    return (await _prefs.getBool(groupByStoreKey)) ?? false;
  }

  Future<void> setGroupByStore(bool enabled) async {
    await _prefs.setBool(groupByStoreKey, enabled);
  }

  Future<int?> getScheduledSweepMinutes() async {
    return _prefs.getInt(scheduledSweepMinutesKey);
  }

  Future<void> setScheduledSweepMinutes(int? minutes) async {
    if (minutes == null) {
      await _prefs.remove(scheduledSweepMinutesKey);
    } else {
      await _prefs.setInt(scheduledSweepMinutesKey, minutes);
    }
  }

  Future<bool> getDeveloperModeEnabled() async {
    return (await _prefs.getBool(developerModeEnabledKey)) ?? false;
  }

  Future<void> setDeveloperModeEnabled(bool enabled) async {
    await _prefs.setBool(developerModeEnabledKey, enabled);
    if (!enabled) {
      await DiagnosticLogger(prefs: _prefs).clear();
    }
  }

  Future<double> getUiScale() async {
    final stored = await _prefs.getDouble(uiScaleKey);
    if (stored == null) return defaultUiScale;
    return stored.clamp(minUiScale, maxUiScale);
  }

  Future<void> setUiScale(double scale) async {
    final clamped = scale.clamp(minUiScale, maxUiScale);
    await _prefs.setDouble(uiScaleKey, clamped);
  }

  Future<bool> getAdBlockerEnabled() async {
    return (await _prefs.getBool(adBlockerEnabledKey)) ?? true;
  }

  Future<void> setAdBlockerEnabled(bool enabled) async {
    await _prefs.setBool(adBlockerEnabledKey, enabled);
  }

  Future<String> getAdFilterSource() async {
    return (await _prefs.getString(adFilterSourceKey)) ?? 'adguard_dns';
  }

  Future<void> setAdFilterSource(String sourceKey) async {
    await _prefs.setString(adFilterSourceKey, sourceKey);
  }

  Future<({int? updatedAtMs, int domainCount})> getAdFilterMeta() async {
    final updatedAtMs = await _prefs.getInt(adFilterUpdatedAtKey);
    final domainCount = (await _prefs.getInt(adFilterDomainCountKey)) ?? 0;
    return (updatedAtMs: updatedAtMs, domainCount: domainCount);
  }

  Future<void> setAdFilterMeta({
    required int? updatedAtMs,
    required int domainCount,
  }) async {
    if (updatedAtMs == null) {
      await _prefs.remove(adFilterUpdatedAtKey);
    } else {
      await _prefs.setInt(adFilterUpdatedAtKey, updatedAtMs);
    }
    await _prefs.setInt(adFilterDomainCountKey, domainCount);
  }

  Future<String> getAppLanguage() async {
    return (await _prefs.getString(appLanguageKey)) ?? defaultLanguageCode;
  }

  Future<void> setAppLanguage(String code) async {
    await _prefs.setString(appLanguageKey, code.trim().toLowerCase());
  }

  Future<bool> getAutoCheckUpdates() async {
    return (await _prefs.getBool(autoCheckUpdatesKey)) ?? true;
  }

  Future<void> setAutoCheckUpdates(bool enabled) async {
    await _prefs.setBool(autoCheckUpdatesKey, enabled);
  }

  Future<String?> getSkippedUpdateVersion() async {
    final stored = await _prefs.getString(skippedUpdateVersionKey);
    if (stored == null || stored.trim().isEmpty) return null;
    return stored.trim();
  }

  Future<void> setSkippedUpdateVersion(String? version) async {
    if (version == null || version.trim().isEmpty) {
      await _prefs.remove(skippedUpdateVersionKey);
    } else {
      await _prefs.setString(skippedUpdateVersionKey, version.trim());
    }
  }

  Future<bool> getAllowHighPriorityAlarmsInQuietHours() async {
    return (await _prefs.getBool(allowHighPriorityAlarmsInQuietHoursKey)) ??
        false;
  }

  Future<void> setAllowHighPriorityAlarmsInQuietHours(bool enabled) async {
    await _prefs.setBool(allowHighPriorityAlarmsInQuietHoursKey, enabled);
  }
}
