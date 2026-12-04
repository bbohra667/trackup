import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/providers.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/data/preferences/background_status_store.dart';
import 'package:trackup/features/shared/app_update_sheet.dart';
import 'package:trackup/i18n/strings.g.dart';
import 'package:trackup/services/update/app_update_service.dart';

class _FakeHttpClientAdapter implements HttpClientAdapter {
  _FakeHttpClientAdapter(this._handler);

  final ResponseBody Function(RequestOptions options) _handler;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return _handler(options);
  }

  @override
  void close({bool force = false}) {}
}

class _FakeUpdatePlatformBridge implements UpdatePlatformBridge {
  _FakeUpdatePlatformBridge({this.installOutcome = ApkInstallOutcome.started});

  final List<String> abis = const ['arm64-v8a', 'armeabi-v7a'];
  ApkInstallOutcome installOutcome;
  final String savedPath = 'Downloads/TrackUp-v1.2.0-arm64-v8a.apk';

  int installCalls = 0;
  int saveDownloadsCalls = 0;
  int openSettingsCalls = 0;

  @override
  Future<bool> canRequestPackageInstalls() async =>
      installOutcome != ApkInstallOutcome.permissionRequired;

  @override
  Future<List<String>> getSupportedAbis() async => abis;

  @override
  Future<ApkInstallOutcome> installApk(String filePath) async {
    installCalls++;
    return installOutcome;
  }

  @override
  Future<void> openInstallPermissionSettings() async {
    openSettingsCalls++;
  }

  @override
  Future<String> saveToDownloads({
    required String sourcePath,
    required String fileName,
  }) async {
    saveDownloadsCalls++;
    return savedPath;
  }
}

class _WidgetFakeUpdateService extends AppUpdateService {
  _WidgetFakeUpdateService({required _FakeUpdatePlatformBridge bridge})
    : _bridge = bridge,
      super(platformBridge: bridge);

  final _FakeUpdatePlatformBridge _bridge;
  int downloadCalls = 0;

  @override
  Future<AppUpdateDownloadResult> downloadAndVerifyApk(
    AppUpdateInfo info, {
    void Function(int received, int total)? onProgress,
    CancelToken? cancelToken,
  }) async {
    downloadCalls++;
    onProgress?.call(100, 100);
    return const AppUpdateDownloadResult(
      filePath: '/tmp/updates/TrackUp-v1.2.0-arm64-v8a.apk',
      verifiedSha256: true,
    );
  }

