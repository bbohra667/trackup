import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Receives shared URLs via Android `ACTION_SEND` MethodChannel and extracts
/// normalized HTTP/HTTPS links for instant tracking.
class ShareIntentService {
  ShareIntentService({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(_channelName);

  static const String _channelName = 'com.trackup.app/share_intent';
  static final RegExp _urlRx = RegExp(
    r'https?://[^\s<>"]+',
    caseSensitive: false,
  );

  final MethodChannel _channel;

  static String? extractFirstUrl(String? rawText) {
    if (rawText == null || rawText.trim().isEmpty) return null;
    final match = _urlRx.firstMatch(rawText);
    if (match == null) return null;
    final candidate = match[0]!.replaceAll(RegExp(r'[),.;!?]+$'), '');
    final uri = Uri.tryParse(candidate);
    if (uri == null || uri.host.trim().isEmpty) return null;
    return uri.toString();
  }

  Future<String?> fetchInitialSharedUrl() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return null;
    }
    try {
      final raw = await _channel.invokeMethod<String>('getInitialSharedText');
      return extractFirstUrl(raw);
    } catch (_) {
      return null;
    }
  }

  void listen(void Function(String url) onUrlReceived) {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onSharedText') {
        final extracted = extractFirstUrl(call.arguments?.toString());
        if (extracted != null) {
          onUrlReceived(extracted);
        }
      }
    });
  }
}
