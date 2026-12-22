import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Raw RGBA bitmap grid used by [ScreenshotDiffService] for fast pixel diffs.
class RgbaImageBuffer {
  const RgbaImageBuffer({
    required this.width,
    required this.height,
    required this.pixels,
  });

  final int width;
  final int height;
  final Uint8List pixels;
}

/// Visual comparison output between baseline and latest captured PNG frames.
class ScreenshotDiffResult {
  const ScreenshotDiffResult({
    required this.diffPercent,
    required this.changedPixels,
    required this.totalPixels,
    required this.diffPngBytes,
  });

  final double diffPercent;
  final int changedPixels;
  final int totalPixels;
  final Uint8List diffPngBytes;
}

/// Pure visual screenshot comparator and PNG cropper powered by `dart:ui`
/// (zero extra dependencies).
abstract final class ScreenshotDiffService {
  static const int defaultTargetWidth = 360;
  static const int defaultChannelDeltaThreshold = 18;

  /// Computes per-pixel RGB difference between [baseline] and [latest],
  /// ignoring compression/anti-aliasing jitter below [channelDeltaThreshold].
  static ScreenshotDiffResult compareRgbaBuffers({
    required RgbaImageBuffer baseline,
    required RgbaImageBuffer latest,
    int channelDeltaThreshold = defaultChannelDeltaThreshold,
    Uint8List? diffPngOverride,
  }) {
    final width = math.min(baseline.width, latest.width);
    final height = math.min(baseline.height, latest.height);
    if (width <= 0 || height <= 0) {
      return ScreenshotDiffResult(
        diffPercent: 0,
        changedPixels: 0,
        totalPixels: 0,
        diffPngBytes: diffPngOverride ?? Uint8List(0),
      );
    }

    final totalPixels = width * height;
    var changedPixels = 0;

    for (var y = 0; y < height; y++) {
      final baseRow = y * baseline.width * 4;
      final latestRow = y * latest.width * 4;
      for (var x = 0; x < width; x++) {
        final bIdx = baseRow + x * 4;
        final lIdx = latestRow + x * 4;
        final dr = (baseline.pixels[bIdx] - latest.pixels[lIdx]).abs();
        final dg = (baseline.pixels[bIdx + 1] - latest.pixels[lIdx + 1]).abs();
        final db = (baseline.pixels[bIdx + 2] - latest.pixels[lIdx + 2]).abs();
        final meanDelta = (dr + dg + db) / 3.0;
        if (meanDelta >= channelDeltaThreshold) {
          changedPixels++;
        }
      }
    }

    final diffPercent = (changedPixels / totalPixels) * 100.0;
    return ScreenshotDiffResult(
      diffPercent: diffPercent,
      changedPixels: changedPixels,
      totalPixels: totalPixels,
      diffPngBytes: diffPngOverride ?? Uint8List(0),
    );
  }

  /// Decodes [baselinePng] and [latestPng] to a normalized comparison grid,
  /// measures visual difference percentage, and produces a coral-highlighted
  /// diff overlay PNG (`diffPngBytes`).
  static Future<ScreenshotDiffResult> comparePngs(
    Uint8List baselinePng,
    Uint8List latestPng, {
    int targetWidth = defaultTargetWidth,
    int channelDeltaThreshold = defaultChannelDeltaThreshold,
  }) async {
    final baseBuf = await _decodeToRgba(baselinePng, targetWidth: targetWidth);
    final latestBuf = await _decodeToRgba(
      latestPng,
      targetWidth: baseBuf.width,
      targetHeight: baseBuf.height,
    );

    final width = math.min(baseBuf.width, latestBuf.width);
    final height = math.min(baseBuf.height, latestBuf.height);
    if (width <= 0 || height <= 0) {
      return ScreenshotDiffResult(
        diffPercent: 0,
        changedPixels: 0,
        totalPixels: 0,
        diffPngBytes: latestPng,
      );
    }

    final highlightPixels = Uint8List(width * height * 4);
    var changedPixels = 0;

    for (var y = 0; y < height; y++) {
      final baseRow = y * baseBuf.width * 4;
      final latestRow = y * latestBuf.width * 4;
      final outRow = y * width * 4;
      for (var x = 0; x < width; x++) {
        final bIdx = baseRow + x * 4;
        final lIdx = latestRow + x * 4;
        final oIdx = outRow + x * 4;
        final lr = latestBuf.pixels[lIdx];
        final lg = latestBuf.pixels[lIdx + 1];
        final lb = latestBuf.pixels[lIdx + 2];

        final dr = (baseBuf.pixels[bIdx] - lr).abs();
        final dg = (baseBuf.pixels[bIdx + 1] - lg).abs();
        final db = (baseBuf.pixels[bIdx + 2] - lb).abs();
        final meanDelta = (dr + dg + db) / 3.0;

        if (meanDelta >= channelDeltaThreshold) {
          changedPixels++;
          // Highlight changed pixels in vivid coral over the dimmed latest frame.
          highlightPixels[oIdx] = ((lr * 0.25) + (255 * 0.75)).round().clamp(
            0,
            255,
          );
          highlightPixels[oIdx + 1] = ((lg * 0.25) + (77 * 0.75)).round().clamp(
            0,
            255,
          );
          highlightPixels[oIdx + 2] = ((lb * 0.25) + (77 * 0.75)).round().clamp(
            0,
            255,
          );
          highlightPixels[oIdx + 3] = 255;
        } else {
          // Dim unchanged background so visual changes stand out clearly.
          highlightPixels[oIdx] = (lr * 0.48).round();
          highlightPixels[oIdx + 1] = (lg * 0.48).round();
          highlightPixels[oIdx + 2] = (lb * 0.48).round();
          highlightPixels[oIdx + 3] = 255;
        }
      }
    }

    final totalPixels = width * height;
    final diffPercent = (changedPixels / totalPixels) * 100.0;
    final diffPng = await _encodeRgbaToPng(highlightPixels, width, height);

    return ScreenshotDiffResult(
      diffPercent: diffPercent,
      changedPixels: changedPixels,
      totalPixels: totalPixels,
      diffPngBytes: diffPng,
    );
  }

