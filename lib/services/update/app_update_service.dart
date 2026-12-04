import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../data/preferences/background_status_store.dart';

enum ApkInstallOutcome { started, permissionRequired, unsupported }

@immutable
class AppUpdateInfo {
  const AppUpdateInfo({
    required this.tagName,
    required this.latestVersion,
    required this.currentVersion,
    required this.releaseNotes,
    required this.releaseUrl,
    required this.assetName,
    required this.assetDownloadUrl,
    required this.assetSizeBytes,
    required this.abiLabel,
    this.sha256SumsUrl,
  });

  final String tagName;
  final String latestVersion;
  final String currentVersion;
  final String releaseNotes;
  final String releaseUrl;
  final String assetName;
  final String assetDownloadUrl;
  final int assetSizeBytes;
  final String abiLabel;
  final String? sha256SumsUrl;
}

@immutable
class AppUpdateDownloadResult {
  const AppUpdateDownloadResult({
    required this.filePath,
    required this.verifiedSha256,
  });

  final String filePath;
  final bool verifiedSha256;
}

abstract class UpdatePlatformBridge {
  Future<List<String>> getSupportedAbis();

  Future<bool> canRequestPackageInstalls();

  Future<void> openInstallPermissionSettings();

  Future<ApkInstallOutcome> installApk(String filePath);

  Future<String> saveToDownloads({
    required String sourcePath,
    required String fileName,
  });
}

class MethodChannelUpdatePlatformBridge implements UpdatePlatformBridge {
  const MethodChannelUpdatePlatformBridge();

  static const MethodChannel _channel = MethodChannel(
    'com.trackup.app/app_updater',
  );

  bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<List<String>> getSupportedAbis() async {
    if (!_isAndroid) return const <String>[];
    try {
      final result = await _channel.invokeListMethod<String>(
        'getSupportedAbis',
      );
      return result ?? const <String>[];
    } on MissingPluginException {
      return const <String>[];
    } on PlatformException {
      return const <String>[];
    }
  }

  @override
  Future<bool> canRequestPackageInstalls() async {
    if (!_isAndroid) return false;
    final allowed = await _channel.invokeMethod<bool>(
      'canRequestPackageInstalls',
    );
    return allowed ?? false;
  }

  @override
  Future<void> openInstallPermissionSettings() async {
    if (!_isAndroid) return;
    await _channel.invokeMethod<bool>('openInstallPermissionSettings');
  }

  @override
  Future<ApkInstallOutcome> installApk(String filePath) async {
    if (!_isAndroid) return ApkInstallOutcome.unsupported;
    final status = await _channel.invokeMethod<String>('installApk', {
      'filePath': filePath,
    });
    return switch (status) {
      'started' => ApkInstallOutcome.started,
      'permission_required' => ApkInstallOutcome.permissionRequired,
      _ => ApkInstallOutcome.unsupported,
    };
  }

  @override
  Future<String> saveToDownloads({
    required String sourcePath,
    required String fileName,
  }) async {
    if (!_isAndroid) {
      throw UnsupportedError('Saving APK to Downloads requires Android.');
    }
    try {
      final savedPath = await _channel.invokeMethod<String>('saveToDownloads', {
        'sourcePath': sourcePath,
        'fileName': fileName,
      });
      if (savedPath != null && savedPath.isNotEmpty) {
        return savedPath;
      }
    } on MissingPluginException {
      // Fall through to SAF picker when native channel isn't registered.
    }

    final bytes = await File(sourcePath).readAsBytes();
    final savedUri = await FilePicker.saveFile(
      dialogTitle: 'Save TrackUp APK',
      fileName: fileName,
      mimeType: 'application/vnd.android.package-archive',
      bytes: bytes,
    );
    if (savedUri == null) {
      throw StateError('Download save cancelled.');
    }
    return fileName;
  }
}

/// Checks GitHub Releases for newer TrackUp versions, downloads the best ABI
/// APK with SHA-256 verification, and triggers Android package install or
/// copies the verified APK into the device Downloads folder.
class AppUpdateService {
  AppUpdateService({
    Dio? dio,
    BackgroundStatusStore? statusStore,
    UpdatePlatformBridge? platformBridge,
    Future<String> Function()? currentVersionReader,
    Future<Directory> Function()? tempDirectoryProvider,
    this.releaseApiUrl = latestReleaseApiUrl,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               connectTimeout: const Duration(seconds: 8),
               receiveTimeout: const Duration(seconds: 25),
               headers: const {
                 'Accept': 'application/vnd.github+json',
                 'User-Agent': 'TrackUp-Android-Updater',
               },
             ),
           ),
       _statusStore = statusStore ?? BackgroundStatusStore(),
       _platformBridge =
           platformBridge ?? const MethodChannelUpdatePlatformBridge(),
       _currentVersionReader = currentVersionReader ?? _readInstalledVersion,
       _tempDirectoryProvider = tempDirectoryProvider ?? getTemporaryDirectory;

