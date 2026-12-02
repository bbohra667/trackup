import 'package:flutter_inappwebview/flutter_inappwebview.dart';

/// User-Agent strings, navigation headers, and tracker/media blocklists shared
/// by both interactive and headless WebView scrapers.
abstract final class WebViewConfig {
  static const int baseTimeoutMs = 25000;
  static const int maxTimeoutMs = 45000;
  static const int maxConcurrentChecks = 3;

  static const String desktopUserAgent =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36';

  static const String mobileUserAgent =
      'Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/136.0.0.0 Mobile Safari/537.36';

  static const Map<String, String> navHeaders = {
    'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,*/*;q=0.8',
    'Accept-Language': 'en-US,en;q=0.9',
    'Accept-Encoding': 'gzip, deflate, br',
    'Cache-Control': 'no-cache',
    'Pragma': 'no-cache',
    'Sec-Fetch-Dest': 'document',
    'Sec-Fetch-Mode': 'navigate',
    'Sec-Fetch-Site': 'none',
    'Sec-Fetch-User': '?1',
    'Upgrade-Insecure-Requests': '1',
  };

  static const Set<String> blockedAnalyticsHosts = {
    'clarity.ms',
    'scorecardresearch.com',
    'doubleclick.net',
    'google-analytics.com',
    'googletagmanager.com',
    'googlesyndication.com',
    'googleadservices.com',
    'adservice.google.com',
    'pagead2.googlesyndication.com',
    'tpc.googlesyndication.com',
    'partner.googleadservices.com',
    'connect.facebook.net',
    'analytics.tiktok.com',
    'hotjar.com',
    'taboola.com',
    'outbrain.com',
    'criteo.com',
    'criteo.net',
    'adroll.com',
    'amazon-adsystem.com',
    'pubmatic.com',
    'rubiconproject.com',
    'openx.net',
    'adnxs.com',
    'media.net',
    'mgid.com',
    'revcontent.com',
    'sharethrough.com',
    'smartadserver.com',
    'casalemedia.com',
    'teads.tv',
    'popads.net',
    'popcash.net',
    'propellerads.com',
    'adsterra.com',
    'exoclick.com',
    'quantserve.com',
    'fullstory.com',
    'mixpanel.com',
    'segment.io',
    'appsflyer.com',
    'adjust.com',
    'branch.io',
    'ads-twitter.com',
    'ads.linkedin.com',
    'bat.bing.com',
    'ads.yahoo.com',
    'bidswitch.net',
    'triplelift.com',
    'gumgum.com',
    'sovrn.com',
    'lijit.com',
    '33across.com',
    'yieldmo.com',
    'zemanta.com',
    'adsrvr.org',
    'bluekai.com',
    'krxd.net',
    'demdex.net',
    'omtrdc.net',
    'chartbeat.com',
    'moatads.com',
    'doubleverify.com',
    'iasds01.com',
    'adform.net',
    'serving-sys.com',
    'flashtalking.com',
    'turn.com',
    'rlcdn.com',
    'tapad.com',
    'agkn.com',
    'spotxchange.com',
    'aniview.com',
    'connatix.com',
    'primis.tech',
    'vidoomy.com',
  };

  static const Set<String> blockedMediaExtensions = {
    '.m3u8',
    '.mpd',
    '.mp4',
    '.webm',
    '.mov',
    '.avi',
    '.mkv',
  };

  static String userAgentFor({required bool desktopMode}) =>
      desktopMode ? desktopUserAgent : mobileUserAgent;

  static bool shouldBlockUrl(Uri uri) {
    final host = uri.host.toLowerCase();
    for (final blockedHost in blockedAnalyticsHosts) {
      if (host == blockedHost || host.endsWith('.$blockedHost')) {
        return true;
      }
    }
    final path = uri.path.toLowerCase();
    for (final ext in blockedMediaExtensions) {
      if (path.endsWith(ext)) {
        return true;
      }
    }
    return false;
  }

  static List<ContentBlocker> buildContentBlockers({
    bool blockMedia = true,
    bool enableAdBlock = true,
  }) {
    final blockers = <ContentBlocker>[];

    if (enableAdBlock) {
      final escapedHosts = blockedAnalyticsHosts
          .map((h) => h.replaceAll('.', r'\.'))
          .join('|');
      blockers.add(
        ContentBlocker(
          trigger: ContentBlockerTrigger(
            urlFilter: 'https?://([^/]*\\.)?($escapedHosts)(/|\$)',
          ),
          action: ContentBlockerAction(type: ContentBlockerActionType.BLOCK),
        ),
      );
    }

    if (blockMedia) {
      final exts = blockedMediaExtensions.map((e) => e.substring(1)).join('|');
      blockers.add(
        ContentBlocker(
          trigger: ContentBlockerTrigger(urlFilter: '.*\\.($exts)(\\?.*)?\$'),
          action: ContentBlockerAction(type: ContentBlockerActionType.BLOCK),
        ),
      );
    }
    return blockers;
  }
}
