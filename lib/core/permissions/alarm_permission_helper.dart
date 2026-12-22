import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../i18n/supported_languages.dart';

/// Platform helper for Android's special app access permissions used by
/// High-Priority full-screen alarm notifications:
/// - **Alarms & reminders** (`SCHEDULE_EXACT_ALARM`)
/// - **Full-screen notifications** (`USE_FULL_SCREEN_INTENT`, Android 14+)
/// - **Display over other apps** (`SYSTEM_ALERT_WINDOW`, for popping over open apps)
abstract final class AlarmPermissionHelper {
  static const MethodChannel _platformChannel = MethodChannel(
    'com.trackup.app/platform_settings',
  );

  static bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Returns `true` when exact alarms are allowed (always `true` outside
  /// Android 12+ or when running in tests without a native handler).
  static Future<bool> canScheduleExactAlarms() async {
    if (!_isAndroid) return true;
    try {
      return (await _platformChannel.invokeMethod<bool>(
            'canScheduleExactAlarms',
          )) ??
          false;
    } on MissingPluginException {
      return true;
    } on PlatformException {
      return false;
    }
  }

  /// Opens Android's **Alarms and reminders** settings screen for TrackUp.
  static Future<void> openExactAlarmSettings() async {
    if (!_isAndroid) return;
    try {
      await _platformChannel.invokeMethod<bool>('openExactAlarmSettings');
    } catch (_) {
      // Ignore gracefully when running without native host.
    }
  }

  /// Returns `true` when full-screen intent notifications are allowed
  /// (always `true` outside Android 14+ or in tests without a native host).
  static Future<bool> canUseFullScreenIntent() async {
    if (!_isAndroid) return true;
    try {
      return (await _platformChannel.invokeMethod<bool>(
            'canUseFullScreenIntent',
          )) ??
          false;
    } on MissingPluginException {
      return true;
    } on PlatformException {
      return false;
    }
  }

  /// Opens Android's **Full-screen notifications** settings screen for TrackUp.
  static Future<void> openFullScreenIntentSettings() async {
    if (!_isAndroid) return;
    try {
      await _platformChannel.invokeMethod<bool>('openFullScreenIntentSettings');
    } catch (_) {
      // Ignore gracefully when running without native host.
    }
  }

  /// Returns `true` when **Display over other apps** is granted (always `true`
  /// outside Android or in tests without a native host).
  static Future<bool> canDrawOverlays() async {
    if (!_isAndroid) return true;
    try {
      return (await _platformChannel.invokeMethod<bool>('canDrawOverlays')) ??
          false;
    } on MissingPluginException {
      return true;
    } on PlatformException {
      return false;
    }
  }

  /// Opens Android's **Display over other apps** settings screen for TrackUp.
  static Future<void> openOverlaySettings() async {
    if (!_isAndroid) return;
    try {
      await _platformChannel.invokeMethod<bool>('openOverlaySettings');
    } catch (_) {
      // Ignore gracefully when running without native host.
    }
  }

  /// Returns `true` when both full-screen lock-screen alarms and overlay
  /// pop-ups over other apps are permitted.
  static Future<bool> hasFullScreenAlarmAccess() async {
    final fullScreen = await canUseFullScreenIntent();
    if (!fullScreen) return false;
    return canDrawOverlays();
  }

  /// Opens whichever full-screen alarm permission screen is still missing.
  static Future<void> openMissingFullScreenAlarmSettings() async {
    if (!await canUseFullScreenIntent()) {
      await openFullScreenIntentSettings();
      return;
    }
    if (!await canDrawOverlays()) {
      await openOverlaySettings();
    }
  }

  /// Checks alarm permissions sequentially when enabling a High-Priority item
  /// toggle, opening the first missing Android system settings screen.
  static Future<bool> ensureAlarmPermissionOnEnable(
    BuildContext context,
  ) async {
    if (!await canScheduleExactAlarms()) {
      await openExactAlarmSettings();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(tr(context).alarm.permissionSnackBar)),
        );
      }
      return false;
    }
    if (!await canUseFullScreenIntent()) {
      await openFullScreenIntentSettings();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(tr(context).alarm.permissionSnackBar)),
        );
      }
      return false;
    }
    if (!await canDrawOverlays()) {
      await openOverlaySettings();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(tr(context).alarm.permissionSnackBar)),
        );
      }
      return false;
    }
    return true;
  }
}
