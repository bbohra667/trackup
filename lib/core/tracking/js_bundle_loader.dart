import 'package:flutter/services.dart';

import '../currency/supported_currencies.dart';
import 'price_tracking_config.dart';

/// Loads and composes the 9 clean-room JS scripts from `assets/js/`, injecting
/// runtime currency alternations, configs, coordinates, and execution budgets.
class JsBundleLoader {
  JsBundleLoader({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const String sharedPreambleAsset = 'assets/js/shared_preamble.js';
  static const String backgroundExtractorAsset =
      'assets/js/background_extractor.js';
  static const String pointPickAsset = 'assets/js/point_pick.js';
  static const String autoDetectorAsset = 'assets/js/auto_detector.js';
  static const String tapPickerAsset = 'assets/js/tap_picker.js';
  static const String priceHighlighterAsset = 'assets/js/price_highlighter.js';
  static const String popupDismisserAsset = 'assets/js/popup_dismisser.js';
  static const String imageExtractorAsset = 'assets/js/image_extractor.js';
  static const String readDetectedConfigsAsset =
      'assets/js/read_detected_configs.js';

  static const List<String> allAssetPaths = [
    sharedPreambleAsset,
    backgroundExtractorAsset,
    pointPickAsset,
    autoDetectorAsset,
    tapPickerAsset,
    priceHighlighterAsset,
    popupDismisserAsset,
    imageExtractorAsset,
    readDetectedConfigsAsset,
  ];

  final AssetBundle _bundle;
  final Map<String, String> _cache = {};

  Future<String> _loadRaw(String assetPath) async {
    return _cache[assetPath] ??= await _bundle.loadString(assetPath);
  }

  Future<String> _loadPreamble() async {
    final raw = await _loadRaw(sharedPreambleAsset);
    final alternation = SupportedCurrencies.buildCurrencyRegexAlternation();
    return raw.replaceAll('/*CURRENCY_RX*/', '/$alternation/');
  }

  Future<String> _wrapWithPreamble(String body) async {
    final preamble = await _loadPreamble();
    return '(function() {\n$preamble\n$body\n})();';
  }

  Future<String> buildBackgroundExtractorScript(
    PriceTrackingConfig config, {
    int jsBudgetMs = 20000,
  }) async {
    final body = (await _loadRaw(backgroundExtractorAsset))
        .replaceAll('/*CONFIG_JSON*/', config.toJsonString())
        .replaceAll(
          '/*JS_BUDGET_MS*/',
          jsBudgetMs.clamp(800, 45000).toString(),
        );
    return _wrapWithPreamble(body);
  }

  Future<String> buildPointPickScript({
    required double x,
    required double y,
  }) async {
    final body = (await _loadRaw(pointPickAsset))
        .replaceAll('/*POINT_X*/', x.toStringAsFixed(2))
        .replaceAll('/*POINT_Y*/', y.toStringAsFixed(2));
    return _wrapWithPreamble(body);
  }

  Future<String> buildAutoDetectorScript({
    PriceTrackingConfig? existingConfig,
  }) async {
    final cfgJson = existingConfig?.toJsonString() ?? 'null';
    final body = (await _loadRaw(autoDetectorAsset))
        .replaceAll('/*CONFIG_JSON*/', cfgJson);
    return _wrapWithPreamble(body);
  }

  Future<String> buildTapPickerScript() async {
    final body = await _loadRaw(tapPickerAsset);
    return _wrapWithPreamble(body);
  }

  Future<String> loadHighlighterScript() => _loadRaw(priceHighlighterAsset);
  Future<String> loadPopupDismisserScript() => _loadRaw(popupDismisserAsset);
  Future<String> loadImageExtractorScript() => _loadRaw(imageExtractorAsset);
  Future<String> buildMetadataExtractorScript() =>
      _wrapWithPreamble('return JSON.stringify(tuExtractPageMetadata());');
  Future<String> loadReadDetectedConfigsScript() =>
      _loadRaw(readDetectedConfigsAsset);
}
