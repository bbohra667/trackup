import 'package:shared_preferences/shared_preferences.dart';

/// Manages per-product adaptive WebView timeout overrides bounded to
/// `[25000, 45000]` ms (`price_check_timeouts` semantics).
class TimeoutStore {
  TimeoutStore({SharedPreferencesAsync? prefs})
    : _prefs = prefs ?? SharedPreferencesAsync();

  static const int baseTimeoutMs = 25000;
  static const int maxTimeoutMs = 45000;
  static const int defaultStepMs = 10000;

  final SharedPreferencesAsync _prefs;

  static String keyForProduct(int productId) => 'timeout_$productId';

  static int clampTimeout(int valueMs) =>
      valueMs.clamp(baseTimeoutMs, maxTimeoutMs);

  Future<int> getTimeoutMs(int productId) async {
    final stored = await _prefs.getInt(keyForProduct(productId));
    if (stored == null) return baseTimeoutMs;
    return clampTimeout(stored);
  }

  Future<int> persistTimeoutMs(int productId, int timeoutMs) async {
    final bounded = clampTimeout(timeoutMs);
    await _prefs.setInt(keyForProduct(productId), bounded);
    return bounded;
  }

  Future<int> escalateTimeout(
    int productId, {
    int stepMs = defaultStepMs,
  }) async {
    final current = await getTimeoutMs(productId);
    return persistTimeoutMs(productId, current + stepMs);
  }

  Future<void> resetToDefault(int productId) =>
      _prefs.remove(keyForProduct(productId));
}
