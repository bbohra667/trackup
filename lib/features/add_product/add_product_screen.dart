import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../data/preferences/user_preferences.dart';
import 'add_product_draft.dart';

/// Material 3 Expressive screen for pasting a product link, selecting currency
/// across all 54 options, configuring alert defaults, and launching the WebView
/// interactive price selector.
class AddProductScreen extends ConsumerStatefulWidget {
  const AddProductScreen({super.key, this.initialUrl});

  final String? initialUrl;

  @override
  ConsumerState<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends ConsumerState<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _urlController;
  final _nameController = TextEditingController();
  final _targetPriceController = TextEditingController();

  bool _initializedDefaults = false;
  late String _currencyCode;
  bool _notifyOnDecrease = true;
  bool _notifyOnTargetHit = true;
  bool _notifyOnIncrease = false;
  bool _notifyOnSignificantChange = false;
  int _significantChangePercent = 5;

  @override
  void initState() {
    super.initState();
    _urlController = TextEditingController(text: widget.initialUrl ?? '');
    _currencyCode = 'USD';
  }

  @override
  void dispose() {
    _urlController.dispose();
    _nameController.dispose();
    _targetPriceController.dispose();
    super.dispose();
  }

  void _syncDefaultsOnce(UserPreferences prefs) {
    if (_initializedDefaults) return;
    _initializedDefaults = true;
    _currencyCode = prefs.currencyCode;
    _notifyOnDecrease = prefs.notifyOnDecrease;
    _notifyOnTargetHit = true;
    _notifyOnIncrease = prefs.notifyOnIncrease;
    _notifyOnSignificantChange = prefs.notifyOnSignificantChange;
    _significantChangePercent = prefs.significantChangePercent;
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final raw = data?.text?.trim() ?? '';
    if (raw.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Clipboard does not contain a link.')),
        );
      }
      return;
    }
    setState(() => _urlController.text = raw);
  }

  Future<void> _openCurrencyPicker() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _CurrencyPickerSheet(selectedCode: _currencyCode),
    );
    if (selected != null && mounted) {
      setState(() => _currencyCode = selected);
    }
  }

  void _launchWebViewPicker() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final normalizedUrl = AddProductUrlHelper.normalizeUrlString(
      _urlController.text,
    );
    if (normalizedUrl == null) return;

    final parsedTarget = double.tryParse(_targetPriceController.text.trim());
    final draft = AddProductDraft(
      url: normalizedUrl,
      name: _nameController.text.trim(),
      currencyCode: _currencyCode,
      targetPrice: parsedTarget != null && parsedTarget > 0
          ? parsedTarget
          : null,
      notifyOnDecrease: _notifyOnDecrease,
      notifyOnTargetHit: _notifyOnTargetHit,
      notifyOnIncrease: _notifyOnIncrease,
      notifyOnSignificantChange: _notifyOnSignificantChange,
      significantChangePercent: _significantChangePercent,
    );

    final uri = Uri(
      path: AppRoutes.webview,
      queryParameters: {'url': normalizedUrl},
    );
    context.push(uri.toString(), extra: draft);
  }

  @override
  Widget build(BuildContext context) {
    final prefs =
        ref.watch(userPreferencesProvider).value ?? const UserPreferences();
    _syncDefaultsOnce(prefs);

    final currency = SupportedCurrencies.byCode(_currencyCode);
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final density = context.densityTokens;

    return Scaffold(
      appBar: AppBar(title: const Text('Track Product')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(density.cardPadding),
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(density.cardPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: accent.softContainerFor(brightness),
                            borderRadius: BorderRadius.circular(
                              TrackUpMotion.pillRadius,
                            ),
                          ),
                          child: Text(
                            'Step 1 of 2',
                            style: context.expressiveText.labelMedium.copyWith(
                              color: accent.foregroundFor(brightness),
                            ),
                          ),
                        ),
                        const Spacer(),
                        ActionChip(
                          avatar: const Icon(
                            Icons.content_paste_rounded,
                            size: 16,
                          ),
                          label: const Text('Paste'),
                          onPressed: _pasteFromClipboard,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _urlController,
                      keyboardType: TextInputType.url,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: 'Product Page URL',
                        hintText: 'https://store.example.com/item',
                        border: const OutlineInputBorder(),
                        suffixIcon: _urlController.text.isEmpty
                            ? null
                            : IconButton(
                                tooltip: 'Clear URL',
                                onPressed: () =>
                                    setState(() => _urlController.clear()),
                                icon: const Icon(Icons.close_rounded),
                              ),
                      ),
                      onChanged: (_) => setState(() {}),
                      validator: (value) {
                        if (AddProductUrlHelper.normalizeUrlString(
                              value ?? '',
                            ) ==
                            null) {
                          return 'Enter a valid http/https product URL';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _nameController,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Product Name (optional)',
                        hintText: 'Auto-filled from page title if blank',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: TextFormField(
                            controller: _targetPriceController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: InputDecoration(
                              labelText: 'Target Price (optional)',
                              prefixText: '${currency.symbol} ',
                              border: const OutlineInputBorder(),
                            ),
                            validator: (value) {
                              final raw = (value ?? '').trim();
                              if (raw.isEmpty) return null;
                              final parsed = double.tryParse(raw);
                              if (parsed == null || parsed <= 0) {
                                return 'Enter > 0';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: OutlinedButton(
                            onPressed: _openCurrencyPicker,
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size.fromHeight(56),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  currency.code,
                                  style: context.expressiveText.priceSmall,
                                ),
                                Text(
                                  currency.symbol,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: density.listGap),
            Text('Alert Rules', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Price drops'),
                    subtitle: const Text('Notify whenever the price decreases'),
                    value: _notifyOnDecrease,
                    onChanged: (v) => setState(() => _notifyOnDecrease = v),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Target price hit'),
                    subtitle: const Text(
                      'Notify when price reaches or falls below target',
                    ),
                    value: _notifyOnTargetHit,
                    onChanged: (v) => setState(() => _notifyOnTargetHit = v),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Significant change'),
                    subtitle: Text(
                      'Notify when price moves $_significantChangePercent% or more',
                    ),
                    value: _notifyOnSignificantChange,
                    onChanged: (v) =>
                        setState(() => _notifyOnSignificantChange = v),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Price increases'),
                    subtitle: const Text('Also notify when price goes up'),
                    value: _notifyOnIncrease,
                    onChanged: (v) => setState(() => _notifyOnIncrease = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _launchWebViewPicker,
              icon: const Icon(Icons.touch_app_rounded),
              label: const Text('Select Price on Page'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CurrencyPickerSheet extends StatefulWidget {
  const _CurrencyPickerSheet({required this.selectedCode});

  final String selectedCode;

  @override
  State<_CurrencyPickerSheet> createState() => _CurrencyPickerSheetState();
}

class _CurrencyPickerSheetState extends State<_CurrencyPickerSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final normalized = _query.trim().toLowerCase();
    final filtered = SupportedCurrencies.all.where((currency) {
      if (normalized.isEmpty) return true;
      return currency.code.toLowerCase().contains(normalized) ||
          currency.name.toLowerCase().contains(normalized) ||
          currency.symbol.toLowerCase().contains(normalized);
    }).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.78,
      minChildSize: 0.5,
      maxChildSize: 0.94,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                autofocus: false,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search_rounded),
                  hintText: 'Search 54 currencies (USD, EUR, PKR...)',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => setState(() => _query = val),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final currency = filtered[index];
                  final selected = currency.code == widget.selectedCode;
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        currency.symbol,
                        style: context.expressiveText.labelMedium,
                      ),
                    ),
                    title: Text('${currency.code} — ${currency.name}'),
                    trailing: selected
                        ? Icon(
                            Icons.check_circle_rounded,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : null,
                    onTap: () => Navigator.of(context).pop(currency.code),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
