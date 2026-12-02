import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/core/tracking/ad_blocker_service.dart';
import 'package:trackup/core/tracking/webview_config.dart';
import 'package:trackup/data/preferences/background_status_store.dart';

class _FakeFilterAdapter implements HttpClientAdapter {
  _FakeFilterAdapter(this.payload);

  final String payload;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      payload,
      200,
      headers: {
        Headers.contentTypeHeader: ['text/plain; charset=utf-8'],
      },
    );
  }
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('AdBlockerService filter parsing & matching', () {
    test('parses AdGuard, hosts, and OISD domain rules while skipping comments and exceptions', () {
      const sample = '''
! Title: Sample AdGuard List
# Host comment
[Adblock Plus 2.0]
@@||allowed.example.com^
||ads.example.com^
||tracker.example.org^\$third-party
0.0.0.0 metrics.badhost.net
127.0.0.1 popup.badhost.io # inline comment
*.banner.oisd.test
plain.adservice.test
||pathonly.example.com/ads.js^
192.168.1.1
''';
      final parsed = AdBlockerService.parseFilterList(sample);
      expect(parsed, contains('ads.example.com'));
      expect(parsed, contains('tracker.example.org'));
      expect(parsed, contains('metrics.badhost.net'));
      expect(parsed, contains('popup.badhost.io'));
      expect(parsed, contains('banner.oisd.test'));
      expect(parsed, contains('plain.adservice.test'));
      expect(parsed, isNot(contains('allowed.example.com')));
      expect(parsed, isNot(contains('pathonly.example.com/ads.js')));
      expect(parsed, isNot(contains('192.168.1.1')));
    });

    test('blocks third-party ads, respects enabled flag, and preserves first-party store hosts', () {
      final service = AdBlockerService();

      expect(
        service.shouldBlockUri(
          Uri.parse('https://pagead2.googlesyndication.com/pagead/js/r2026'),
          pageHost: 'www.amazon.in',
        ),
        isTrue,
      );
      expect(
        service.shouldBlockUri(
          Uri.parse('https://cdn.taboola.com/libtrc/feed.js'),
          pageHost: 'www.flipkart.com',
        ),
        isTrue,
      );
      expect(
        service.shouldBlockUri(
          Uri.parse('https://www.amazon.in/dp/B0EXAMPLE'),
          pageHost: 'www.amazon.in',
        ),
        isFalse,
      );
      expect(
        service.shouldBlockUri(
          Uri.parse('https://images-na.ssl-images-amazon.com/img.jpg'),
          pageHost: 'www.amazon.com',
        ),
        isFalse,
      );
      expect(
        service.shouldBlockUri(
          Uri.parse('https://www.amazon.in/cdn-script.js'),
          pageHost: 'm.amazon.in',
        ),
        isFalse,
      );
      expect(
        service.shouldBlockUri(
          Uri.parse('https://cdn.taboola.com/libtrc/feed.js'),
          pageHost: 'www.flipkart.com',
          enabled: false,
        ),
        isFalse,
      );
      expect(
        WebViewConfig.buildContentBlockers(enableAdBlock: false).length,
        1,
      );
    });

    test('honors AdGuard badfilter exclusions, skips unsupported modifiers, and handles regional ccTLDs', () {
      const rules = '''
||ads.example.com^
||broken-rule.example^
||broken-rule.example^\$badfilter
||important-ad.example^\$important,third-party
||conditional-only.example^\$dnstype=AAAA
||denyallow-rule.example^\$denyallow=sub.example
''';
      final parsed = AdBlockerService.parseFilterList(rules);
      expect(parsed, contains('ads.example.com'));
      expect(parsed, contains('important-ad.example'));
      expect(parsed, isNot(contains('broken-rule.example')));
      expect(parsed, isNot(contains('conditional-only.example')));
      expect(parsed, isNot(contains('denyallow-rule.example')));

      expect(AdBlockerService.isSameSite('ads.co.kr', 'shop.co.kr'), isFalse);
      expect(
        AdBlockerService.isSameSite('tracker.com.hk', 'store.com.hk'),
        isFalse,
      );
      expect(
        AdBlockerService.isSameSite('img.store.co.kr', 'www.store.co.kr'),
        isTrue,
      );
    });

    test('concurrent ensureLoaded calls await the disk read and totalRuleCount deduplicates overlap', () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'trackup_adblock_concurrent_',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final statusStore = BackgroundStatusStore();
      final dio = Dio()
        ..httpClientAdapter = _FakeFilterAdapter('''
||doubleclick.net^
||unique-filter-domain.example^
''');

      final writer = AdBlockerService(
        statusStore: statusStore,
        dio: dio,
        cacheDirProvider: () async => tempDir,
      );
      await writer.updateFilterList(AdFilterListSource.adguardDns);
      // doubleclick.net overlaps built-in hosts, unique-filter-domain.example does not.
      expect(
        writer.totalRuleCount,
        WebViewConfig.blockedAnalyticsHosts.length + 1,
      );

      final concurrentReader = AdBlockerService(
        statusStore: statusStore,
        cacheDirProvider: () async => tempDir,
      );
      await Future.wait([
        concurrentReader.ensureLoaded(),
        concurrentReader.ensureLoaded(),
      ]);
      expect(concurrentReader.downloadedCount, 2);
      expect(
        concurrentReader.shouldBlockUri(
          Uri.parse('https://unique-filter-domain.example/ad.js'),
          pageHost: 'shop.co.kr',
        ),
        isTrue,
      );
    });

    test(
      'honors AdGuard badfilter exclusions, skips unsupported modifiers, and handles regional ccTLDs',
      () {
        const rules = '''
||ads.example.com^
||broken-rule.example^
||broken-rule.example^\$badfilter
||important-ad.example^\$important,third-party
||conditional-only.example^\$dnstype=AAAA
||denyallow-rule.example^\$denyallow=sub.example
''';
        final parsed = AdBlockerService.parseFilterList(rules);
        expect(parsed, contains('ads.example.com'));
        expect(parsed, contains('important-ad.example'));
        expect(parsed, isNot(contains('broken-rule.example')));
        expect(parsed, isNot(contains('conditional-only.example')));
        expect(parsed, isNot(contains('denyallow-rule.example')));

        expect(
          AdBlockerService.isSameSite('ads.co.kr', 'shop.co.kr'),
          isFalse,
        );
        expect(
          AdBlockerService.isSameSite('tracker.com.hk', 'store.com.hk'),
          isFalse,
        );
        expect(
          AdBlockerService.isSameSite('img.store.co.kr', 'www.store.co.kr'),
          isTrue,
        );
      },
    );

    test(
      'concurrent ensureLoaded calls await the disk read and totalRuleCount deduplicates overlap',
      () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'trackup_adblock_concurrent_',
        );
        addTearDown(() async {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        });

        final statusStore = BackgroundStatusStore();
        final dio = Dio()
          ..httpClientAdapter = _FakeFilterAdapter('''
||doubleclick.net^
||unique-filter-domain.example^
''');

        final writer = AdBlockerService(
          statusStore: statusStore,
          dio: dio,
          cacheDirProvider: () async => tempDir,
        );
        await writer.updateFilterList(AdFilterListSource.adguardDns);
        // doubleclick.net overlaps built-in hosts, unique-filter-domain.example does not.
        expect(
          writer.totalRuleCount,
          WebViewConfig.blockedAnalyticsHosts.length + 1,
        );

        final concurrentReader = AdBlockerService(
          statusStore: statusStore,
          cacheDirProvider: () async => tempDir,
        );
        await Future.wait([
          concurrentReader.ensureLoaded(),
          concurrentReader.ensureLoaded(),
        ]);
        expect(concurrentReader.downloadedCount, 2);
        expect(
          concurrentReader.shouldBlockUri(
            Uri.parse('https://unique-filter-domain.example/ad.js'),
            pageHost: 'shop.co.kr',
          ),
          isTrue,
        );
      },
    );

    test('downloads, caches, reloads, and clears AdGuard/OISD filter lists cleanly', () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'trackup_adblock_test_',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final statusStore = BackgroundStatusStore();
      final dio = Dio()
        ..httpClientAdapter = _FakeFilterAdapter('''
! AdGuard DNS Filter sample
||custom-ad-network.example^
0.0.0.0 sneaky-popup.test
''');

      final service = AdBlockerService(
        statusStore: statusStore,
        dio: dio,
        cacheDirProvider: () async => tempDir,
      );

      final count = await service.updateFilterList(
        AdFilterListSource.oisdSmall,
      );
      expect(count, 2);
      expect(
        service.shouldBlockUri(
          Uri.parse('https://sub.custom-ad-network.example/banner.js'),
          pageHost: 'store.example.com',
        ),
        isTrue,
      );

      final meta = await statusStore.getAdFilterMeta();
      expect(meta.domainCount, 2);
      expect(meta.updatedAtMs, isNotNull);
      expect(await statusStore.getAdFilterSource(), 'oisd_small');

      final reloaded = AdBlockerService(
        statusStore: statusStore,
        cacheDirProvider: () async => tempDir,
      );
      await reloaded.ensureLoaded();
      expect(reloaded.downloadedCount, 2);
      expect(
        reloaded.shouldBlockUri(
          Uri.parse('https://sneaky-popup.test/pop.js'),
          pageHost: 'store.example.com',
        ),
        isTrue,
      );

      await reloaded.clearDownloadedList();
      expect(reloaded.downloadedCount, 0);
      expect(
        reloaded.shouldBlockUri(
          Uri.parse('https://sneaky-popup.test/pop.js'),
          pageHost: 'store.example.com',
        ),
        isFalse,
      );
      final clearedMeta = await statusStore.getAdFilterMeta();
      expect(clearedMeta.domainCount, 0);
      expect(clearedMeta.updatedAtMs, isNull);
    });
  });
}
