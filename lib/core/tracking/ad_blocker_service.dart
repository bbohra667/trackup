import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../data/preferences/background_status_store.dart';
import 'webview_config.dart';

/// Supported downloadable open-source DNS/hosts filter list feeds.
enum AdFilterListSource {
  adguardDns(
    'adguard_dns',
    'AdGuard DNS Filter',
    'https://adguardteam.github.io/AdGuardSDNSFilter/Filters/filter.txt',
  ),
  oisdSmall('oisd_small', 'OISD Small', 'https://small.oisd.nl/domainswild2');

  const AdFilterListSource(this.key, this.label, this.url);

  final String key;
  final String label;
  final String url;

  static AdFilterListSource fromKey(String? raw) {
    for (final value in values) {
      if (value.key == raw) return value;
    }
    return AdFilterListSource.adguardDns;
  }
}

/// Built-in offline ad/tracker/popup blocker combined with optional downloaded
/// AdGuard DNS / OISD domain filter lists stored locally on device.
class AdBlockerService {
  AdBlockerService({
    BackgroundStatusStore? statusStore,
    Dio? dio,
    Future<Directory> Function()? cacheDirProvider,
  }) : _statusStore = statusStore ?? BackgroundStatusStore(),
       _dio =
           dio ??
           Dio(
             BaseOptions(
               connectTimeout: const Duration(seconds: 20),
               receiveTimeout: const Duration(seconds: 20),
             ),
           ),
       _cacheDirProvider = cacheDirProvider ?? getApplicationDocumentsDirectory;

  static const String _cacheFileName = 'adblock_domains.txt';

  /// Cosmetic CSS rules injected into WebViews to collapse ad placeholders and
  /// sticky ad banners without hiding store price elements.
  static const String cosmeticCss = '''
ins.adsbygoogle,
[id^="google_ads_iframe"],
[id^="div-gpt-ad"],
iframe[src*="doubleclick.net"],
iframe[src*="googlesyndication.com"],
iframe[src*="taboola.com"],
iframe[src*="outbrain.com"],
.taboola-widget,
.OUTBRAIN,
[data-ad-slot],
[data-testid*="ad-banner"],
.ad-banner,
.sticky-ad,
#sticky-ad {
  display: none !important;
  visibility: hidden !important;
  height: 0 !important;
  min-height: 0 !important;
}
''';

  static const Set<String> _multiPartTlds = {
    'co.uk',
    'co.jp',
    'co.in',
    'com.au',
    'com.br',
    'com.mx',
    'com.tr',
    'co.za',
    'co.nz',
    'com.sg',
  };

  static final RegExp _ipv4Regex = RegExp(r'^\d{1,3}(\.\d{1,3}){3}$');
  static final RegExp _secondLevelCcTldRegex = RegExp(
    r'^(com|co|net|org|gov|edu|ac|ne|or)\.[a-z]{2}$',
  );
  static final RegExp _validHostRegex = RegExp(
    r'^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?(\.[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?)+$',
  );

  final BackgroundStatusStore _statusStore;
  final Dio _dio;
  final Future<Directory> Function() _cacheDirProvider;

  Set<String> _downloadedDomains = const <String>{};
  Future<void>? _loadFuture;

  int get downloadedCount => _downloadedDomains.length;

  int get totalRuleCount =>
      WebViewConfig.blockedAnalyticsHosts.union(_downloadedDomains).length;

  Future<File> _cacheFile() async {
    final dir = await _cacheDirProvider();
    return File(p.join(dir.path, _cacheFileName));
  }

  /// Loads previously downloaded filter domains from disk once.
  Future<void> ensureLoaded() => _loadFuture ??= _loadFromDisk();

  Future<void> _loadFromDisk() async {
    try {
      final file = await _cacheFile();
      if (!await file.exists()) return;
      final contents = await file.readAsString();
      if (contents.trim().isEmpty) return;
      final parsed = <String>{};
      for (final line in contents.split('\n')) {
        final domain = line.trim().toLowerCase();
        if (domain.isNotEmpty) {
          parsed.add(domain);
        }
      }
      _downloadedDomains = parsed;
    } catch (_) {
      // Fall back cleanly to built-in blocklist on read failure.
    }
  }

