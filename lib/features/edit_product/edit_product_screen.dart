import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../data/database/app_database.dart';
import '../add_product/add_product_draft.dart';
import '../shared/cadence_slider.dart';
import '../shared/currency_picker_sheet.dart';

/// Edits product metadata, target threshold, alert rules, notes, active status,
/// and assigned watchlist tags.
class EditProductScreen extends ConsumerStatefulWidget {
  const EditProductScreen({super.key, required this.productId});

  final int productId;

  @override
  ConsumerState<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends ConsumerState<EditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _urlController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _targetController = TextEditingController();
  final _notesController = TextEditingController();

  bool _hydrated = false;
  bool _hydratedTags = false;
  bool _hydratedInterval = false;
  String _currencyCode = 'USD';
  bool _isActive = true;
  bool _notifyOnDecrease = true;
  bool _notifyOnTargetHit = true;
  bool _notifyOnSignificantChange = false;
  bool _notifyOnIncrease = false;
  int _significantChangePercent = 5;
  int? _customIntervalMinutes;
  String _preferredFetchMode = 'auto';
  Set<int> _selectedTagIds = <int>{};
  bool _saving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    _imageUrlController.dispose();
    _targetController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _hydrateFromProduct(Product product) {
    if (_hydrated) return;
    _hydrated = true;
    _nameController.text = product.name;
    _urlController.text = product.url;
    _imageUrlController.text = product.imageUrl ?? '';
    _targetController.text = product.targetPrice != null
        ? product.targetPrice!.toString()
        : '';
    _notesController.text = product.notes;
    _currencyCode = product.currency;
    _isActive = product.isActive;
    _notifyOnDecrease = product.notifyOnDecrease;
    _notifyOnTargetHit = product.notifyOnTargetHit;
    _notifyOnSignificantChange = product.notifyOnSignificantChange;
    _notifyOnIncrease = product.notifyOnIncrease;
    _significantChangePercent = product.significantChangePercent.clamp(1, 50);
    _preferredFetchMode =
        const {
          'auto',
          'http_only',
          'webview_foreground',
        }.contains(product.preferredFetchMode)
        ? product.preferredFetchMode
        : 'auto';
  }

  void _hydrateTags(List<Tag> assignedTags) {
    if (_hydratedTags) return;
    _hydratedTags = true;
    _selectedTagIds = assignedTags.map((t) => t.id).toSet();
  }

  void _hydrateInterval(int? customIntervalMinutes) {
    if (_hydratedInterval) return;
    _hydratedInterval = true;
    _customIntervalMinutes = customIntervalMinutes;
  }

