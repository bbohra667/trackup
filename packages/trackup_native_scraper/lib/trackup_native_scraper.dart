import 'package:flutter/services.dart';

/// Platform channel bridge to TrackUp's Android offscreen `WebView` scraper.
///
/// Works inside both the main foreground `FlutterEngine` and headless
/// `WorkManager` background isolates where no Android `Activity` is attached.
abstract final class TrackUpNativeScraper {
  static const MethodChannel _channel = MethodChannel(
    'com.trackup.app/native_scraper',
  );

  /// Loads [url] in a measured offscreen Android `WebView`, injects [script]
  /// on page finish, and resolves with the JSON payload emitted to
  /// `PriceBridge.onPriceResult(payloadJson)` (or `null` on timeout/error).
  static Future<String?> extractPrice({
    required String url,
    required String script,
    required int timeoutMs,
    required String userAgent,
    Map<String, String> headers = const {},
    List<String> blockedHosts = const [],
    List<String> blockedExtensions = const [],
  }) {
    return _channel.invokeMethod<String>('extractPrice', <String, dynamic>{
      'url': url,
      'script': script,
      'timeoutMs': timeoutMs,
      'userAgent': userAgent,
      'headers': headers,
      'blockedHosts': blockedHosts,
      'blockedExtensions': blockedExtensions,
    });
  }

  /// Loads [url] in a measured offscreen Android `WebView`, waits [settleMs]
  /// after page finish, evaluates [script], and returns its string result.
  static Future<String?> evaluateScript({
    required String url,
    required String script,
    required int settleMs,
    required int timeoutMs,
    required String userAgent,
    Map<String, String> headers = const {},
    List<String> blockedHosts = const [],
    List<String> blockedExtensions = const [],
  }) {
    return _channel.invokeMethod<String>('evaluateScript', <String, dynamic>{
      'url': url,
      'script': script,
      'settleMs': settleMs,
      'timeoutMs': timeoutMs,
      'userAgent': userAgent,
      'headers': headers,
      'blockedHosts': blockedHosts,
      'blockedExtensions': blockedExtensions,
    });
  }

  /// Loads [url] in an offscreen Android `WebView` with images enabled, scrolls
  /// to ([scrollX], [scrollY]), renders the viewport to a PNG bitmap, and
  /// optionally crops using normalized coordinates (`0.0–1.0`).
  static Future<Uint8List?> captureScreenshot({
    required String url,
    required int timeoutMs,
    required String userAgent,
    int settleMs = 2200,
    int viewportWidth = 1080,
    int viewportHeight = 1920,
    int scrollX = 0,
    int scrollY = 0,
    double? cropLeft,
    double? cropTop,
    double? cropWidth,
    double? cropHeight,
    String? preCaptureScript,
    Map<String, String> headers = const {},
    List<String> blockedHosts = const [],
    List<String> blockedExtensions = const [],
  }) {
    return _channel.invokeMethod<Uint8List>(
      'captureScreenshot',
      <String, dynamic>{
        'url': url,
        'timeoutMs': timeoutMs,
        'settleMs': settleMs,
        'userAgent': userAgent,
        'viewportWidth': viewportWidth,
        'viewportHeight': viewportHeight,
        'scrollX': scrollX,
        'scrollY': scrollY,
        'cropLeft': cropLeft,
        'cropTop': cropTop,
        'cropWidth': cropWidth,
        'cropHeight': cropHeight,
        'preCaptureScript': preCaptureScript,
        'headers': headers,
        'blockedHosts': blockedHosts,
        'blockedExtensions': blockedExtensions,
      },
    );
  }

  /// Launches TrackUp's native full-screen alarm screen (`AlarmAlertActivity`)
  /// backed by a `CATEGORY_ALARM` full-screen intent notification on Android.
  static Future<bool> triggerFullScreenAlarm({
    required int notificationId,
    required int productId,
    required String title,
    required String body,
  }) async {
    final launched = await _channel.invokeMethod<bool>(
      'triggerFullScreenAlarm',
      <String, dynamic>{
        'notificationId': notificationId,
        'productId': productId,
        'title': title,
        'body': body,
      },
    );
    return launched ?? false;
  }
}
