import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/currency_detector.dart';
import '../../core/currency/price_cleaner.dart';
import '../../core/currency/supported_currencies.dart';
import '../../core/permissions/alarm_permission_helper.dart';
import '../../core/tracking/ad_blocker_service.dart';
import '../../core/tracking/price_tracking_config.dart';
import '../../core/tracking/screenshot_diff_service.dart';
import '../../core/tracking/tracking_types.dart';
import '../../core/tracking/visual_tracking_config.dart';
import '../../core/tracking/webview_config.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';
import '../../i18n/supported_languages.dart';
import '../add_product/add_product_draft.dart';
import '../shared/cadence_slider.dart';
import '../shared/currency_picker_sheet.dart';

/// Live Chromium/WebKit browser with tap-to-select price element capture,
/// automatic cookie popup dismissal, Desktop Mode toggle, and confirmation sheet.
class WebViewPickerScreen extends ConsumerStatefulWidget {
  const WebViewPickerScreen({
    super.key,
    required this.initialUrl,
    this.productId,
    this.draft,
    this.initialVisualMode = false,
  });

  final String initialUrl;
  final int? productId;
  final AddProductDraft? draft;
  final bool initialVisualMode;

  @override
  ConsumerState<WebViewPickerScreen> createState() =>
      _WebViewPickerScreenState();
}

class _WebViewPickerScreenState extends ConsumerState<WebViewPickerScreen> {
  InAppWebViewController? _controller;
  double _progress = 0.0;
  late String _currentUrl;
  String _lastInjectedUrl = '';
  String _pageTitle = '';
  String _extractedTitle = '';
  String _detectedPageCurrency = '';
  String _capturedImageUrl = '';
  List<String> _candidateImageUrls = const [];
  List<PriceTrackingConfig> _detectedConfigs = const [];
  bool _sheetOpen = false;
  bool _adBlockEnabled = true;
  int _blockedCount = 0;
  int _pendingBlockedHits = 0;
  bool _blockedUpdateScheduled = false;
  bool _visualMode = false;
  bool _useCropRegion = false;
  Rect _cropRectNorm = const Rect.fromLTWH(0.12, 0.2, 0.76, 0.42);
  bool _capturingVisual = false;

  @override
  void initState() {
    super.initState();
    _currentUrl = widget.initialUrl;
    _visualMode = widget.initialVisualMode;
    unawaited(_initAdBlocker());
  }

  Future<void> _initAdBlocker() async {
    await ref.read(adBlockerServiceProvider).ensureLoaded();
    final enabled = await ref.read(adBlockerEnabledProvider.future);
    if (!mounted) return;
    if (enabled != _adBlockEnabled) {
      setState(() => _adBlockEnabled = enabled);
      final controller = _controller;
      if (controller != null) {
        await controller.setSettings(
          settings: InAppWebViewSettings(
            contentBlockers: WebViewConfig.buildContentBlockers(
              enableAdBlock: enabled,
            ),
          ),
        );
      }
    }
  }

  Future<void> _toggleAdBlocker() async {
    final next = !_adBlockEnabled;
    setState(() {
      _adBlockEnabled = next;
      _blockedCount = 0;
      _pendingBlockedHits = 0;
    });
    final controller = _controller;
    if (controller != null) {
      await controller.setSettings(
        settings: InAppWebViewSettings(
          contentBlockers: WebViewConfig.buildContentBlockers(
            enableAdBlock: next,
          ),
        ),
      );
      await controller.reload();
    }
  }

