import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Persistent disk-and-memory cache for remote product images so tracked item
/// thumbnails continue rendering offline across app restarts.
class ProductImageCache {
  ProductImageCache({
    Dio? dio,
    Future<Directory> Function()? cacheDirProvider,
    this.maxCachedFiles = 150,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               connectTimeout: const Duration(seconds: 15),
               receiveTimeout: const Duration(seconds: 15),
               followRedirects: true,
             ),
           ),
       _cacheDirProvider = cacheDirProvider ?? getApplicationSupportDirectory;

  static ProductImageCache instance = ProductImageCache();

  static const String _cacheDirName = 'product_image_cache';

  final Dio _dio;
  final Future<Directory> Function() _cacheDirProvider;
  final int maxCachedFiles;

  final Map<String, File> _resolved = <String, File>{};
  final Map<String, Future<File?>> _inFlight = <String, Future<File?>>{};

  String cacheKeyForUrl(String url) {
    return sha256.convert(utf8.encode(url.trim())).toString();
  }

  /// Synchronously returns a memory-cached file when still present on disk.
  File? getCachedFileSync(String url) {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return null;
    final cached = _resolved[trimmed];
    if (cached != null && cached.existsSync()) {
      return cached;
    }
    _resolved.remove(trimmed);
    return null;
  }

  /// Returns a cached local image [File] for [url], fetching from network once
  /// and persisting atomically to disk when not yet cached.
  Future<File?> resolveOrFetch(String url) {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return Future<File?>.value();

    final memHit = getCachedFileSync(trimmed);
    if (memHit != null) return Future<File?>.value(memHit);

    return _inFlight.putIfAbsent(trimmed, () async {
      try {
        return await _resolveOrFetchUncached(trimmed);
      } finally {
        _inFlight.remove(trimmed);
      }
    });
  }

  Future<File?> _resolveOrFetchUncached(String url) async {
    try {
      final baseDir = await _cacheDirProvider();
      final cacheDir = Directory(p.join(baseDir.path, _cacheDirName));
      final hash = cacheKeyForUrl(url);
      final targetFile = File(p.join(cacheDir.path, '$hash.img'));

      if (await targetFile.exists() && await targetFile.length() > 0) {
        _resolved[url] = targetFile;
        return targetFile;
      }

      final uri = Uri.tryParse(url);
      if (uri == null || (!uri.isScheme('http') && !uri.isScheme('https'))) {
        return null;
      }

      final response = await _dio.get<List<int>>(
        url,
        options: Options(responseType: ResponseType.bytes),
      );
      final bytes = response.data;
      if (bytes == null || bytes.isEmpty) {
        return null;
      }

      if (!await cacheDir.exists()) {
        await cacheDir.create(recursive: true);
      }

      final tmpFile = File(p.join(cacheDir.path, '$hash.tmp'));
      await tmpFile.writeAsBytes(bytes, flush: true);
      final finalFile = await tmpFile.rename(targetFile.path);
      _resolved[url] = finalFile;
      unawaited(_pruneOldestIfNeeded(cacheDir));
      return finalFile;
    } catch (_) {
      return null;
    }
  }

  Future<void> _pruneOldestIfNeeded(Directory cacheDir) async {
    try {
      if (!await cacheDir.exists()) return;
      final files = <({File file, DateTime modified})>[];
      await for (final entity in cacheDir.list(followLinks: false)) {
        if (entity is File && entity.path.endsWith('.img')) {
          final stat = await entity.stat();
          files.add((file: entity, modified: stat.modified));
        }
      }
      if (files.length <= maxCachedFiles) return;
      files.sort((a, b) => a.modified.compareTo(b.modified));
      final excess = files.length - maxCachedFiles;
      for (var i = 0; i < excess; i++) {
        final target = files[i].file;
        try {
          await target.delete();
        } catch (_) {}
        _resolved.removeWhere((_, f) => f.path == target.path);
      }
    } catch (_) {
      // Best-effort LRU cleanup.
    }
  }

  @visibleForTesting
  void resetForTest() {
    _resolved.clear();
    _inFlight.clear();
  }
}