  static const String latestReleaseApiUrl =
      'https://api.github.com/repos/bbohra667/trackup/releases/latest';
  static const String latestReleasePageUrl =
      'https://github.com/bbohra667/trackup/releases/latest';

  final Dio _dio;
  final BackgroundStatusStore _statusStore;
  final UpdatePlatformBridge _platformBridge;
  final Future<String> Function() _currentVersionReader;
  final Future<Directory> Function() _tempDirectoryProvider;
  final String releaseApiUrl;

  static Future<String> _readInstalledVersion() async {
    final info = await PackageInfo.fromPlatform();
    return info.version;
  }

  /// Strips leading `v`/`V` and build metadata (`+...` / `-...`).
  static String normalizeVersion(String raw) {
    var v = raw.trim();
    if (v.startsWith('v') || v.startsWith('V')) {
      v = v.substring(1);
    }
    final plusIdx = v.indexOf('+');
    if (plusIdx >= 0) {
      v = v.substring(0, plusIdx);
    }
    final dashIdx = v.indexOf('-');
    if (dashIdx >= 0) {
      v = v.substring(0, dashIdx);
    }
    return v.trim();
  }

  static List<int> _parseSemVerParts(String raw) {
    final normalized = normalizeVersion(raw);
    if (normalized.isEmpty) return const <int>[0, 0, 0];
    final parts = normalized.split('.');
    return List<int>.generate(
      3,
      (i) => i < parts.length ? (int.tryParse(parts[i]) ?? 0) : 0,
    );
  }

  /// Returns `true` strictly when [latest] is semantically newer than [current].
  static bool isNewerVersion(String latest, String current) {
    final l = _parseSemVerParts(latest);
    final c = _parseSemVerParts(current);
    for (var i = 0; i < 3; i++) {
      if (l[i] > c[i]) return true;
      if (l[i] < c[i]) return false;
    }
    return false;
  }

  /// Selects the best `.apk` release asset matching the device's [supportedAbis],
  /// falling back to `universal` or the first APK asset.
  static Map<String, dynamic>? selectBestApkAsset(
    List<Map<String, dynamic>> assets,
    List<String> supportedAbis,
  ) {
    final apkAssets = assets.where((asset) {
      final name = (asset['name'] as String? ?? '').toLowerCase();
      final url = asset['browser_download_url'] as String? ?? '';
      return name.endsWith('.apk') && url.isNotEmpty;
    }).toList();
    if (apkAssets.isEmpty) return null;

    for (final rawAbi in supportedAbis) {
      final abi = rawAbi.trim().toLowerCase();
      if (abi.isEmpty) continue;
      for (final asset in apkAssets) {
        final name = (asset['name'] as String? ?? '').toLowerCase();
        if (name.contains('-$abi.apk') || name.contains(abi)) {
          return asset;
        }
      }
    }

    for (final asset in apkAssets) {
      final name = (asset['name'] as String? ?? '').toLowerCase();
      if (name.contains('universal')) {
        return asset;
      }
    }

    return apkAssets.first;
  }

  static String extractAbiLabel(String assetName) {
    final lower = assetName.toLowerCase();
    for (final abi in const [
      'arm64-v8a',
      'armeabi-v7a',
      'x86_64',
      'universal',
    ]) {
      if (lower.contains(abi)) return abi;
    }
    return 'apk';
  }

  /// Parses `<sha256>  <filename>` lines from a `SHA256SUMS.txt` file.
  static String? parseSha256ForAsset(String content, String assetName) {
    final targetName = p.basename(assetName).trim();
    final linePattern = RegExp(r'^([a-fA-F0-9]{64})\s+\*?(.+)$');
    for (final rawLine in content.split('\n')) {
      final line = rawLine.trim();
      if (line.isEmpty) continue;
      final match = linePattern.firstMatch(line);
      if (match == null) continue;
      final candidate = p.basename(match.group(2)!.trim());
      if (candidate == targetName) {
        return match.group(1)!.toLowerCase();
      }
    }
    return null;
  }

