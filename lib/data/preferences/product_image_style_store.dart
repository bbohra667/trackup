import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Display and fitting modes supported for product card thumbnails.
enum ProductImageFit {
  contain('contain', 'Fit'),
  cover('cover', 'Fill'),
  fill('fill', 'Stretch'),
  crop('crop', 'Crop');

  const ProductImageFit(this.key, this.label);

  final String key;
  final String label;

  static ProductImageFit fromKey(String? raw) {
    for (final value in values) {
      if (value.key == raw) return value;
    }
    return ProductImageFit.contain;
  }
}

/// Persisted display/crop parameters for a tracked product thumbnail.
@immutable
class ProductImageStyle {
  const ProductImageStyle({
    this.fit = ProductImageFit.contain,
    this.zoom = 1.0,
    this.offsetX = 0.0,
    this.offsetY = 0.0,
  });

  factory ProductImageStyle.fromJson(Map<String, dynamic> json) {
    final fit = ProductImageFit.fromKey(json['fit']?.toString());
    final zoom = ((json['zoom'] as num?)?.toDouble() ?? 1.0).clamp(1.0, 3.0);
    final offsetX = ((json['offsetX'] as num?)?.toDouble() ?? 0.0).clamp(
      -1.0,
      1.0,
    );
    final offsetY = ((json['offsetY'] as num?)?.toDouble() ?? 0.0).clamp(
      -1.0,
      1.0,
    );
    return ProductImageStyle(
      fit: fit,
      zoom: zoom,
      offsetX: offsetX,
      offsetY: offsetY,
    );
  }

  static const ProductImageStyle defaultStyle = ProductImageStyle();

  final ProductImageFit fit;
  final double zoom;
  final double offsetX;
  final double offsetY;

  ProductImageStyle copyWith({
    ProductImageFit? fit,
    double? zoom,
    double? offsetX,
    double? offsetY,
  }) {
    return ProductImageStyle(
      fit: fit ?? this.fit,
      zoom: (zoom ?? this.zoom).clamp(1.0, 3.0),
      offsetX: (offsetX ?? this.offsetX).clamp(-1.0, 1.0),
      offsetY: (offsetY ?? this.offsetY).clamp(-1.0, 1.0),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'fit': fit.key,
    'zoom': zoom,
    'offsetX': offsetX,
    'offsetY': offsetY,
  };

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ProductImageStyle &&
            other.fit == fit &&
            other.zoom == zoom &&
            other.offsetX == offsetX &&
            other.offsetY == offsetY);
  }

  @override
  int get hashCode => Object.hash(fit, zoom, offsetX, offsetY);
}

/// Persists per-product [ProductImageStyle] settings via [SharedPreferencesAsync]
/// without requiring a SQLite schema migration.
class ProductImageStyleStore {
  ProductImageStyleStore({SharedPreferencesAsync? prefs})
    : _prefs = prefs ?? SharedPreferencesAsync();

  static const String storageKey = 'product_image_styles_v1';

  final SharedPreferencesAsync _prefs;

  Future<Map<int, ProductImageStyle>> loadAll() async {
    try {
      final raw = await _prefs.getString(storageKey);
      if (raw == null || raw.isEmpty) return const <int, ProductImageStyle>{};
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return const <int, ProductImageStyle>{};
      final result = <int, ProductImageStyle>{};
      for (final entry in decoded.entries) {
        final id = int.tryParse(entry.key.toString());
        if (id == null || entry.value is! Map) continue;
        final rawMap = (entry.value as Map).map(
          (k, v) => MapEntry(k.toString(), v),
        );
        result[id] = ProductImageStyle.fromJson(rawMap);
      }
      return result;
    } catch (_) {
      return const <int, ProductImageStyle>{};
    }
  }

  Future<void> setStyle(int productId, ProductImageStyle style) async {
    final current = Map<int, ProductImageStyle>.from(await loadAll());
    if (style == ProductImageStyle.defaultStyle) {
      current.remove(productId);
    } else {
      current[productId] = style;
    }
    await _saveMap(current);
  }

  Future<void> removeStyle(int productId) async {
    final current = Map<int, ProductImageStyle>.from(await loadAll());
    if (current.remove(productId) != null) {
      await _saveMap(current);
    }
  }

  Future<void> _saveMap(Map<int, ProductImageStyle> map) async {
    if (map.isEmpty) {
      await _prefs.remove(storageKey);
      return;
    }
    final encoded = <String, dynamic>{
      for (final entry in map.entries)
        entry.key.toString(): entry.value.toJson(),
    };
    await _prefs.setString(storageKey, jsonEncode(encoded));
  }
}

/// Manages local image files copied into TrackUp's private app documents folder.
abstract final class ProductImageFileHelper {
  static const String _managedDirName = 'product_images';

  static bool isLocalPath(String raw) {
    final trimmed = raw.trim();
    return trimmed.startsWith('/') || trimmed.startsWith('file://');
  }

  static String resolveLocalPath(String raw) {
    final trimmed = raw.trim();
    if (trimmed.startsWith('file://')) {
      return Uri.parse(trimmed).toFilePath();
    }
    return trimmed;
  }

  static bool isManagedLocalImage(String raw) {
    if (!isLocalPath(raw)) return false;
    final resolved = resolveLocalPath(raw);
    return resolved.contains('${p.separator}$_managedDirName${p.separator}') ||
        resolved.contains('/$_managedDirName/');
  }

  static Future<String> copyPickedImage({
    required int productId,
    required String sourcePath,
  }) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final targetDir = Directory(p.join(docsDir.path, _managedDirName));
    if (!await targetDir.exists()) {
      await targetDir.create(recursive: true);
    }
    final rawExt = p.extension(sourcePath).toLowerCase();
    final ext = rawExt.isNotEmpty && rawExt.length <= 6 ? rawExt : '.jpg';
    final fileName =
        'product_${productId}_${DateTime.now().millisecondsSinceEpoch}$ext';
    final destPath = p.join(targetDir.path, fileName);
    await File(resolveLocalPath(sourcePath)).copy(destPath);
    return destPath;
  }

  static Future<String> savePickedImageBytes({
    required int productId,
    required Uint8List bytes,
    String extension = '.jpg',
  }) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final targetDir = Directory(p.join(docsDir.path, _managedDirName));
    if (!await targetDir.exists()) {
      await targetDir.create(recursive: true);
    }
    final normalizedExt = extension.startsWith('.')
        ? extension.toLowerCase()
        : '.$extension'.toLowerCase();
    final ext = normalizedExt.length <= 6 ? normalizedExt : '.jpg';
    final fileName =
        'product_${productId}_${DateTime.now().millisecondsSinceEpoch}$ext';
    final destPath = p.join(targetDir.path, fileName);
    await File(destPath).writeAsBytes(bytes, flush: true);
    return destPath;
  }

  static Future<void> deleteIfManaged(String? path) async {
    if (path == null || !isManagedLocalImage(path)) return;
    try {
      final file = File(resolveLocalPath(path));
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {
      // Safe best-effort cleanup.
    }
  }
}