  @override
  Future<String> saveDownloadedApkToDownloads(
    String filePath,
    String fileName,
  ) => _bridge.saveToDownloads(sourcePath: filePath, fileName: fileName);
}

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
  });

  setUp(() async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    await LocaleSettings.setLocale(AppLocale.en);
  });

  group('AppUpdateService pure helpers', () {
    test('compares semantic versions accurately', () {
      expect(AppUpdateService.isNewerVersion('v1.2.0', '1.1.9'), isTrue);
      expect(AppUpdateService.isNewerVersion('1.10.0', '1.2.0'), isTrue);
      expect(AppUpdateService.isNewerVersion('1.2.0+5', '1.2.0'), isFalse);
      expect(AppUpdateService.isNewerVersion('v1.0.0', '1.0.1'), isFalse);
      expect(AppUpdateService.isNewerVersion('v2.0.0', '1.9.99'), isTrue);
    });

    test('selects ABI-matched APK and falls back to universal', () {
      final assets = [
        {
          'name': 'TrackUp-v1.2.0-armeabi-v7a.apk',
          'browser_download_url': 'https://example.com/v7a.apk',
        },
        {
          'name': 'TrackUp-v1.2.0-arm64-v8a.apk',
          'browser_download_url': 'https://example.com/arm64.apk',
        },
        {
          'name': 'TrackUp-v1.2.0-universal.apk',
          'browser_download_url': 'https://example.com/universal.apk',
        },
      ];

      expect(
        AppUpdateService.selectBestApkAsset(assets, [
          'arm64-v8a',
          'x86_64',
        ])?['name'],
        'TrackUp-v1.2.0-arm64-v8a.apk',
      );
      expect(
        AppUpdateService.selectBestApkAsset(assets, ['riscv64'])?['name'],
        'TrackUp-v1.2.0-universal.apk',
      );
    });

    test('parses SHA256SUMS.txt asset lines case-insensitively', () {
      const sample = '''
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  TrackUp-v1.2.0-universal.apk
AABBCCDDEEFF00112233445566778899AABBCCDDEEFF00112233445566778899  TrackUp-v1.2.0-arm64-v8a.apk
''';
      expect(
        AppUpdateService.parseSha256ForAsset(
          sample,
          'TrackUp-v1.2.0-arm64-v8a.apk',
        ),
        'aabbccddeeff00112233445566778899aabbccddeeff00112233445566778899',
      );
      expect(
        AppUpdateService.parseSha256ForAsset(sample, 'missing.apk'),
        isNull,
      );
    });
  });

  group('AppUpdateService network & verification flow', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('trackup_update_test_');
    });

    tearDown(() async {
      if (await tempDir.exists()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('checks update, respects skipped versions, downloads, and verifies SHA-256', () async {
      final apkBytes = Uint8List.fromList(
        utf8.encode('fake-trackup-apk-payload-bytes'),
      );
      final validHash = sha256.convert(apkBytes).toString();
      var serveTamperedSums = false;

      final dio = Dio();
      dio.httpClientAdapter = _FakeHttpClientAdapter((options) {
        if (options.path.endsWith('/releases/latest')) {
          return ResponseBody.fromString(
            jsonEncode({
              'tag_name': 'v1.2.0',
              'draft': false,
              'prerelease': false,
              'body': '### Features\n- Multi-language support',
              'html_url':
                  'https://github.com/bbohra667/trackup/releases/tag/v1.2.0',
              'assets': [
                {
                  'name': 'TrackUp-v1.2.0-arm64-v8a.apk',
                  'browser_download_url':
                      'https://example.test/TrackUp-v1.2.0-arm64-v8a.apk',
                  'size': apkBytes.length,
                },
                {
                  'name': 'SHA256SUMS.txt',
                  'browser_download_url': 'https://example.test/SHA256SUMS.txt',
                  'size': 128,
                },
              ],
            }),
            200,
            headers: const {
              Headers.contentTypeHeader: ['application/json; charset=utf-8'],
            },
          );
        }
        if (options.path.endsWith('/TrackUp-v1.2.0-arm64-v8a.apk')) {
          return ResponseBody.fromBytes(
            apkBytes,
            200,
            headers: {
              Headers.contentLengthHeader: [apkBytes.length.toString()],
            },
          );
        }
        if (options.path.endsWith('/SHA256SUMS.txt')) {
          final hash = serveTamperedSums ? ('0' * 64) : validHash;
          return ResponseBody.fromString(
            '$hash  TrackUp-v1.2.0-arm64-v8a.apk\n',
            200,
          );
        }
        return ResponseBody.fromString('Not Found', 404);
      });

      final bridge = _FakeUpdatePlatformBridge();
      final store = BackgroundStatusStore();
      final service = AppUpdateService(
        dio: dio,
        statusStore: store,
        platformBridge: bridge,
        currentVersionReader: () async => '1.1.0',
        tempDirectoryProvider: () async => tempDir,
        releaseApiUrl: 'https://example.test/releases/latest',
      );

      final info = await service.checkForUpdate();
      expect(info, isNotNull);
      expect(info!.latestVersion, '1.2.0');
      expect(info.assetName, 'TrackUp-v1.2.0-arm64-v8a.apk');

      // Valid checksum succeeds.
      final downloaded = await service.downloadAndVerifyApk(info);
      expect(downloaded.verifiedSha256, isTrue);
      expect(await File(downloaded.filePath).exists(), isTrue);

      // Saving to Downloads deletes the cached APK immediately.
      await service.saveDownloadedApkToDownloads(
        downloaded.filePath,
        info.assetName,
      );
      expect(bridge.saveDownloadsCalls, 1);
      expect(await File(downloaded.filePath).exists(), isFalse);

      // clearCachedApks purges leftover cache directories.
      final reDownloaded = await service.downloadAndVerifyApk(info);
      expect(await File(reDownloaded.filePath).exists(), isTrue);
      await service.clearCachedApks();
      expect(await File(reDownloaded.filePath).exists(), isFalse);

      // Skipping suppresses automatic check unless ignoreSkipped is true.
      await service.skipVersion('1.2.0');
      expect(await service.checkForUpdate(), isNull);
      expect(await service.checkForUpdate(ignoreSkipped: true), isNotNull);

      // Tampered checksum deletes APK and throws StateError.
      serveTamperedSums = true;
      await expectLater(service.downloadAndVerifyApk(info), throwsStateError);
      expect(await File(downloaded.filePath).exists(), isFalse);
    });
  });

  group('AppUpdateSheet widget', () {
    testWidgets(
      'supports both Download APK (to Downloads) and Update Now (with install permission prompt)',
      (tester) async {
        final bridge = _FakeUpdatePlatformBridge(
          installOutcome: ApkInstallOutcome.permissionRequired,
        );
        final service = _WidgetFakeUpdateService(bridge: bridge);

        const info = AppUpdateInfo(
          tagName: 'v1.2.0',
          latestVersion: '1.2.0',
          currentVersion: '1.1.0',
          releaseNotes: '''## TrackUp v1.2.0 (Build `3`)

### Features
- **Multi-language** support (`071bda7`)

### Downloads
| File | Architecture |
| --- | --- |
| TrackUp-v1.2.0-arm64-v8a.apk | arm64-v8a |''',
          releaseUrl:
              'https://github.com/bbohra667/trackup/releases/tag/v1.2.0',
          assetName: 'TrackUp-v1.2.0-arm64-v8a.apk',
          assetDownloadUrl: 'https://example.test/TrackUp-v1.2.0-arm64-v8a.apk',
          assetSizeBytes: 1024 * 1024 * 12,
          abiLabel: 'arm64-v8a',
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [appUpdateServiceProvider.overrideWithValue(service)],
            child: TranslationProvider(
              child: MaterialApp(
                theme: TrackUpTheme.build(
                  brightness: Brightness.light,
                  accentKey: 'TERRACOTTA',
                ),
                home: Scaffold(
                  body: Builder(
                    builder: (context) => ElevatedButton(
                      onPressed: () => showAppUpdateSheet(context, info),
                      child: const Text('Open Update'),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Update'));
        await tester.pumpAndSettle();

        expect(find.text('Update Available'), findsOneWidget);
        expect(find.text('v1.1.0 → v1.2.0'), findsOneWidget);
        expect(find.text('TrackUp v1.2.0 (Build 3)'), findsOneWidget);
        expect(find.text('Features'), findsOneWidget);
        expect(find.text('Multi-language support (071bda7)'), findsOneWidget);
        expect(find.text('Downloads'), findsNothing);
        expect(find.text('Download APK'), findsOneWidget);
        expect(find.text('Update Now'), findsOneWidget);

        // Tap Download APK -> downloads, saves to Downloads folder, and clears cache.
        await tester.tap(find.text('Download APK'));
        await tester.pumpAndSettle();
        expect(service.downloadCalls, 1);
        expect(bridge.saveDownloadsCalls, 1);
        expect(
          find.text('Saved to Downloads/TrackUp-v1.2.0-arm64-v8a.apk'),
          findsOneWidget,
        );

        // Tap Update Now -> re-downloads since cache was cleared after saving,
        // then prompts for install permission.
        await tester.tap(find.text('Update Now'));
        await tester.pumpAndSettle();
        expect(service.downloadCalls, 2);
        expect(bridge.installCalls, 1);
        expect(find.text('Open Settings'), findsOneWidget);

        await tester.tap(find.text('Open Settings'));
        await tester.pumpAndSettle();
        expect(bridge.openSettingsCalls, 1);

        // Tapping Update Now again after enabling permission reuses cached APK.
        bridge.installOutcome = ApkInstallOutcome.started;
        await tester.tap(find.text('Update Now'));
        await tester.pumpAndSettle();
        expect(service.downloadCalls, 2);
        expect(bridge.installCalls, 2);
        expect(find.text('Opening Android installer...'), findsOneWidget);

        // Returning to app after installer cancellation/failure clears stale banner.
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await tester.pump();
        expect(find.text('Opening Android installer...'), findsNothing);
      },
    );
  });
}
