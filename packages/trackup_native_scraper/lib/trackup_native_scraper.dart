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
}
