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

  static const double minUiScale = 0.85;
  static const double maxUiScale = 1.15;
  static const double defaultUiScale = 1.0;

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
}