  Future<void> _save() async {
    if (_saving || !(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);

    final normalizedUrl = AddProductUrlHelper.normalizeUrlString(
      _urlController.text,
    );
    if (normalizedUrl == null) {
      setState(() => _saving = false);
      return;
    }

    final parsedTarget = double.tryParse(_targetController.text.trim());
    final trimmedImageUrl = _imageUrlController.text.trim();
    final db = ref.read(appDatabaseProvider);

    await db.updateProduct(
      widget.productId,
      ProductsCompanion(
        name: Value(_nameController.text.trim()),
        url: Value(normalizedUrl),
        imageUrl: Value(trimmedImageUrl.isEmpty ? null : trimmedImageUrl),
        currency: Value(_currencyCode),
        targetPrice: Value(
          parsedTarget != null && parsedTarget > 0 ? parsedTarget : null,
        ),
        notes: Value(_notesController.text.trim()),
        isActive: Value(_isActive),
        pauseReason: _isActive ? const Value(null) : const Value('USER_PAUSED'),
        notifyOnDecrease: Value(_notifyOnDecrease),
        notifyOnTargetHit: Value(_notifyOnTargetHit),
        notifyOnSignificantChange: Value(_notifyOnSignificantChange),
        significantChangePercent: Value(_significantChangePercent),
        notifyOnIncrease: Value(_notifyOnIncrease),
        preferredFetchMode: Value(_preferredFetchMode),
      ),
    );
    await db.setProductTags(
      productId: widget.productId,
      tagIds: _selectedTagIds,
    );
    await ref
        .read(userPreferencesProvider.notifier)
        .setPerProductCustomInterval(
          productId: widget.productId,
          minutes: _customIntervalMinutes,
        );
    if (_isActive) {
      final effectiveMinutes =
          ref
              .read(userPreferencesProvider)
              .value
              ?.effectiveIntervalMinutesFor(widget.productId) ??
          _customIntervalMinutes ??
          360;
      await db.scheduleNextCheck(
        widget.productId,
        DateTime.now().millisecondsSinceEpoch + effectiveMinutes * 60 * 1000,
      );
    }
    await ref.read(reconcileBackgroundScheduleProvider)();

    if (mounted) {
      await Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final productAsync = ref.watch(productByIdProvider(widget.productId));
    final assignedTagsAsync = ref.watch(productTagsProvider(widget.productId));
    final prefsAsync = ref.watch(userPreferencesProvider);
    final globalIntervalMinutes = prefsAsync.value?.checkIntervalMinutes ?? 360;
    final allTags = ref.watch(allTagsProvider).value ?? const <Tag>[];
    final density = context.densityTokens;

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Product')),
      bottomNavigationBar: productAsync.value == null
          ? null
          : SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  density.cardPadding,
                  8,
                  density.cardPadding,
                  density.cardPadding,
                ),
                child: FilledButton.icon(
                  onPressed: _saving ? null : _save,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(_saving ? 'Saving...' : 'Save Changes'),
                ),
              ),
            ),
      body: productAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (product) {
          if (product == null) {
            return const Center(child: Text('Product not found.'));
          }
          _hydrateFromProduct(product);
          if (assignedTagsAsync.hasValue) {
            _hydrateTags(assignedTagsAsync.value!);
          }
          if (prefsAsync.hasValue) {
            _hydrateInterval(
              prefsAsync.value!.customIntervalFor(widget.productId),
            );
          }
          final currency = SupportedCurrencies.byCode(_currencyCode);

          return Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.all(density.cardPadding),
              children: [
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(density.cardPadding),
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: 'Product Title',
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) =>
                              (v ?? '').trim().isEmpty ? 'Required' : null,
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _urlController,
                          decoration: const InputDecoration(
                            labelText: 'Store URL',
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) =>
                              AddProductUrlHelper.normalizeUrlString(v ?? '') ==
                                  null
                              ? 'Enter a valid http/https URL'
                              : null,
                        ),
                        const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Theme.of(context)
                                    .colorScheme
                                    .surfaceContainerHighest,
                              ),
                              child: _imageUrlController.text.trim().isNotEmpty
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        _imageUrlController.text.trim(),
                                        width: 52,
                                        height: 52,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, _, _) => const Icon(
                                          Icons.broken_image_outlined,
                                        ),
                                      ),
                                    )
                                  : const Icon(Icons.image_outlined),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextFormField(
                                controller: _imageUrlController,
                                keyboardType: TextInputType.url,
                                decoration: InputDecoration(
                                  labelText: 'Product Image URL (optional)',
                                  hintText: 'https://...',
                                  border: const OutlineInputBorder(),
                                  suffixIcon:
                                      _imageUrlController.text.trim().isNotEmpty
                                      ? IconButton(
                                          tooltip: 'Clear image',
                                          onPressed: () => setState(
                                            () => _imageUrlController.clear(),
                                          ),
                                          icon: const Icon(Icons.clear_rounded),
                                        )
                                      : null,
                                ),
                                onChanged: (_) => setState(() {}),
                                validator: (value) {
                                  final raw = (value ?? '').trim();
                                  if (raw.isEmpty) return null;
                                  final uri = Uri.tryParse(raw);
                                  if (uri == null ||
                                      (!uri.isScheme('http') &&
                                          !uri.isScheme('https'))) {
                                    return 'Enter a valid http/https image URL';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: TextFormField(
                                controller: _targetController,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                decoration: InputDecoration(
                                  labelText: 'Target Price',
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
                                style: OutlinedButton.styleFrom(
                                  minimumSize: const Size.fromHeight(56),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () async {
                                  final selected =
                                      await showCurrencyPickerSheet(
                                        context,
                                        selectedCode: _currencyCode,
                                      );
                                  if (selected != null && mounted) {
                                    setState(() => _currencyCode = selected);
                                  }
                                },
                                child: Text(
                                  currency.code,
                                  style: context.expressiveText.priceSmall,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _notesController,
                          maxLines: 2,
                          decoration: const InputDecoration(
                            labelText: 'Notes',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: density.listGap),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: const Text('Active Tracking'),
                        subtitle: const Text(
                          'Pause or resume background checks',
                        ),
                        value: _isActive,
                        onChanged: (v) => setState(() => _isActive = v),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Price drops'),
                        value: _notifyOnDecrease,
                        onChanged: (v) => setState(() => _notifyOnDecrease = v),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Target price hit'),
                        value: _notifyOnTargetHit,
                        onChanged: (v) =>
                            setState(() => _notifyOnTargetHit = v),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: Text(
                          'Significant change ($_significantChangePercent%)',
                        ),
                        value: _notifyOnSignificantChange,
                        onChanged: (v) =>
                            setState(() => _notifyOnSignificantChange = v),
                      ),
                      if (_notifyOnSignificantChange)
                        Slider(
                          min: 1,
                          max: 50,
                          divisions: 49,
                          value: _significantChangePercent.toDouble(),
                          label: '$_significantChangePercent%',
                          onChanged: (v) => setState(
                            () => _significantChangePercent = v.round(),
                          ),
                        ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text('Price increases'),
                        value: _notifyOnIncrease,
                        onChanged: (v) => setState(() => _notifyOnIncrease = v),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: density.listGap),
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(density.cardPadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Check Cadence & Engine',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Custom check cadence'),
                          subtitle: Text(
                            _customIntervalMinutes == null
                                ? 'Using global schedule (${CadenceStops.formatMinutes(globalIntervalMinutes)})'
                                : 'Custom: every ${CadenceStops.formatMinutes(_customIntervalMinutes!)}',
                          ),
                          value: _customIntervalMinutes != null,
                          onChanged: (enabled) {
                            setState(() {
                              _customIntervalMinutes = enabled
                                  ? (_customIntervalMinutes ??
                                        globalIntervalMinutes)
                                  : null;
                            });
                          },
                        ),
                        if (_customIntervalMinutes != null) ...[
                          const SizedBox(height: 8),
                          CadenceSlider(
                            title: 'Product Interval',
                            minutes: _customIntervalMinutes!,
                            onChanged: (minutes) => setState(
                              () => _customIntervalMinutes = minutes,
                            ),
                          ),
                        ],
                        const Divider(height: 24),
                        Text(
                          'Fetch Engine',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: SegmentedButton<String>(
                            segments: const [
                              ButtonSegment(value: 'auto', label: Text('Auto')),
                              ButtonSegment(
                                value: 'http_only',
                                label: Text('Fast HTTP'),
                              ),
                              ButtonSegment(
                                value: 'webview_foreground',
                                label: Text('Browser'),
                              ),
                            ],
                            selected: {_preferredFetchMode},
                            onSelectionChanged: (sel) =>
                                setState(() => _preferredFetchMode = sel.first),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (allTags.isNotEmpty) ...[
                  SizedBox(height: density.listGap),
                  Text('Tags', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final tag in allTags)
                        FilterChip(
                          selected: _selectedTagIds.contains(tag.id),
                          avatar: CircleAvatar(
                            backgroundColor: Color(tag.colorArgb),
                            radius: 6,
                          ),
                          label: Text(tag.name),
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedTagIds.add(tag.id);
                              } else {
                                _selectedTagIds.remove(tag.id);
                              }
                            });
                          },
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}
