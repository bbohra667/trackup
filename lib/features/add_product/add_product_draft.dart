import 'package:flutter/foundation.dart';

import '../../core/url/url_extractor.dart';

/// Draft parameters carried from [AddProductScreen] into [WebViewPickerScreen].
@immutable
class AddProductDraft {
  const AddProductDraft({
    required this.url,
    this.name = '',
    this.currencyCode = 'USD',
    this.targetPrice,
    this.notifyOnDecrease = true,
    this.notifyOnTargetHit = true,
    this.notifyOnIncrease = false,
    this.notifyOnSignificantChange = false,
    this.significantChangePercent = 5,
    this.existingProductId,
  });

  final String url;
  final String name;
  final String currencyCode;
  final double? targetPrice;
  final bool notifyOnDecrease;
  final bool notifyOnTargetHit;
  final bool notifyOnIncrease;
  final bool notifyOnSignificantChange;
  final int significantChangePercent;
  final int? existingProductId;
}

/// Normalizes and validates user-pasted product URLs.
abstract final class AddProductUrlHelper {
  static Uri? normalizeUri(String rawInput) =>
      UrlExtractor.normalizeUri(rawInput);

  static String? normalizeUrlString(String rawInput) =>
      normalizeUri(rawInput)?.toString();
}
