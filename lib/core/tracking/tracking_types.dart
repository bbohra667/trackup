import '../../data/database/app_database.dart';

/// Supported tracking modes persisted in `Products.trackingMode`.
enum TrackingMode {
  price('price'),
  screenshot('screenshot');

  const TrackingMode(this.dbValue);

  /// Canonical database / backup string value.
  final String dbValue;

  /// Parses a stored [value], defaulting to [TrackingMode.price] for legacy or
  /// unknown entries.
  static TrackingMode fromDbValue(String? value) =>
      value == screenshot.dbValue ? screenshot : price;
}

/// Canonical status values persisted in `WatchLogEntries.status`.
abstract final class WatchLogStatus {
  static const String dropped = 'dropped';
  static const String rose = 'rose';
  static const String targetHit = 'target_hit';
  static const String unchanged = 'unchanged';
  static const String visualChanged = 'visual_changed';
  static const String visualUnchanged = 'visual_unchanged';
  static const String failed = 'failed';
  static const String offlineSkipped = 'offline_skipped';
  static const String quarantined = 'quarantined';
  static const String outOfStock = 'out_of_stock';
}

/// Canonical change type values persisted in `NotificationHistoryEntries.changeType`.
abstract final class AlertChangeType {
  static const String drop = 'DROP';
  static const String rise = 'RISE';
  static const String target = 'TARGET';
  static const String visualChange = 'VISUAL_CHANGE';
}

/// Canonical fetch method values persisted in `WatchLogEntries.fetchMethod`.
abstract final class FetchMethod {
  static const String http = 'http';
  static const String webviewNative = 'webview_native';
  static const String webviewHeadless = 'webview_headless';
  static const String webviewScreenshot = 'webview_screenshot';
}

/// Active tab selection inside the Visual Comparison card on Product Details.
enum VisualDiffView { original, latest, previous, diff }

/// Typed helpers for inspecting a [Product]'s tracking mode without raw strings.
extension ProductTrackingModeX on Product {
  TrackingMode get parsedTrackingMode => TrackingMode.fromDbValue(trackingMode);

  bool get isScreenshotTracking =>
      parsedTrackingMode == TrackingMode.screenshot;
}
