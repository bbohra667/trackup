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
import '../../core/currency/currency_detector.dart';
import '../../core/currency/price_cleaner.dart';
import '../../core/currency/supported_currencies.dart';
import '../../core/tracking/price_tracking_config.dart';
import '../../core/tracking/webview_config.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';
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
  String _lastInjectedUrl = '';
  String _pageTitle = '';
  String _extractedTitle = '';
  String _detectedPageCurrency = '';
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
    _lastInjectedUrl = _currentUrl;
    final loader = ref.read(jsBundleLoaderProvider);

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

    if (_capturedImageUrl.isEmpty) {
      final imageScript = await loader.loadImageExtractorScript();
      final imgResult = await controller.evaluateJavascript(
        source: imageScript,
      );
      if (imgResult is String && imgResult.startsWith('http') && mounted) {
        setState(() => _capturedImageUrl = imgResult);
      }
    }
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
          if (imageUrl.startsWith('http')) _capturedImageUrl = imageUrl;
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
  late final TextEditingController _targetPriceController;
  late String _currencyCode;
  bool _useCustomCadence = false;
  int _customCadenceMinutes = 60;
  bool _notifyOnDecrease = true;
  bool _notifyOnIncrease = false;
  bool _notifyOnTargetHit = true;
  bool _notifyOnSignificantChange = false;
  int _significantChangePercent = 5;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.defaultName);
    _currencyCode = widget.currencyCode;

    final draft = widget.draft;
    final prefs =
        ref.read(userPreferencesProvider).value ?? const UserPreferences();
    _customCadenceMinutes = widget.productId != null
        ? prefs.effectiveIntervalMinutesFor(widget.productId!)
        : prefs.checkIntervalMinutes;
    _useCustomCadence =
        widget.productId != null &&
        prefs.customIntervalFor(widget.productId!) != null;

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

  Future<void> _saveProduct() async {
    if (_saving) return;
    setState(() => _saving = true);

    final db = ref.read(appDatabaseProvider);
    final prefs =
        ref.read(userPreferencesProvider).value ?? const UserPreferences();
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
    final effectiveIntervalMinutes = _useCustomCadence
        ? _customCadenceMinutes
        : prefs.checkIntervalMinutes;
    final nextCheckAt = now + effectiveIntervalMinutes * 60 * 1000;

    if (widget.productId != null) {
      await db.updateProductExtractionConfig(
        productId: widget.productId!,
        config: widget.config,
        updatedPrice: widget.capturedPrice,
        currency: _currencyCode,
        imageUrl: widget.imageUrl.isNotEmpty ? widget.imageUrl : null,
      );
      await ref
          .read(userPreferencesProvider.notifier)
          .setPerProductCustomInterval(
            productId: widget.productId!,
            minutes: _useCustomCadence ? _customCadenceMinutes : null,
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
          createdAt: now,
          priceExtractionConfigJson: Value(widget.config.toJsonString()),
          imageUrl: Value(widget.imageUrl.isEmpty ? null : widget.imageUrl),
        ),
      );
      final prefsNotifier = ref.read(userPreferencesProvider.notifier);
      await prefsNotifier.setPerProductCustomInterval(
        productId: productId,
        minutes: _useCustomCadence ? _customCadenceMinutes : null,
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
    final prefs =
        ref.watch(userPreferencesProvider).value ?? const UserPreferences();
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
                if (widget.imageUrl.isNotEmpty) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      widget.imageUrl,
                      width: 52,
                      height: 52,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        width: 52,
                        height: 52,
                        color: colorScheme.surfaceContainerHighest,
                        child: const Icon(Icons.shopping_bag_outlined),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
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
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Custom Check Frequency'),
              subtitle: Text(
                _useCustomCadence
                    ? 'Overrides your global schedule for this product'
                    : 'Using global default (${CadenceStops.formatMinutes(prefs.checkIntervalMinutes)})',
              ),
              value: _useCustomCadence,
              onChanged: (val) => setState(() => _useCustomCadence = val),
            ),
            if (_useCustomCadence) ...[
              const SizedBox(height: 8),
              CadenceSlider(
                title: 'Product Check Interval',
                minutes: _customCadenceMinutes,
                onChanged: (val) => setState(() => _customCadenceMinutes = val),
              ),
            ],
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