  void _recordBlockedHit() {
    if (!mounted) return;
    _pendingBlockedHits++;
    if (_blockedUpdateScheduled) return;
    _blockedUpdateScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _blockedUpdateScheduled = false;
      if (!mounted || _pendingBlockedHits == 0) return;
      final delta = _pendingBlockedHits;
      _pendingBlockedHits = 0;
      setState(() => _blockedCount += delta);
    });
  }

  Future<void> _injectInteractiveScripts() async {
    final controller = _controller;
    if (controller == null) return;
    _lastInjectedUrl = _currentUrl;
    final loader = ref.read(jsBundleLoaderProvider);

    if (_adBlockEnabled) {
      try {
        await controller.injectCSSCode(source: AdBlockerService.cosmeticCss);
      } catch (_) {}
    }

    final dismisser = await loader.loadPopupDismisserScript();
    await controller.evaluateJavascript(source: dismisser);

    final metaScript = await loader.buildMetadataExtractorScript();
    final metaRaw = await controller.evaluateJavascript(source: metaScript);
    _parsePageMetadata(metaRaw);

    final detector = await loader.buildAutoDetectorScript();
    final detectedRaw = await controller.evaluateJavascript(source: detector);
    _parseDetectedConfigs(detectedRaw);

    final highlighter = await loader.loadHighlighterScript();
    await controller.evaluateJavascript(source: highlighter);

    final tapPicker = await loader.buildTapPickerScript();
    await controller.evaluateJavascript(source: tapPicker);

    await _captureProductImages();

    final capturedUrl = _currentUrl;
    for (final delayMs in const [750, 1800, 3000]) {
      Future<void>.delayed(Duration(milliseconds: delayMs), () {
        if (!mounted || _sheetOpen || _lastInjectedUrl != capturedUrl) return;
        _refreshDynamicExtraction();
      });
    }
  }

  Future<void> _captureProductImages() async {
    final controller = _controller;
    if (controller == null || !mounted) return;
    try {
      final loader = ref.read(jsBundleLoaderProvider);
      final imageScript = await loader.loadImageExtractorScript();
      final imgResult = await controller.evaluateJavascript(
        source: imageScript,
      );
      final rawList = await controller.evaluateJavascript(
        source: 'JSON.stringify(window.__trackupCandidateImages__ || [])',
      );
      final list = <String>[];
      void addValid(Object? candidate) {
        final s = (candidate ?? '').toString().trim();
        if ((s.startsWith('http://') || s.startsWith('https://')) &&
            !list.contains(s)) {
          list.add(s);
        }
      }

      if (rawList != null) {
        final decoded = rawList is String ? jsonDecode(rawList) : rawList;
        if (decoded is List) {
          for (final item in decoded) {
            addValid(item);
          }
        }
      }
      addValid(imgResult);
      addValid(_capturedImageUrl);

      if (!mounted) return;
      setState(() {
        _candidateImageUrls = list;
        if (list.isNotEmpty) {
          _capturedImageUrl = list.first;
        }
      });
    } catch (_) {}
  }

  Future<void> _refreshDynamicExtraction() async {
    final controller = _controller;
    if (controller == null || !mounted || _sheetOpen) return;
    try {
      final loader = ref.read(jsBundleLoaderProvider);
      final metaScript = await loader.buildMetadataExtractorScript();
      final metaRaw = await controller.evaluateJavascript(source: metaScript);
      _parsePageMetadata(metaRaw);

      final detector = await loader.buildAutoDetectorScript();
      final detectedRaw = await controller.evaluateJavascript(source: detector);
      _parseDetectedConfigs(detectedRaw);

      final highlighter = await loader.loadHighlighterScript();
      await controller.evaluateJavascript(source: highlighter);

      await _captureProductImages();
    } catch (_) {}
  }

  void _parsePageMetadata(Object? raw) {
    if (raw == null || !mounted) return;
    try {
      final decoded = raw is String ? jsonDecode(raw) : raw;
      if (decoded is Map) {
        final title = (decoded['title'] ?? '').toString().trim();
        final imageUrl = (decoded['imageUrl'] ?? '').toString().trim();
        final currencyCode = (decoded['currencyCode'] ?? '').toString().trim();
        setState(() {
          if (title.isNotEmpty) _extractedTitle = title;
          if (imageUrl.startsWith('http')) {
            if (_capturedImageUrl.isEmpty) _capturedImageUrl = imageUrl;
            if (!_candidateImageUrls.contains(imageUrl)) {
              _candidateImageUrls = <String>[..._candidateImageUrls, imageUrl];
            }
          }
          if (currencyCode.isNotEmpty) _detectedPageCurrency = currencyCode;
        });
      }
    } catch (_) {}
  }

  void _parseDetectedConfigs(Object? raw) {
    if (raw == null) return;
    try {
      final decoded = raw is String ? jsonDecode(raw) : raw;
      if (decoded is List) {
        final configs =
            decoded
                .whereType<Map>()
                .map(
                  (m) => PriceTrackingConfig.fromJson(
                    m.map((k, v) => MapEntry(k.toString(), v)),
                  ),
                )
                .where((c) => c.isValid)
                .toList()
              ..sort((a, b) => _confidenceFor(b).compareTo(_confidenceFor(a)));
        if (mounted) {
          setState(() => _detectedConfigs = configs);
        }
      }
    } catch (_) {}
  }

  int _confidenceFor(PriceTrackingConfig cfg) {
    final raw = cfg.contextElements['confidence']?.toString();
    final parsed = double.tryParse(raw ?? '');
    return parsed?.round().clamp(0, 100) ?? 70;
  }

  String _resolveCurrencyForConfig(
    PriceTrackingConfig cfg,
    String fallbackCurrency,
  ) {
    final explicit = cfg.contextElements['currencyCode']?.toString();
    return CurrencyDetector.detect(
      explicitCode: (explicit != null && explicit.isNotEmpty)
          ? explicit
          : (_detectedPageCurrency.isNotEmpty ? _detectedPageCurrency : null),
      rawText: cfg.originalPriceText ?? cfg.price,
      pageUrl: _currentUrl,
      fallbackCode: fallbackCurrency,
    );
  }

  String _displayPriceFor(PriceTrackingConfig cfg, String fallbackCurrency) {
    final parsed = PriceCleaner.parsePrice(
      cfg.price ?? cfg.originalPriceText ?? '',
    );
    if (parsed == null) {
      return cfg.price ?? 'Pick';
    }
    final currency = _resolveCurrencyForConfig(cfg, fallbackCurrency);
    return SupportedCurrencies.formatPrice(parsed, currency);
  }

  Future<void> _showCandidatesSheet(String fallbackCurrency) async {
    if (_detectedConfigs.isEmpty || !mounted) return;
    final selected = await showModalBottomSheet<PriceTrackingConfig>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        final colorScheme = Theme.of(context).colorScheme;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Detected Prices (${_detectedConfigs.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Sorted by match confidence. Choose the actual product price.',
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: _detectedConfigs.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final cfg = _detectedConfigs[index];
                      final conf = _confidenceFor(cfg);
                      final formatted = _displayPriceFor(cfg, fallbackCurrency);
                      final selectorLabel = cfg.cssSelectors.isNotEmpty
                          ? cfg.cssSelectors.first
                          : (cfg.elementXPath ?? 'Page element');
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: index == 0
                                ? colorScheme.primaryContainer
                                : colorScheme.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '$conf%',
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  color: index == 0
                                      ? colorScheme.onPrimaryContainer
                                      : colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ),
                        title: Text(
                          formatted,
                          style: context.expressiveText.priceMedium,
                        ),
                        subtitle: Text(
                          selectorLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.of(context).pop(cfg),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (selected != null && mounted) {
      final parsed = PriceCleaner.parsePrice(
        selected.price ?? selected.originalPriceText ?? '',
      );
      if (parsed != null) {
        await _showConfirmSheet(selected, parsed);
      }
    }
  }

  Future<void> _dismissPopupsOnly() async {
    final controller = _controller;
    if (controller == null) return;
    final loader = ref.read(jsBundleLoaderProvider);
    final dismisser = await loader.loadPopupDismisserScript();
    await controller.evaluateJavascript(source: dismisser);
  }

  Future<void> _toggleDesktopMode(bool currentDesktop) async {
    final nextDesktop = !currentDesktop;
    await ref
        .read(userPreferencesProvider.notifier)
        .setUseDesktopMode(nextDesktop);

    final controller = _controller;
    if (controller != null) {
      await controller.setSettings(
        settings: InAppWebViewSettings(
          userAgent: WebViewConfig.userAgentFor(desktopMode: nextDesktop),
        ),
      );
      await controller.reload();
    }
  }

  Future<void> _handleCapturedConfig(Object? rawPayload) async {
    if (_visualMode || _sheetOpen || !mounted) return;
    final jsonString = rawPayload?.toString();
    final config = PriceTrackingConfig.tryParseJsonString(jsonString);
    if (config == null || !config.isValid) return;

    final parsedPrice = PriceCleaner.parsePrice(
      config.price ?? config.originalPriceText ?? '',
    );
    if (parsedPrice == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not read a valid price from that element. Try tapping closer to the digits.',
          ),
        ),
      );
      return;
    }

    await _showConfirmSheet(config, parsedPrice);
  }

  Future<void> _showConfirmSheet(
    PriceTrackingConfig config,
    double initialPrice,
  ) async {
    if (_sheetOpen || !mounted) return;
    _sheetOpen = true;

    final elementTitle = (config.contextElements['productTitle'] ?? '')
        .toString()
        .trim();
    if (elementTitle.isEmpty && _controller != null) {
      try {
        final loader = ref.read(jsBundleLoaderProvider);
        final metaScript = await loader.buildMetadataExtractorScript();
        final metaRaw = await _controller!.evaluateJavascript(
          source: metaScript,
        );
        _parsePageMetadata(metaRaw);
      } catch (_) {}
      if (!mounted) {
        _sheetOpen = false;
        return;
      }
    }

    if (_candidateImageUrls.isEmpty && _controller != null) {
      await _captureProductImages();
      if (!mounted) {
        _sheetOpen = false;
        return;
      }
    }

    final draft = widget.draft;
    final prefs =
        ref.read(userPreferencesProvider).value ?? const UserPreferences();
    final defaultTitle = (draft?.name.isNotEmpty ?? false)
        ? draft!.name
        : (elementTitle.isNotEmpty
              ? elementTitle
              : (_extractedTitle.isNotEmpty
                    ? _extractedTitle
                    : (_pageTitle.isNotEmpty
                          ? _pageTitle
                          : (Uri.tryParse(_currentUrl)?.host ??
                                'Tracked Item'))));
    final currencyCode = _resolveCurrencyForConfig(
      config,
      draft?.currencyCode ?? prefs.currencyCode,
    );

    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _ConfirmCapturedPriceSheet(
        url: _currentUrl,
        defaultName: defaultTitle,
        currencyCode: currencyCode,
        capturedPrice: initialPrice,
        config: config,
        imageUrl: _capturedImageUrl,
        candidateImages: _candidateImageUrls,
        productId: widget.productId,
        draft: draft,
      ),
    );
    _sheetOpen = false;

    if ((confirmed ?? false) && mounted) {
      context.go(AppRoutes.home);
    }
  }

  Future<void> _captureVisualAndConfirm() async {
    final controller = _controller;
    if (controller == null || _capturingVisual || _sheetOpen) return;
    setState(() => _capturingVisual = true);
    try {
      var scrollX = 0;
      var scrollY = 0;
      var viewportWidth = 1080;
      var viewportHeight = 1920;
      try {
        final rawMetrics = await controller.evaluateJavascript(
          source: 'JSON.stringify({x: Math.round(window.scrollX || 0), y: Math.round(window.scrollY || 0), w: Math.round((window.innerWidth || 360) * (window.devicePixelRatio || 1)), h: Math.round((window.innerHeight || 640) * (window.devicePixelRatio || 1))})',
        );
        if (rawMetrics is String && rawMetrics.isNotEmpty) {
          final decoded = jsonDecode(rawMetrics);
          if (decoded is Map) {
            scrollX = (decoded['x'] as num?)?.round() ?? 0;
            scrollY = (decoded['y'] as num?)?.round() ?? 0;
            viewportWidth = ((decoded['w'] as num?)?.round() ?? 1080).clamp(
              360,
              1440,
            );
            viewportHeight = ((decoded['h'] as num?)?.round() ?? 1920).clamp(
              480,
              2800,
            );
          }
        }
      } catch (_) {}

      final rawShot = await controller.takeScreenshot();
      if (rawShot == null || rawShot.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(tr(context).visual.captureFailed)),
          );
        }
        return;
      }

      final pngBytes = _useCropRegion
          ? await ScreenshotDiffService.cropPngNormalized(
              rawShot,
              left: _cropRectNorm.left,
              top: _cropRectNorm.top,
              width: _cropRectNorm.width,
              height: _cropRectNorm.height,
            )
          : rawShot;

      final visualConfig = VisualTrackingConfig(
        scrollX: scrollX,
        scrollY: scrollY,
        viewportWidth: viewportWidth,
        viewportHeight: viewportHeight,
        cropLeft: _useCropRegion ? _cropRectNorm.left : null,
        cropTop: _useCropRegion ? _cropRectNorm.top : null,
        cropWidth: _useCropRegion ? _cropRectNorm.width : null,
        cropHeight: _useCropRegion ? _cropRectNorm.height : null,
      );

      if (!mounted) return;
      final defaultTitle = (widget.draft?.name.isNotEmpty ?? false)
          ? widget.draft!.name
          : (_extractedTitle.isNotEmpty
                ? _extractedTitle
                : (_pageTitle.isNotEmpty
                      ? _pageTitle
                      : (Uri.tryParse(_currentUrl)?.host ?? 'Visual Watch')));

      _sheetOpen = true;
      final confirmed = await showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (_) => _ConfirmVisualTrackSheet(
          url: _currentUrl,
          defaultName: defaultTitle,
          snapshotBytes: pngBytes,
          visualConfig: visualConfig,
          productId: widget.productId,
        ),
      );
      _sheetOpen = false;
      if ((confirmed ?? false) && mounted) {
        context.go(AppRoutes.home);
      }
    } finally {
      if (mounted) {
        setState(() => _capturingVisual = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final prefs =
        ref.watch(userPreferencesProvider).value ?? const UserPreferences();
    final desktopMode = prefs.useDesktopMode;
    final host = Uri.tryParse(_currentUrl)?.host ?? _currentUrl;
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            const Icon(Icons.lock_outline_rounded, size: 16),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                host,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: _adBlockEnabled
                ? 'Ad Blocker On ($_blockedCount blocked) — Tap to pause'
                : 'Ad Blocker Off — Tap to enable',
            onPressed: _toggleAdBlocker,
            icon: Badge(
              isLabelVisible: _adBlockEnabled && _blockedCount > 0,
              label: Text('$_blockedCount'),
              child: Icon(
                _adBlockEnabled ? Icons.shield_rounded : Icons.shield_outlined,
              ),
            ),
          ),
          IconButton(
            tooltip: desktopMode ? 'Switch to Mobile View' : 'Desktop Mode',
            onPressed: () => _toggleDesktopMode(desktopMode),
            icon: Icon(
              desktopMode
                  ? Icons.desktop_windows_rounded
                  : Icons.phone_android_rounded,
            ),
          ),
          IconButton(
            tooltip: 'Reload Page',
            onPressed: () => _controller?.reload(),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
        bottom: _progress < 1.0
            ? PreferredSize(
                preferredSize: const Size.fromHeight(3),
                child: LinearProgressIndicator(value: _progress),
              )
            : null,
      ),
      body: Stack(
        children: [
          InAppWebView(
            initialUrlRequest: URLRequest(
              url: WebUri(widget.initialUrl),
              headers: WebViewConfig.navHeaders,
            ),
            initialSettings: InAppWebViewSettings(
              javaScriptEnabled: true,
              domStorageEnabled: true,
              userAgent: WebViewConfig.userAgentFor(desktopMode: desktopMode),
              contentBlockers: WebViewConfig.buildContentBlockers(
                enableAdBlock: _adBlockEnabled,
              ),
            ),
            shouldInterceptRequest: (controller, request) async {
              if (!_adBlockEnabled) return null;
              final url = request.url;
              if (ref
                  .read(adBlockerServiceProvider)
                  .shouldBlockUri(
                    url,
                    pageHost: Uri.tryParse(_currentUrl)?.host,
                    enabled: _adBlockEnabled,
                  )) {
                _recordBlockedHit();
                return WebResourceResponse(
                  contentType: 'text/plain',
                  data: Uint8List(0),
                  statusCode: 204,
                  reasonPhrase: 'No Content',
                );
              }
              return null;
            },
            shouldOverrideUrlLoading: (controller, navigationAction) async {
              final url = navigationAction.request.url;
              if (_adBlockEnabled &&
                  url != null &&
                  ref
                      .read(adBlockerServiceProvider)
                      .shouldBlockUri(
                        url,
                        pageHost: Uri.tryParse(_currentUrl)?.host,
                        enabled: _adBlockEnabled,
                      )) {
                _recordBlockedHit();
                return NavigationActionPolicy.CANCEL;
              }
              return NavigationActionPolicy.ALLOW;
            },
            onCreateWindow: (controller, createWindowAction) async {
              final url = createWindowAction.request.url;
              if (_adBlockEnabled &&
                  (url == null ||
                      ref
                          .read(adBlockerServiceProvider)
                          .shouldBlockUri(
                            url,
                            pageHost: Uri.tryParse(_currentUrl)?.host,
                            enabled: true,
                          ))) {
                _recordBlockedHit();
                return false;
              }
              if (url != null) {
                await controller.loadUrl(
                  urlRequest: createWindowAction.request,
                );
              }
              return false;
            },
            onLoadStart: (controller, url) {
              _pendingBlockedHits = 0;
              if (mounted) {
                setState(() => _blockedCount = 0);
              }
            },
            onWebViewCreated: (controller) {
              _controller = controller;
              controller.addJavaScriptHandler(
                handlerName: 'onPriceSelected',
                callback: (args) {
                  if (args.isNotEmpty) {
                    _handleCapturedConfig(args.first);
                  }
                },
              );
            },
            onProgressChanged: (_, progress) {
              if (mounted) setState(() => _progress = progress / 100.0);
            },
            onLoadStop: (controller, url) async {
              final nextUrl = url?.toString() ?? _currentUrl;
              final title = await controller.getTitle();
              if (mounted) {
                setState(() {
                  if (nextUrl != _currentUrl) {
                    _extractedTitle = '';
                  }
                  _currentUrl = nextUrl;
                  _pageTitle = title?.trim() ?? '';
                });
              }
              await _injectInteractiveScripts();
            },
            onUpdateVisitedHistory: (controller, url, isReload) async {
              final nextUrl = url?.toString();
              if (!mounted ||
                  _sheetOpen ||
                  nextUrl == null ||
                  nextUrl.isEmpty ||
                  nextUrl == _lastInjectedUrl) {
                return;
              }
              setState(() {
                _currentUrl = nextUrl;
                _extractedTitle = '';
              });
              await Future<void>.delayed(const Duration(milliseconds: 250));
              if (!mounted ||
                  _sheetOpen ||
                  _currentUrl != nextUrl ||
                  _lastInjectedUrl == nextUrl) {
                return;
              }
              final title = await controller.getTitle();
              if (mounted && title != null) {
                setState(() => _pageTitle = title.trim());
              }
              await _injectInteractiveScripts();
            },
          ),
          if (_visualMode && _useCropRegion)
            Positioned.fill(
              child: _VisualCropOverlay(
                normalizedRect: _cropRectNorm,
                onChanged: (next) => setState(() => _cropRectNorm = next),
              ),
            ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: SafeArea(
              child: Card(
                shape: TrackUpMotion.heroCardShape(
                  borderColor: Theme.of(context).colorScheme.outline,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<bool>(
                          segments: [
                            ButtonSegment(
                              value: false,
                              icon: const Icon(
                                Icons.attach_money_rounded,
                                size: 16,
                              ),
                              label: Text(tr(context).visual.pickPrice),
                            ),
                            ButtonSegment(
                              value: true,
                              icon: const Icon(
                                Icons.screenshot_rounded,
                                size: 16,
                              ),
                              label: Text(tr(context).visual.trackVisual),
                            ),
                          ],
                          selected: {_visualMode},
                          onSelectionChanged: (selection) =>
                              setState(() => _visualMode = selection.first),
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (_visualMode) ...[
                        Text(
                          _useCropRegion
                              ? tr(context).visual.cropHint
                              : tr(context).visual.scrollHint,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            ChoiceChip(
                              label: Text(tr(context).visual.fullView),
                              selected: !_useCropRegion,
                              onSelected: (_) =>
                                  setState(() => _useCropRegion = false),
                            ),
                            ChoiceChip(
                              label: Text(tr(context).visual.cropRegion),
                              selected: _useCropRegion,
                              onSelected: (_) =>
                                  setState(() => _useCropRegion = true),
                            ),
                            FilledButton.icon(
                              onPressed: _capturingVisual
                                  ? null
                                  : _captureVisualAndConfirm,
                              icon: _capturingVisual
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(
                                      Icons.camera_alt_outlined,
                                      size: 18,
                                    ),
                              label: Text(
                                _capturingVisual
                                    ? tr(context).visual.capturing
                                    : tr(context).visual.captureAndTrack,
                              ),
                            ),
                          ],
                        ),
                      ] else ...[
                        Text(
                          _detectedConfigs.isEmpty
                              ? 'Tap the product price on the page to lock it in.'
                              : 'Detected ${_detectedConfigs.length} candidate prices — tap one on the page or use Auto-Pick.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            ActionChip(
                              avatar: const Icon(
                                Icons.layers_clear_rounded,
                                size: 16,
                              ),
                              label: const Text('Dismiss Popups'),
                              onPressed: _dismissPopupsOnly,
                            ),
                            if (_detectedConfigs.isNotEmpty)
                              FilledButton.tonalIcon(
                                style: FilledButton.styleFrom(
                                  backgroundColor: accent.softContainerFor(
                                    brightness,
                                  ),
                                  foregroundColor: accent.foregroundFor(
                                    brightness,
                                  ),
                                ),
                                onPressed: () {
                                  final best = _detectedConfigs.first;
                                  final price = PriceCleaner.parsePrice(
                                    best.price ?? best.originalPriceText ?? '',
                                  );
                                  if (price != null) {
                                    _showConfirmSheet(best, price);
                                  }
                                },
                                icon: const Icon(
                                  Icons.auto_awesome_rounded,
                                  size: 18,
                                ),
                                label: Text(
                                  'Auto-Pick ${_displayPriceFor(_detectedConfigs.first, prefs.currencyCode)}',
                                ),
                              ),
                            if (_detectedConfigs.length > 1)
                              ActionChip(
                                avatar: const Icon(
                                  Icons.format_list_numbered_rounded,
                                  size: 16,
                                ),
                                label: Text(
                                  'All Prices (${_detectedConfigs.length})',
                                ),
                                onPressed: () =>
                                    _showCandidatesSheet(prefs.currencyCode),
                              ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConfirmCapturedPriceSheet extends ConsumerStatefulWidget {
  const _ConfirmCapturedPriceSheet({
    required this.url,
    required this.defaultName,
    required this.currencyCode,
    required this.capturedPrice,
    required this.config,
    required this.imageUrl,
    this.candidateImages = const [],
    this.productId,
    this.draft,
  });

  final String url;
  final String defaultName;
  final String currencyCode;
  final double capturedPrice;
  final PriceTrackingConfig config;
  final String imageUrl;
  final List<String> candidateImages;
  final int? productId;
  final AddProductDraft? draft;

  @override
  ConsumerState<_ConfirmCapturedPriceSheet> createState() =>
      _ConfirmCapturedPriceSheetState();
}

class _ConfirmCapturedPriceSheetState
    extends ConsumerState<_ConfirmCapturedPriceSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _targetPriceController;
  late String _currencyCode;
  late String _selectedImageUrl;
  int _customCadenceMinutes = 60;
  bool _notifyOnDecrease = true;
  bool _notifyOnIncrease = false;
  bool _notifyOnTargetHit = true;
  bool _notifyOnSignificantChange = false;
  int _significantChangePercent = 5;
  bool _isHighPriority = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.defaultName);
    _currencyCode = widget.currencyCode;
    _selectedImageUrl = widget.imageUrl;

    final draft = widget.draft;
    final prefs =
        ref.read(userPreferencesProvider).value ?? const UserPreferences();
    _customCadenceMinutes = widget.productId != null
        ? (prefs.customIntervalFor(widget.productId!) ?? 60)
        : 60;

    _notifyOnDecrease = draft?.notifyOnDecrease ?? prefs.notifyOnDecrease;
    _notifyOnIncrease = draft?.notifyOnIncrease ?? prefs.notifyOnIncrease;
    _notifyOnTargetHit =
        draft?.targetPrice != null ||
        (draft?.notifyOnTargetHit ?? prefs.notifyOnTargetHit);
    _notifyOnSignificantChange =
        draft?.notifyOnSignificantChange ?? prefs.notifyOnSignificantChange;
    _significantChangePercent =
        draft?.significantChangePercent ?? prefs.significantChangePercent;
    _targetPriceController = TextEditingController(
      text: draft?.targetPrice != null ? draft!.targetPrice!.toString() : '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetPriceController.dispose();
    super.dispose();
  }

  Future<void> _pickCurrency() async {
    final selected = await showCurrencyPickerSheet(
      context,
      selectedCode: _currencyCode,
    );
    if (selected != null && mounted) {
      setState(() => _currencyCode = selected);
    }
  }

  Future<void> _pickImage() async {
    final candidates = <String>[
      if (_selectedImageUrl.isNotEmpty) _selectedImageUrl,
      ...widget.candidateImages.where((u) => u != _selectedImageUrl),
    ];
    final customController = TextEditingController(text: _selectedImageUrl);
    final chosen = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetCtx) {
        final colorScheme = Theme.of(sheetCtx).colorScheme;
        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              16 + MediaQuery.viewInsetsOf(sheetCtx).bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Choose Product Image',
                  style: Theme.of(sheetCtx).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  candidates.isNotEmpty
                      ? 'Tap a detected image or paste any custom image URL.'
                      : 'No images were auto-detected. Paste a custom image URL below.',
                  style: Theme.of(sheetCtx).textTheme.bodySmall
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
                if (candidates.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 92,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: candidates.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (_, index) {
                        final candidateUrl = candidates[index];
                        final isSelected = candidateUrl == _selectedImageUrl;
                        return InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => Navigator.of(sheetCtx).pop(candidateUrl),
                          child: Container(
                            width: 92,
                            height: 92,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? colorScheme.primary
                                    : colorScheme.outlineVariant,
                                width: isSelected ? 2.5 : 1,
                              ),
                              color: colorScheme.surfaceContainerHighest,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                candidateUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) =>
                                    const Icon(Icons.broken_image_outlined),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                TextField(
                  controller: customController,
                  decoration: const InputDecoration(
                    labelText: 'Custom Image URL',
                    hintText: 'https://...',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.url,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (_selectedImageUrl.isNotEmpty)
                      TextButton.icon(
                        onPressed: () => Navigator.of(sheetCtx).pop(''),
                        icon: const Icon(Icons.hide_image_outlined, size: 18),
                        label: const Text('Remove'),
                      ),
                    const Spacer(),
                    FilledButton(
                      onPressed: () {
                        final raw = customController.text.trim();
                        if (raw.isEmpty) {
                          Navigator.of(sheetCtx).pop('');
                          return;
                        }
                        final uri = Uri.tryParse(raw);
                        if (uri != null &&
                            (uri.isScheme('http') || uri.isScheme('https'))) {
                          Navigator.of(sheetCtx).pop(raw);
                        }
                      },
                      child: const Text('Use URL'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
    customController.dispose();
    if (chosen != null && mounted) {
      setState(() => _selectedImageUrl = chosen);
    }
  }

  Future<void> _saveProduct() async {
    if (_saving) return;
    setState(() => _saving = true);

    final db = ref.read(appDatabaseProvider);
    final name = _nameController.text.trim().isEmpty
        ? widget.defaultName
        : _nameController.text.trim();
    final now = DateTime.now().millisecondsSinceEpoch;
    final parsedTarget = _notifyOnTargetHit
        ? double.tryParse(_targetPriceController.text.trim())
        : null;
    final effectiveTarget = (parsedTarget != null && parsedTarget > 0)
        ? parsedTarget
        : null;
    final effectiveIntervalMinutes = _customCadenceMinutes;
    final nextCheckAt = now + effectiveIntervalMinutes * 60 * 1000;

    if (widget.productId != null) {
      await db.updateProductExtractionConfig(
        productId: widget.productId!,
        config: widget.config,
        updatedPrice: widget.capturedPrice,
        currency: _currencyCode,
        imageUrl: _selectedImageUrl.isNotEmpty ? _selectedImageUrl : null,
      );
      await ref
          .read(userPreferencesProvider.notifier)
          .setPerProductCustomInterval(
            productId: widget.productId!,
            minutes: _customCadenceMinutes,
          );
      await db.scheduleNextCheck(widget.productId!, nextCheckAt);
    } else {
      final productId = await db.createProductWithInitialHistory(
        initialPrice: widget.capturedPrice,
        product: ProductsCompanion.insert(
          name: name,
          url: widget.url,
          currency: Value(_currencyCode),
          currentPrice: widget.capturedPrice,
          targetPrice: Value(effectiveTarget),
          lastChecked: Value(now),
          nextCheckAt: Value(nextCheckAt),
          notifyOnDecrease: Value(_notifyOnDecrease),
          notifyOnIncrease: Value(_notifyOnIncrease),
          notifyOnSignificantChange: Value(_notifyOnSignificantChange),
          significantChangePercent: Value(_significantChangePercent),
          notifyOnTargetHit: Value(_notifyOnTargetHit),
          isHighPriority: Value(_isHighPriority),
          createdAt: now,
          priceExtractionConfigJson: Value(widget.config.toJsonString()),
          imageUrl: Value(_selectedImageUrl.isEmpty ? null : _selectedImageUrl),
        ),
      );
      final prefsNotifier = ref.read(userPreferencesProvider.notifier);
      await prefsNotifier.setPerProductCustomInterval(
        productId: productId,
        minutes: _customCadenceMinutes,
      );
      await prefsNotifier.setCurrencyCode(_currencyCode);
      await db.ensureAndAttachDomainTag(productId: productId, url: widget.url);
    }

    await ref.read(reconcileBackgroundScheduleProvider)();

    if (mounted) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final colorScheme = Theme.of(context).colorScheme;
    final formatted = SupportedCurrencies.formatPrice(
      widget.capturedPrice,
      _currencyCode,
    );

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Tooltip(
                  message: 'Choose product image',
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: _pickImage,
                    child: Stack(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: colorScheme.outlineVariant,
                            ),
                          ),
                          child: _selectedImageUrl.isNotEmpty
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(11),
                                  child: Image.network(
                                    _selectedImageUrl,
                                    width: 56,
                                    height: 56,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, _, _) => const Icon(
                                      Icons.add_photo_alternate_outlined,
                                    ),
                                  ),
                                )
                              : const Icon(Icons.add_photo_alternate_outlined),
                        ),
                        Positioned(
                          right: 2,
                          bottom: 2,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.edit_rounded,
                              size: 11,
                              color: colorScheme.onPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: accent.softContainerFor(brightness),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    formatted,
                    style: context.expressiveText.priceLarge.copyWith(
                      color: accent.foregroundFor(brightness),
                    ),
                  ),
                ),
                const Spacer(),
                ActionChip(
                  avatar: const Icon(Icons.currency_exchange_rounded, size: 16),
                  label: Text(_currencyCode),
                  onPressed: _pickCurrency,
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Product Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            CadenceSlider(
              title: 'Check Frequency',
              minutes: _customCadenceMinutes,
              onChanged: (val) => setState(() => _customCadenceMinutes = val),
            ),
            if (widget.productId == null) ...[
              const Divider(height: 24),
              Text(
                'Notification Preferences',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Price Drops'),
                subtitle: const Text('Alert when price goes below current'),
                value: _notifyOnDecrease,
                onChanged: (val) => setState(() => _notifyOnDecrease = val),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Price Increases'),
                subtitle: const Text(
                  'Alert if the product gets more expensive',
                ),
                value: _notifyOnIncrease,
                onChanged: (val) => setState(() => _notifyOnIncrease = val),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Target Price Reached'),
                subtitle: const Text('Alert when price reaches your goal'),
                value: _notifyOnTargetHit,
                onChanged: (val) => setState(() => _notifyOnTargetHit = val),
              ),
              if (_notifyOnTargetHit) ...[
                const SizedBox(height: 6),
                TextField(
                  controller: _targetPriceController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Target Price ($_currencyCode)',
                    hintText:
                        'e.g. ${(widget.capturedPrice * 0.85).toStringAsFixed(0)}',
                    prefixText:
                        '${SupportedCurrencies.byCode(_currencyCode).symbol} ',
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
              ],
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Significant Price Change'),
                subtitle: Text(
                  'Alert on swings of $_significantChangePercent% or more',
                ),
                value: _notifyOnSignificantChange,
                onChanged: (val) =>
                    setState(() => _notifyOnSignificantChange = val),
              ),
              if (_notifyOnSignificantChange)
                Slider(
                  min: 5,
                  max: 50,
                  divisions: 9,
                  label: '$_significantChangePercent%',
                  value: _significantChangePercent.toDouble().clamp(5, 50),
                  onChanged: (val) =>
                      setState(() => _significantChangePercent = val.round()),
                ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(Icons.alarm_on_rounded),
                title: Text(tr(context).alarm.title),
                subtitle: Text(tr(context).alarm.subtitleDefault),
                value: _isHighPriority,
                onChanged: (val) async {
                  setState(() => _isHighPriority = val);
                  if (val) {
                    await AlarmPermissionHelper.ensureAlarmPermissionOnEnable(
                      context,
                    );
                  }
                },
              ),
            ],
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _saving ? null : _saveProduct,
              icon: const Icon(Icons.check_rounded),
              label: Text(_saving ? 'Saving...' : 'Save & Start Tracking'),
            ),
          ],
        ),
      ),
    );
  }
}

class _VisualCropOverlay extends StatelessWidget {
  const _VisualCropOverlay({
    required this.normalizedRect,
    required this.onChanged,
  });

  final Rect normalizedRect;
  final ValueChanged<Rect> onChanged;

  static const double _minFraction = 0.12;
  static const double _handleSize = 26;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        final left = normalizedRect.left * w;
        final top = normalizedRect.top * h;
        final boxW = normalizedRect.width * w;
        final boxH = normalizedRect.height * h;

        void emit(Rect next) {
          final clampedW = next.width.clamp(_minFraction, 1.0);
          final clampedH = next.height.clamp(_minFraction, 1.0);
          final clampedL = next.left.clamp(0.0, 1.0 - clampedW);
          final clampedT = next.top.clamp(0.0, 1.0 - clampedH);
          onChanged(Rect.fromLTWH(clampedL, clampedT, clampedW, clampedH));
        }

        Widget cornerHandle({
          required double x,
          required double y,
          required void Function(DragUpdateDetails) onPan,
        }) {
          return Positioned(
            left: x - _handleSize / 2,
            top: y - _handleSize / 2,
            child: GestureDetector(
              onPanUpdate: onPan,
              child: Container(
                width: _handleSize,
                height: _handleSize,
                decoration: BoxDecoration(
                  color: primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.5),
                ),
              ),
            ),
          );
        }

        return Stack(
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    Colors.black.withValues(alpha: 0.35),
                    BlendMode.srcOut,
                  ),
                  child: Stack(
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          color: Colors.black,
                          backgroundBlendMode: BlendMode.dstOut,
                        ),
                      ),
                      Positioned(
                        left: left,
                        top: top,
                        width: boxW,
                        height: boxH,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: left,
              top: top,
              width: boxW,
              height: boxH,
              child: GestureDetector(
                onPanUpdate: (details) {
                  emit(
                    normalizedRect.shift(
                      Offset(details.delta.dx / w, details.delta.dy / h),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: primary, width: 2.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            cornerHandle(
              x: left,
              y: top,
              onPan: (d) {
                final dl = d.delta.dx / w;
                final dt = d.delta.dy / h;
                emit(
                  Rect.fromLTRB(
                    normalizedRect.left + dl,
                    normalizedRect.top + dt,
                    normalizedRect.right,
                    normalizedRect.bottom,
                  ),
                );
              },
            ),
            cornerHandle(
              x: left + boxW,
              y: top,
              onPan: (d) {
                final dr = d.delta.dx / w;
                final dt = d.delta.dy / h;
                emit(
                  Rect.fromLTRB(
                    normalizedRect.left,
                    normalizedRect.top + dt,
                    normalizedRect.right + dr,
                    normalizedRect.bottom,
                  ),
                );
              },
            ),
            cornerHandle(
              x: left,
              y: top + boxH,
              onPan: (d) {
                final dl = d.delta.dx / w;
                final db = d.delta.dy / h;
                emit(
                  Rect.fromLTRB(
                    normalizedRect.left + dl,
                    normalizedRect.top,
                    normalizedRect.right,
                    normalizedRect.bottom + db,
                  ),
                );
              },
            ),
            cornerHandle(
              x: left + boxW,
              y: top + boxH,
              onPan: (d) {
                final dr = d.delta.dx / w;
                final db = d.delta.dy / h;
                emit(
                  Rect.fromLTRB(
                    normalizedRect.left,
                    normalizedRect.top,
                    normalizedRect.right + dr,
                    normalizedRect.bottom + db,
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _ConfirmVisualTrackSheet extends ConsumerStatefulWidget {
  const _ConfirmVisualTrackSheet({
    required this.url,
    required this.defaultName,
    required this.snapshotBytes,
    required this.visualConfig,
    this.productId,
  });

  final String url;
  final String defaultName;
  final Uint8List snapshotBytes;
  final VisualTrackingConfig visualConfig;
  final int? productId;

  @override
  ConsumerState<_ConfirmVisualTrackSheet> createState() =>
      _ConfirmVisualTrackSheetState();
}

class _ConfirmVisualTrackSheetState
    extends ConsumerState<_ConfirmVisualTrackSheet> {
  late final TextEditingController _nameController;
  int _cadenceMinutes = 60;
  int _diffThreshold = 5;
  bool _isHighPriority = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.defaultName);
    final prefs =
        ref.read(userPreferencesProvider).value ?? const UserPreferences();
    if (widget.productId != null) {
      _cadenceMinutes = prefs.customIntervalFor(widget.productId!) ?? 60;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveVisualWatch() async {
    if (_saving) return;
    setState(() => _saving = true);

    final db = ref.read(appDatabaseProvider);
    final screenshotStore = ScreenshotStore();
    final now = DateTime.now().millisecondsSinceEpoch;
    final nextCheckAt = now + _cadenceMinutes * 60 * 1000;
    final name = _nameController.text.trim().isEmpty
        ? widget.defaultName
        : _nameController.text.trim();

    if (widget.productId != null) {
      final latestPath = await screenshotStore.saveInitialBaseline(
        widget.productId!,
        widget.snapshotBytes,
      );
      await (db.update(
        db.products,
      )..where((p) => p.id.equals(widget.productId!))).write(
        ProductsCompanion(
          name: Value(name),
          trackingMode: Value(TrackingMode.screenshot.dbValue),
          visualConfigJson: Value(widget.visualConfig.toJsonString()),
          visualDiffThreshold: Value(_diffThreshold),
          lastVisualDiffPercent: const Value(0.0),
          isHighPriority: Value(_isHighPriority),
          imageUrl: Value(latestPath),
          lastChecked: Value(now),
          nextCheckAt: Value(nextCheckAt),
          failureReason: const Value(null),
        ),
      );
      await ref
          .read(userPreferencesProvider.notifier)
          .setPerProductCustomInterval(
            productId: widget.productId!,
            minutes: _cadenceMinutes,
          );
    } else {
      final productId = await db.insertProduct(
        ProductsCompanion.insert(
          name: name,
          url: widget.url,
          currency: const Value('%'),
          currentPrice: 0.0,
          trackingMode: Value(TrackingMode.screenshot.dbValue),
          visualConfigJson: Value(widget.visualConfig.toJsonString()),
          visualDiffThreshold: Value(_diffThreshold),
          lastVisualDiffPercent: const Value(0.0),
          isHighPriority: Value(_isHighPriority),
          lastChecked: Value(now),
          nextCheckAt: Value(nextCheckAt),
          createdAt: now,
        ),
      );
      final latestPath = await screenshotStore.saveInitialBaseline(
        productId,
        widget.snapshotBytes,
      );
      await (db.update(db.products)..where((p) => p.id.equals(productId)))
          .write(ProductsCompanion(imageUrl: Value(latestPath)));
      await db.insertWatchLog(
        WatchLogEntriesCompanion.insert(
          productId: productId,
          timestamp: now,
          trigger: 'baseline',
          status: WatchLogStatus.visualUnchanged,
          deltaPercent: const Value(0.0),
          fetchMethod: const Value(FetchMethod.webviewScreenshot),
          message: const Value('Baseline screenshot captured'),
        ),
      );
      await ref
          .read(userPreferencesProvider.notifier)
          .setPerProductCustomInterval(
            productId: productId,
            minutes: _cadenceMinutes,
          );
      await db.ensureAndAttachDomainTag(productId: productId, url: widget.url);
    }

    await ref.read(reconcileBackgroundScheduleProvider)();
    if (mounted) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              tr(context).visual.confirmTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Container(
                height: 160,
                color: colorScheme.surfaceContainerHighest,
                child: Image.memory(widget.snapshotBytes, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: tr(context).visual.watchName,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              tr(context).visual
                  .alertThresholdTitle(percent: _diffThreshold.toString()),
              style: Theme.of(context).textTheme.titleSmall,
            ),
            Slider(
              min: 1,
              max: 50,
              divisions: 49,
              value: _diffThreshold.toDouble(),
              label: '$_diffThreshold%',
              onChanged: (v) => setState(() => _diffThreshold = v.round()),
            ),
            Text(
              tr(context).visual
                  .alertThresholdSubtitle(percent: _diffThreshold.toString()),
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 10),
            CadenceSlider(
              title: 'Check Frequency',
              minutes: _cadenceMinutes,
              onChanged: (val) => setState(() => _cadenceMinutes = val),
            ),
            const Divider(height: 20),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              secondary: const Icon(Icons.alarm_on_rounded),
              title: Text(tr(context).alarm.title),
              subtitle: Text(tr(context).alarm.subtitleDefault),
              value: _isHighPriority,
              onChanged: (val) async {
                setState(() => _isHighPriority = val);
                if (val) {
                  await AlarmPermissionHelper.ensureAlarmPermissionOnEnable(
                    context,
                  );
                }
              },
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _saving ? null : _saveVisualWatch,
              icon: const Icon(Icons.check_rounded),
              label: Text(
                _saving
                    ? 'Saving...'
                    : (widget.productId != null
                          ? tr(context).visual.updateBaseline
                          : tr(context).visual.saveVisualWatch),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
