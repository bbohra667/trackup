import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/tracking/webview_config.dart';

void main() {
  group('WebViewConfig', () {
    test('blocks analytics hosts and streaming media extensions', () {
      expect(
        WebViewConfig.shouldBlockUrl(Uri.parse('https://www.clarity.ms/tag/x')),
        isTrue,
      );
      expect(
        WebViewConfig.shouldBlockUrl(
          Uri.parse('https://cdn.store.com/video/promo.m3u8?token=1'),
        ),
        isTrue,
      );
      expect(
        WebViewConfig.shouldBlockUrl(
          Uri.parse('https://store.example.com/product/headphones'),
        ),
        isFalse,
      );
    });

    test('builds distinct mobile/desktop User-Agents and ContentBlockers', () {
      expect(
        WebViewConfig.userAgentFor(desktopMode: true),
        contains('Windows NT 10.0'),
      );
      expect(
        WebViewConfig.userAgentFor(desktopMode: false),
        contains('Android 14'),
      );
      expect(WebViewConfig.buildContentBlockers().length, 2);
      expect(WebViewConfig.navHeaders['Upgrade-Insecure-Requests'], '1');
    });
  });
}