  /// Parses AdGuard/ABP host rules (`||domain.com^`), hosts file entries
  /// (`0.0.0.0 domain.com`), and wildcard/plain domain lines (`*.domain.com`),
  /// honoring `$badfilter` exclusions and skipping unsupported conditional rules.
  static Set<String> parseFilterList(String rawText) {
    const supportedModifiers = {'important', 'third-party', '3p', 'all'};
    final domains = <String>{};
    final badfilterDomains = <String>{};

    for (final rawLine in rawText.split('\n')) {
      var line = rawLine.trim().toLowerCase();
      if (line.isEmpty) continue;
      if (line.startsWith('!') ||
          line.startsWith('#') ||
          line.startsWith('[') ||
          line.startsWith('@@')) {
        continue;
      }

      final inlineCommentIdx = line.indexOf(' #');
      if (inlineCommentIdx > 0) {
        line = line.substring(0, inlineCommentIdx).trim();
      }

      var isBadFilter = false;
      if (line.startsWith('||')) {
        line = line.substring(2);
        final dollarIdx = line.indexOf(r'$');
        if (dollarIdx != -1) {
          final rawModifiers = line.substring(dollarIdx + 1).trim();
          line = line.substring(0, dollarIdx);
          if (rawModifiers.isNotEmpty) {
            final modifiers = rawModifiers
                .split(',')
                .map((m) => m.trim())
                .where((m) => m.isNotEmpty)
                .toList();
            if (modifiers.contains('badfilter')) {
              isBadFilter = true;
            } else if (modifiers.any((m) => !supportedModifiers.contains(m))) {
              continue;
            }
          }
        }
        final caretIdx = line.indexOf('^');
        if (caretIdx != -1) {
          line = line.substring(0, caretIdx);
        }
      } else if (line.startsWith('0.0.0.0 ') ||
          line.startsWith('0.0.0.0\t') ||
          line.startsWith('127.0.0.1 ') ||
          line.startsWith('127.0.0.1\t')) {
        final parts = line.split(RegExp(r'\s+'));
        if (parts.length < 2) continue;
        line = parts[1];
      } else if (line.startsWith('*.')) {
        line = line.substring(2);
      }

      if (line.contains('/') ||
          line.contains('*') ||
          line.contains(':') ||
          line.contains(r'$')) {
        continue;
      }

      if (line.endsWith('.')) {
        line = line.substring(0, line.length - 1);
      }

      if (line.isEmpty ||
          line == 'localhost' ||
          _ipv4Regex.hasMatch(line) ||
          !_validHostRegex.hasMatch(line)) {
        continue;
      }

      if (isBadFilter) {
        badfilterDomains.add(line);
      } else {
        domains.add(line);
      }
    }
    domains.removeAll(badfilterDomains);
    return domains;
  }

  static String _registrableSite(String host) {
    final clean = host.trim().toLowerCase();
    final parts = clean.split('.').where((part) => part.isNotEmpty).toList();
    if (parts.length <= 2) return clean;
    final lastTwo = '${parts[parts.length - 2]}.${parts.last}';
    if ((_multiPartTlds.contains(lastTwo) ||
            _secondLevelCcTldRegex.hasMatch(lastTwo)) &&
        parts.length >= 3) {
      return '${parts[parts.length - 3]}.$lastTwo';
    }
    return lastTwo;
  }

  /// Returns `true` when [reqHost] and [pageHost] share the same registrable site
  /// so first-party store pages, scripts, and prices are never blocked.
  static bool isSameSite(String reqHost, String pageHost) {
    final req = reqHost.trim().toLowerCase();
    final page = pageHost.trim().toLowerCase();
    if (req.isEmpty || page.isEmpty) return false;
    if (req == page) return true;
    return _registrableSite(req) == _registrableSite(page);
  }

  /// Evaluates [uri] against built-in and cached filter domains in `O(1)` time.
  bool shouldBlockUri(Uri uri, {String? pageHost, bool enabled = true}) {
    if (!enabled) return false;
    final reqHost = uri.host.trim().toLowerCase();
    if (reqHost.isEmpty) return false;
    if (pageHost != null &&
        pageHost.trim().isNotEmpty &&
        isSameSite(reqHost, pageHost)) {
      return false;
    }

    var candidate = reqHost;
    while (candidate.isNotEmpty) {
      if (WebViewConfig.blockedAnalyticsHosts.contains(candidate) ||
          _downloadedDomains.contains(candidate)) {
        return true;
      }
      final dotIdx = candidate.indexOf('.');
      if (dotIdx == -1 || dotIdx + 1 >= candidate.length) break;
      candidate = candidate.substring(dotIdx + 1);
    }
    return false;
  }

  /// Downloads [source], parses host rules, caches them to disk, and records
  /// metadata in [BackgroundStatusStore]. Returns the parsed domain count.
  Future<int> updateFilterList(AdFilterListSource source) async {
    final response = await _dio.get<String>(
      source.url,
      options: Options(responseType: ResponseType.plain),
    );
    final rawText = response.data ?? '';
    final parsed = parseFilterList(rawText);
    if (parsed.isEmpty) {
      throw const FormatException(
        'Downloaded filter list contained no domains',
      );
    }

    final file = await _cacheFile();
    if (!await file.parent.exists()) {
      await file.parent.create(recursive: true);
    }
    final sorted = parsed.toList()..sort();
    await file.writeAsString(sorted.join('\n'), flush: true);

    _downloadedDomains = parsed;
    _loadFuture = Future<void>.value();
    await _statusStore.setAdFilterSource(source.key);
    await _statusStore.setAdFilterMeta(
      updatedAtMs: DateTime.now().millisecondsSinceEpoch,
      domainCount: parsed.length,
    );
    return parsed.length;
  }

  /// Removes downloaded filter cache and reverts to built-in rules only.
  Future<void> clearDownloadedList() async {
    try {
      final file = await _cacheFile();
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {
      // Safe best-effort cleanup.
    }
    _downloadedDomains = const <String>{};
    _loadFuture = Future<void>.value();
    await _statusStore.setAdFilterMeta(updatedAtMs: null, domainCount: 0);
  }
}
