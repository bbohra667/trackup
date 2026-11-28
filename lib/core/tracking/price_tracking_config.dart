import 'dart:convert';

import 'package:flutter/foundation.dart';

/// 13-field structural price extraction config captured interactively in the
/// WebView picker and updated by structural re-anchoring.
@immutable
class PriceTrackingConfig {
  const PriceTrackingConfig({
    this.elementXPath,
    this.cssSelectors = const [],
    this.textSignature,
    this.positionHash,
    this.pricePattern,
    this.contextElements = const {},
    this.originalPriceText,
    this.positionTop,
    this.positionLeft,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.price,
  });

  factory PriceTrackingConfig.fromJson(Map<String, dynamic> json) {
    final rawSelectors = json['cssSelectors'];
    final selectors = rawSelectors is List
        ? rawSelectors
              .whereType<Object>()
              .map((e) => e.toString())
              .where((e) => e.trim().isNotEmpty)
              .toList(growable: false)
        : const <String>[];

    final rawContext = json['contextElements'];
    final context = <String, String>{};
    if (rawContext is Map) {
      for (final entry in rawContext.entries) {
        if (entry.value != null) {
          context[entry.key.toString()] = entry.value.toString();
        }
      }
    }

    return PriceTrackingConfig(
      elementXPath: json['elementXPath']?.toString(),
      cssSelectors: selectors,
      textSignature: json['textSignature']?.toString(),
      positionHash: json['positionHash']?.toString(),
      pricePattern: json['pricePattern']?.toString(),
      contextElements: Map<String, String>.unmodifiable(context),
      originalPriceText: json['originalPriceText']?.toString(),
      positionTop: (json['positionTop'] as num?)?.toInt(),
      positionLeft: (json['positionLeft'] as num?)?.toInt(),
      fontSize: (json['fontSize'] as num?)?.toDouble(),
      fontWeight: (json['fontWeight'] as num?)?.toInt(),
      color: json['color']?.toString(),
      price: json['price']?.toString(),
    );
  }

  static PriceTrackingConfig? tryParseJsonString(String? rawJson) {
    if (rawJson == null || rawJson.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is Map<String, dynamic>) {
        return PriceTrackingConfig.fromJson(decoded);
      }
      if (decoded is Map) {
        return PriceTrackingConfig.fromJson(
          decoded.map((k, v) => MapEntry(k.toString(), v)),
        );
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  final String? elementXPath;
  final List<String> cssSelectors;
  final String? textSignature;
  final String? positionHash;
  final String? pricePattern;
  final Map<String, String> contextElements;
  final String? originalPriceText;
  final int? positionTop;
  final int? positionLeft;
  final double? fontSize;
  final int? fontWeight;
  final String? color;
  final String? price;

  /// Required validation gate before saving or launching background scraping:
  /// either [elementXPath] is non-blank or [cssSelectors] is non-empty.
  bool get isValid =>
      (elementXPath?.trim().isNotEmpty ?? false) ||
      cssSelectors.any((selector) => selector.trim().isNotEmpty);

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'elementXPath': elementXPath,
      'cssSelectors': cssSelectors,
      'textSignature': textSignature,
      'positionHash': positionHash,
      'pricePattern': pricePattern,
      'contextElements': contextElements,
      'originalPriceText': originalPriceText,
      'positionTop': positionTop,
      'positionLeft': positionLeft,
      'fontSize': fontSize,
      'fontWeight': fontWeight,
      'color': color,
      'price': price,
    };
  }

  String toJsonString() => jsonEncode(toJson());

  PriceTrackingConfig copyWith({
    String? elementXPath,
    List<String>? cssSelectors,
    String? textSignature,
    String? positionHash,
    String? pricePattern,
    Map<String, String>? contextElements,
    String? originalPriceText,
    int? positionTop,
    int? positionLeft,
    double? fontSize,
    int? fontWeight,
    String? color,
    String? price,
  }) {
    return PriceTrackingConfig(
      elementXPath: elementXPath ?? this.elementXPath,
      cssSelectors: cssSelectors ?? this.cssSelectors,
      textSignature: textSignature ?? this.textSignature,
      positionHash: positionHash ?? this.positionHash,
      pricePattern: pricePattern ?? this.pricePattern,
      contextElements: contextElements ?? this.contextElements,
      originalPriceText: originalPriceText ?? this.originalPriceText,
      positionTop: positionTop ?? this.positionTop,
      positionLeft: positionLeft ?? this.positionLeft,
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
      color: color ?? this.color,
      price: price ?? this.price,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PriceTrackingConfig &&
            elementXPath == other.elementXPath &&
            listEquals(cssSelectors, other.cssSelectors) &&
            textSignature == other.textSignature &&
            positionHash == other.positionHash &&
            pricePattern == other.pricePattern &&
            mapEquals(contextElements, other.contextElements) &&
            originalPriceText == other.originalPriceText &&
            positionTop == other.positionTop &&
            positionLeft == other.positionLeft &&
            fontSize == other.fontSize &&
            fontWeight == other.fontWeight &&
            color == other.color &&
            price == other.price;
  }

  @override
  int get hashCode => Object.hash(
    elementXPath,
    Object.hashAll(cssSelectors),
    textSignature,
    positionHash,
    pricePattern,
    Object.hashAll(contextElements.entries.map((e) => '${e.key}=${e.value}')),
    originalPriceText,
    positionTop,
    positionLeft,
    fontSize,
    fontWeight,
    color,
    price,
  );
}
