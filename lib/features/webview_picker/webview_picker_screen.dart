import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/price_cleaner.dart';
import '../../core/currency/supported_currencies.dart';
import '../../core/tracking/price_tracking_config.dart';
import '../../core/tracking/webview_config.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';
import '../add_product/add_product_draft.dart';

/// Live Chromium/WebKit browser with tap-to-select price element capture,
/// automatic cookie popup dismissal, Desktop Mode toggle, and confirmation sheet.
class WebViewPickerScreen extends ConsumerStatefulWidget {
  const WebViewPickerScreen({
    super.key,
    required this.initialUrl,
    this.productId,
    this.draft,
  });

  final String initialUrl;
  final int? productId;
  final AddProductDraft? draft;

  @override
  ConsumerState<WebViewPickerScreen> createState() =>
      _WebViewPickerScreenState();
}

class _WebViewPickerScreenState extends ConsumerState<WebViewPickerScreen> {
  InAppWebViewController? _controller;
  double _progress = 0.0;
  late String _currentUrl;
  String _pageTitle = '';
  String _capturedImageUrl = '';
  List<PriceTrackingConfig> _detectedConfigs = const [];
  bool _sheetOpen = false;

  @override
  void initState() {
    super.initState();
    _currentUrl = widget.initialUrl;
  }

  Future<void> _injectInteractiveScripts() async {
    final controller = _controller;
    if (controller == null) return;
    final loader = ref.read(jsBundleLoaderProvider);

    final dismisser = await loader.loadPopupDismisserScript();
    await controller.evaluateJavascript(source: dismisser);

    final detector = await loader.buildAutoDetectorScript();
    final detectedRaw = await controller.evaluateJavascript(source: detector);
    _parseDetectedConfigs(detectedRaw);

    final highlighter = await loader.loadHighlighterScript();
    await controller.evaluateJavascript(source: highlighter);

    final tapPicker = await loader.buildTapPickerScript();
    await controller.evaluateJavascript(source: tapPicker);

    final imageScript = await loader.loadImageExtractorScript();
    final imgResult = await controller.evaluateJavascript(source: imageScript);
    if (imgResult is String && imgResult.startsWith('http') && mounted) {
      setState(() => _capturedImageUrl = imgResult);
    }
  }

  void _parseDetectedConfigs(Object? raw) {
    if (raw == null) return;
    try {
      final decoded = raw is String ? jsonDecode(raw) : raw;
      if (decoded is List) {
        final configs = decoded
            .whereType<Map>()
            .map(
              (m) => PriceTrackingConfig.fromJson(
                m.map((k, v) => MapEntry(k.toString(), v)),
              ),
            )
            .where((c) => c.isValid)
            .toList(growable: false);
        if (mounted) {
          setState(() => _detectedConfigs = configs);
        }
      }
    } catch (_) {}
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
    if (_sheetOpen || !mounted) return;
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

    final draft = widget.draft;
    final defaultTitle = (draft?.name.isNotEmpty ?? false)
        ? draft!.name
        : (_pageTitle.isNotEmpty
              ? _pageTitle
              : (Uri.tryParse(_currentUrl)?.host ?? 'Tracked Item'));
    final currencyCode =
        draft?.currencyCode ??
        ref.read(userPreferencesProvider).value?.currencyCode ??
        'USD';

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
        productId: widget.productId,
        draft: draft,
      ),
    );
    _sheetOpen = false;

    if ((confirmed ?? false) && mounted) {
      context.go(AppRoutes.home);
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
              contentBlockers: WebViewConfig.buildContentBlockers(),
            ),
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
              final title = await controller.getTitle();
              if (mounted) {
                setState(() {
                  _currentUrl = url?.toString() ?? _currentUrl;
                  _pageTitle = title?.trim() ?? '';
                });
              }
              await _injectInteractiveScripts();
            },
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
                                'Auto-Pick ${_detectedConfigs.first.originalPriceText ?? ''}',
                              ),
                            ),
                        ],
                      ),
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
    this.productId,
    this.draft,
  });

  final String url;
  final String defaultName;
  final String currencyCode;
  final double capturedPrice;
  final PriceTrackingConfig config;
  final String imageUrl;
  final int? productId;
  final AddProductDraft? draft;

  @override
  ConsumerState<_ConfirmCapturedPriceSheet> createState() =>
      _ConfirmCapturedPriceSheetState();
}

class _ConfirmCapturedPriceSheetState
    extends ConsumerState<_ConfirmCapturedPriceSheet> {
  late final TextEditingController _nameController;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.defaultName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveProduct() async {
    if (_saving) return;
    setState(() => _saving = true);

    final db = ref.read(appDatabaseProvider);
    final name = _nameController.text.trim().isEmpty
        ? widget.defaultName
        : _nameController.text.trim();
    final now = DateTime.now().millisecondsSinceEpoch;

    if (widget.productId != null) {
      await db.updateProductExtractionConfig(
        productId: widget.productId!,
        config: widget.config,
        updatedPrice: widget.capturedPrice,
        currency: widget.currencyCode,
        imageUrl: widget.imageUrl.isNotEmpty ? widget.imageUrl : null,
      );
    } else {
      final draft = widget.draft;
      final prefs =
          ref.read(userPreferencesProvider).value ?? const UserPreferences();
      final nextCheckAt = now + prefs.checkIntervalMinutes * 60 * 1000;
      await db.createProductWithInitialHistory(
        initialPrice: widget.capturedPrice,
        product: ProductsCompanion.insert(
          name: name,
          url: widget.url,
          currency: Value(widget.currencyCode),
          currentPrice: widget.capturedPrice,
          targetPrice: Value(draft?.targetPrice),
          lastChecked: Value(now),
          nextCheckAt: Value(nextCheckAt),
          notifyOnDecrease: Value(draft?.notifyOnDecrease ?? true),
          notifyOnIncrease: Value(draft?.notifyOnIncrease ?? false),
          notifyOnSignificantChange: Value(
            draft?.significantChangePercent != null
                ? draft!.notifyOnSignificantChange
                : false,
          ),
          significantChangePercent: Value(draft?.significantChangePercent ?? 5),
          notifyOnTargetHit: Value(draft?.notifyOnTargetHit ?? true),
          createdAt: now,
          priceExtractionConfigJson: Value(widget.config.toJsonString()),
          imageUrl: Value(widget.imageUrl.isEmpty ? null : widget.imageUrl),
        ),
      );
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
    final formatted = SupportedCurrencies.formatPrice(
      widget.capturedPrice,
      widget.currencyCode,
    );

    return Padding(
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
            children: [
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
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.config.cssSelectors.isNotEmpty
                      ? widget.config.cssSelectors.first
                      : (widget.config.elementXPath ?? 'Selector ready'),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Product Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _saving ? null : _saveProduct,
            icon: const Icon(Icons.check_rounded),
            label: Text(_saving ? 'Saving...' : 'Save & Start Tracking'),
          ),
        ],
      ),
    );
  }
}