  /// Crops a PNG image using normalized coordinates (`0.0–1.0`).
  static Future<Uint8List> cropPngNormalized(
    Uint8List pngBytes, {
    required double left,
    required double top,
    required double width,
    required double height,
  }) async {
    final codec = await ui.instantiateImageCodec(pngBytes);
    final frame = await codec.getNextFrame();
    final source = frame.image;
    try {
      final srcRect = ui.Rect.fromLTWH(
        (left.clamp(0.0, 0.98)) * source.width,
        (top.clamp(0.0, 0.98)) * source.height,
        (width.clamp(0.02, 1.0)) * source.width,
        (height.clamp(0.02, 1.0)) * source.height,
      );
      final clampedRight = math.min(srcRect.right, source.width.toDouble());
      final clampedBottom = math.min(srcRect.bottom, source.height.toDouble());
      final safeRect = ui.Rect.fromLTRB(
        srcRect.left,
        srcRect.top,
        math.max(srcRect.left + 1, clampedRight),
        math.max(srcRect.top + 1, clampedBottom),
      );
      final outW = safeRect.width.round().clamp(1, source.width);
      final outH = safeRect.height.round().clamp(1, source.height);

      final recorder = ui.PictureRecorder();
      final canvas = ui.Canvas(recorder);
      canvas.drawImageRect(
        source,
        safeRect,
        ui.Rect.fromLTWH(0, 0, outW.toDouble(), outH.toDouble()),
        ui.Paint(),
      );
      final picture = recorder.endRecording();
      final cropped = await picture.toImage(outW, outH);
      try {
        final byteData = await cropped.toByteData(
          format: ui.ImageByteFormat.png,
        );
        return byteData?.buffer.asUint8List() ?? pngBytes;
      } finally {
        cropped.dispose();
        picture.dispose();
      }
    } finally {
      source.dispose();
      codec.dispose();
    }
  }

  static Future<RgbaImageBuffer> _decodeToRgba(
    Uint8List pngBytes, {
    required int targetWidth,
    int? targetHeight,
  }) async {
    final codec = await ui.instantiateImageCodec(
      pngBytes,
      targetWidth: targetWidth,
      targetHeight: targetHeight,
    );
    final frame = await codec.getNextFrame();
    final image = frame.image;
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
      if (data == null) {
        return RgbaImageBuffer(width: 0, height: 0, pixels: Uint8List(0));
      }
      return RgbaImageBuffer(
        width: image.width,
        height: image.height,
        pixels: data.buffer.asUint8List(),
      );
    } finally {
      image.dispose();
      codec.dispose();
    }
  }

  static Future<Uint8List> _encodeRgbaToPng(
    Uint8List pixels,
    int width,
    int height,
  ) async {
    final completer = Completer<ui.Image>();
    ui.decodeImageFromPixels(
      pixels,
      width,
      height,
      ui.PixelFormat.rgba8888,
      completer.complete,
    );
    final image = await completer.future;
    try {
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List() ?? Uint8List(0);
    } finally {
      image.dispose();
    }
  }
}

/// Manages local on-device PNG snapshots under `<appDocs>/screenshots/<productId>/`
/// (`original.png`, `baseline.png`, `previous.png`, `latest.png`, `diff.png`).
class ScreenshotStore {
  ScreenshotStore({Future<Directory> Function()? documentsDirectoryProvider})
    : _docsProvider =
          documentsDirectoryProvider ?? getApplicationDocumentsDirectory;

  final Future<Directory> Function() _docsProvider;

  Future<Directory> directoryForProduct(int productId) async {
    final docs = await _docsProvider();
    return Directory(p.join(docs.path, 'screenshots', productId.toString()));
  }

  Future<String> originalPath(int productId) async =>
      p.join((await directoryForProduct(productId)).path, 'original.png');