  /// Checks GitHub Releases for an update. Returns `null` when up to date,
  /// skipped by the user (unless [ignoreSkipped] is true), or no APK is found.
  Future<AppUpdateInfo?> checkForUpdate({bool ignoreSkipped = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(releaseApiUrl);
    final data = response.data;
    if (data == null) return null;
    if (data['draft'] == true || data['prerelease'] == true) {
      return null;
    }

    final tagName = (data['tag_name'] as String? ?? '').trim();
    if (tagName.isEmpty) return null;

    final currentVersion = normalizeVersion(await _currentVersionReader());
    final latestVersion = normalizeVersion(tagName);
    if (!isNewerVersion(latestVersion, currentVersion)) {
      return null;
    }

    if (!ignoreSkipped) {
      final skipped = await _statusStore.getSkippedUpdateVersion();
      if (skipped != null && normalizeVersion(skipped) == latestVersion) {
        return null;
      }
    }

    final rawAssets = (data['assets'] as List<dynamic>? ?? const <dynamic>[])
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();

    final abis = await _platformBridge.getSupportedAbis();
    final selectedAsset = selectBestApkAsset(rawAssets, abis);
    if (selectedAsset == null) return null;

    final assetName = selectedAsset['name'] as String;
    final assetDownloadUrl = selectedAsset['browser_download_url'] as String;
    final assetSizeBytes = (selectedAsset['size'] as num?)?.toInt() ?? 0;

    String? sha256SumsUrl;
    for (final asset in rawAssets) {
      final name = (asset['name'] as String? ?? '').trim();
      final url = asset['browser_download_url'] as String? ?? '';
      if (name.toUpperCase() == 'SHA256SUMS.TXT' && url.isNotEmpty) {
        sha256SumsUrl = url;
        break;
      }
    }

    return AppUpdateInfo(
      tagName: tagName,
      latestVersion: latestVersion,
      currentVersion: currentVersion,
      releaseNotes: (data['body'] as String? ?? '').trim(),
      releaseUrl: (data['html_url'] as String?)?.trim() ?? latestReleasePageUrl,
      assetName: assetName,
      assetDownloadUrl: assetDownloadUrl,
      assetSizeBytes: assetSizeBytes,
      abiLabel: extractAbiLabel(assetName),
      sha256SumsUrl: sha256SumsUrl,
    );
  }

  /// Deletes any cached update APK files in temporary storage.
  Future<void> clearCachedApks() async {
    final tempDir = await _tempDirectoryProvider();
    final updatesDir = Directory(p.join(tempDir.path, 'updates'));
    if (await updatesDir.exists()) {
      await updatesDir.delete(recursive: true);
    }
  }

  /// Downloads the release APK into temporary cache and verifies its SHA-256
  /// against `SHA256SUMS.txt` when provided in the release.
  Future<AppUpdateDownloadResult> downloadAndVerifyApk(
    AppUpdateInfo info, {
    void Function(int received, int total)? onProgress,
    CancelToken? cancelToken,
  }) async {
    await clearCachedApks();
    final tempDir = await _tempDirectoryProvider();
    final updatesDir = Directory(p.join(tempDir.path, 'updates'));
    if (!await updatesDir.exists()) {
      await updatesDir.create(recursive: true);
    }
    final fileName = p.basename(info.assetName);
    final destPath = p.join(updatesDir.path, fileName);

    await _dio.download(
      info.assetDownloadUrl,
      destPath,
      cancelToken: cancelToken,
      deleteOnError: true,
      onReceiveProgress: onProgress,
    );

    final apkFile = File(destPath);
    if (!await apkFile.exists()) {
      throw StateError('Downloaded APK file is missing.');
    }

    var verifiedSha256 = false;
    final sumsUrl = info.sha256SumsUrl;
    if (sumsUrl != null && sumsUrl.isNotEmpty) {
      final sumsResp = await _dio.get<String>(
        sumsUrl,
        cancelToken: cancelToken,
        options: Options(
          responseType: ResponseType.plain,
          receiveTimeout: const Duration(seconds: 10),
        ),
      );
      final sumsText = sumsResp.data ?? '';
      final expectedHash = parseSha256ForAsset(sumsText, fileName);
      if (expectedHash != null) {
        final digest = await sha256.bind(apkFile.openRead()).first;
        final actualHash = digest.toString().toLowerCase();
        if (actualHash != expectedHash) {
          await apkFile.delete();
          throw StateError(
            'APK SHA-256 mismatch (expected $expectedHash, got $actualHash).',
          );
        }
        verifiedSha256 = true;
      }
    }

    return AppUpdateDownloadResult(
      filePath: destPath,
      verifiedSha256: verifiedSha256,
    );
  }

  Future<bool> canRequestPackageInstalls() =>
      _platformBridge.canRequestPackageInstalls();

  Future<void> openInstallPermissionSettings() =>
      _platformBridge.openInstallPermissionSettings();

  Future<ApkInstallOutcome> installDownloadedApk(String filePath) =>
      _platformBridge.installApk(filePath);

  Future<String> saveDownloadedApkToDownloads(
    String filePath,
    String fileName,
  ) async {
    final savedLocation = await _platformBridge.saveToDownloads(
      sourcePath: filePath,
      fileName: p.basename(fileName),
    );
    final cachedFile = File(filePath);
    if (await cachedFile.exists()) {
      await cachedFile.delete();
    }
    return savedLocation;
  }

  Future<void> skipVersion(String version) =>
      _statusStore.setSkippedUpdateVersion(normalizeVersion(version));
}
