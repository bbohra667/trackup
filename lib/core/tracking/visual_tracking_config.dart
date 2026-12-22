import 'dart:convert';

import 'package:flutter/foundation.dart';

/// Persisted viewport scroll and optional normalized crop region (`0.0–1.0`)
/// captured when the user sets up screenshot-based visual tracking.
@immutable
class VisualTrackingConfig {
  const VisualTrackingConfig({
    this.scrollX = 0,
    this.scrollY = 0,
    this.viewportWidth = 1080,
    this.viewportHeight = 1920,
    this.cropLeft,
    this.cropTop,
    this.cropWidth,
    this.cropHeight,
  });

  factory VisualTrackingConfig.fromJson(Map<String, dynamic> json) {
    final left = (json['cropLeft'] as num?)?.toDouble();
    final top = (json['cropTop'] as num?)?.toDouble();
    final width = (json['cropWidth'] as num?)?.toDouble();
    final height = (json['cropHeight'] as num?)?.toDouble();
    return VisualTrackingConfig(
      scrollX: (json['scrollX'] as num?)?.round() ?? 0,
      scrollY: (json['scrollY'] as num?)?.round() ?? 0,
      viewportWidth: (json['viewportWidth'] as num?)?.round() ?? 1080,
      viewportHeight: (json['viewportHeight'] as num?)?.round() ?? 1920,
      cropLeft: left?.clamp(0.0, 1.0),
      cropTop: top?.clamp(0.0, 1.0),
      cropWidth: width?.clamp(0.0, 1.0),
      cropHeight: height?.clamp(0.0, 1.0),
    );
  }

  static VisualTrackingConfig? tryParseJsonString(String? rawJson) {
    if (rawJson == null || rawJson.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is Map<String, dynamic>) {
        return VisualTrackingConfig.fromJson(decoded);
      }
      if (decoded is Map) {
        return VisualTrackingConfig.fromJson(
          decoded.map((k, v) => MapEntry(k.toString(), v)),
        );
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  final int scrollX;
  final int scrollY;
  final int viewportWidth;
  final int viewportHeight;
  final double? cropLeft;
  final double? cropTop;
  final double? cropWidth;
  final double? cropHeight;

  bool get hasCrop =>
      cropLeft != null &&
      cropTop != null &&
      cropWidth != null &&
      cropHeight != null &&
      cropWidth! > 0.02 &&
      cropHeight! > 0.02;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'scrollX': scrollX,
      'scrollY': scrollY,
      'viewportWidth': viewportWidth,
      'viewportHeight': viewportHeight,
      if (hasCrop) ...{
        'cropLeft': cropLeft,
        'cropTop': cropTop,
        'cropWidth': cropWidth,
        'cropHeight': cropHeight,
      },
    };
  }

  String toJsonString() => jsonEncode(toJson());

  VisualTrackingConfig copyWith({
    int? scrollX,
    int? scrollY,
    int? viewportWidth,
    int? viewportHeight,
    double? cropLeft,
    double? cropTop,
    double? cropWidth,
    double? cropHeight,
    bool clearCrop = false,
  }) {
    return VisualTrackingConfig(
      scrollX: scrollX ?? this.scrollX,
      scrollY: scrollY ?? this.scrollY,
      viewportWidth: viewportWidth ?? this.viewportWidth,
      viewportHeight: viewportHeight ?? this.viewportHeight,
      cropLeft: clearCrop ? null : (cropLeft ?? this.cropLeft),
      cropTop: clearCrop ? null : (cropTop ?? this.cropTop),
      cropWidth: clearCrop ? null : (cropWidth ?? this.cropWidth),
      cropHeight: clearCrop ? null : (cropHeight ?? this.cropHeight),
    );
  }
}