  Future<String> baselinePath(int productId) async =>
      p.join((await directoryForProduct(productId)).path, 'baseline.png');

  Future<String> previousPath(int productId) async =>
      p.join((await directoryForProduct(productId)).path, 'previous.png');

  Future<String> latestPath(int productId) async =>
      p.join((await directoryForProduct(productId)).path, 'latest.png');

  Future<String> diffPath(int productId) async =>
      p.join((await directoryForProduct(productId)).path, 'diff.png');

  void _evictImageCache(File file) {
    try {
      PaintingBinding.instance.imageCache.evict(FileImage(file));
    } catch (_) {
      // Safe no-op in background isolates or pure Dart unit tests.
    }
  }

  /// Writes initial `original.png`, `baseline.png`, and `latest.png`,
  /// returning the latest path.
  Future<String> saveInitialBaseline(int productId, Uint8List pngBytes) async {
    final dir = await directoryForProduct(productId);
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    final origFile = File(p.join(dir.path, 'original.png'));
    final baseFile = File(p.join(dir.path, 'baseline.png'));
    final latestFile = File(p.join(dir.path, 'latest.png'));
    final diffFile = File(p.join(dir.path, 'diff.png'));
    final prevFile = File(p.join(dir.path, 'previous.png'));
    await origFile.writeAsBytes(pngBytes, flush: true);
    await baseFile.writeAsBytes(pngBytes, flush: true);
    await latestFile.writeAsBytes(pngBytes, flush: true);
    if (await diffFile.exists()) await diffFile.delete();
    if (await prevFile.exists()) await prevFile.delete();
    _evictImageCache(origFile);
    _evictImageCache(baseFile);
    _evictImageCache(latestFile);
    _evictImageCache(diffFile);
    _evictImageCache(prevFile);
    return latestFile.path;
  }

  Future<Uint8List?> readBaseline(int productId) async {
    final file = File(await baselinePath(productId));
    if (!await file.exists()) return null;
    return file.readAsBytes();
  }

  /// Records a comparison pass. When [exceededThreshold] is `true`, preserves
  /// the prior `latest.png` as `previous.png`, saves `diff.png`, and rolls
  /// `baseline.png` forward to the new snapshot.
  Future<String> recordComparison(
    int productId, {
    required Uint8List latestBytes,
    required Uint8List diffBytes,
    required bool exceededThreshold,
  }) async {
    final dir = await directoryForProduct(productId);
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    final origFile = File(p.join(dir.path, 'original.png'));
    final baseFile = File(p.join(dir.path, 'baseline.png'));
    final prevFile = File(p.join(dir.path, 'previous.png'));
    final latestFile = File(p.join(dir.path, 'latest.png'));
    final diffFile = File(p.join(dir.path, 'diff.png'));

    if (!await origFile.exists()) {
      if (await baseFile.exists()) {
        await baseFile.copy(origFile.path);
        _evictImageCache(origFile);
      } else if (await latestFile.exists()) {
        await latestFile.copy(origFile.path);
        _evictImageCache(origFile);
      }
    }

    if (exceededThreshold) {
      if (await latestFile.exists()) {
        await latestFile.copy(prevFile.path);
      } else if (await baseFile.exists()) {
        await baseFile.copy(prevFile.path);
      }
      await latestFile.writeAsBytes(latestBytes, flush: true);
      await diffFile.writeAsBytes(diffBytes, flush: true);
      await baseFile.writeAsBytes(latestBytes, flush: true);
      _evictImageCache(prevFile);
      _evictImageCache(diffFile);
      _evictImageCache(baseFile);
    } else {
      await latestFile.writeAsBytes(latestBytes, flush: true);
    }
    _evictImageCache(latestFile);
    return latestFile.path;
  }

  /// Promotes the latest snapshot to the active baseline and clears any diff.
  Future<void> acceptLatestAsBaseline(int productId) async {
    final dir = await directoryForProduct(productId);
    final latestFile = File(p.join(dir.path, 'latest.png'));
    if (!await latestFile.exists()) return;
    final origFile = File(p.join(dir.path, 'original.png'));
    final baseFile = File(p.join(dir.path, 'baseline.png'));
    if (!await origFile.exists() && await baseFile.exists()) {
      await baseFile.copy(origFile.path);
      _evictImageCache(origFile);
    }
    await latestFile.copy(baseFile.path);
    final diffFile = File(p.join(dir.path, 'diff.png'));
    if (await diffFile.exists()) {
      await diffFile.delete();
    }
    final prevFile = File(p.join(dir.path, 'previous.png'));
    if (await prevFile.exists()) {
      await prevFile.delete();
    }
    _evictImageCache(baseFile);
    _evictImageCache(latestFile);
    _evictImageCache(diffFile);
    _evictImageCache(prevFile);
  }

  /// Deletes all saved screenshot files for [productId].
  Future<void> deleteForProduct(int productId) async {
    final dir = await directoryForProduct(productId);
    if (await dir.exists()) {
      await dir.delete(recursive: true);
    }
  }
}
