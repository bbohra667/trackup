import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/tracking/ad_blocker_service.dart';
import '../../core/tracking/webview_config.dart';

/// Modal bottom sheet configuring TrackUp's built-in Ad Blocker and optional
/// downloadable AdGuard DNS / OISD filter lists.
class AdBlockerSheet extends ConsumerStatefulWidget {
  const AdBlockerSheet({super.key});

  @override
  ConsumerState<AdBlockerSheet> createState() => _AdBlockerSheetState();
}

class _AdBlockerSheetState extends ConsumerState<AdBlockerSheet> {
  bool _busy = false;
  String? _statusMessage;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    unawaited(
      ref.read(adBlockerServiceProvider).ensureLoaded().then((_) {
        if (mounted) setState(() {});
      }),
    );
  }

  Future<void> _setEnabled(bool enabled) async {
    await ref.read(backgroundStatusStoreProvider).setAdBlockerEnabled(enabled);
    ref.invalidate(adBlockerEnabledProvider);
  }

  Future<void> _selectSource(AdFilterListSource source) async {
    await ref.read(backgroundStatusStoreProvider).setAdFilterSource(source.key);
    ref.invalidate(adFilterSourceProvider);
  }

  Future<void> _updateFilterList(AdFilterListSource source) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _statusMessage = null;
      _errorMessage = null;
    });
    try {
      final count = await ref
          .read(adBlockerServiceProvider)
          .updateFilterList(source);
      ref.invalidate(adFilterMetaProvider);
      ref.invalidate(adFilterSourceProvider);
      if (mounted) {
        setState(() {
          _statusMessage = 'Updated $count filter domains (${source.label}).';
        });
      }
    } catch (err) {
      if (mounted) {
        setState(() {
          _errorMessage = 'Update failed: $err';
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _clearDownloadedList() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _statusMessage = null;
      _errorMessage = null;
    });
    try {
      await ref.read(adBlockerServiceProvider).clearDownloadedList();
      ref.invalidate(adFilterMetaProvider);
      if (mounted) {
        setState(() {
          _statusMessage = 'Cleared downloaded filter list cache.';
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final enabled = ref.watch(adBlockerEnabledProvider).value ?? true;
    final source =
        ref.watch(adFilterSourceProvider).value ??
        AdFilterListSource.adguardDns;
    final meta =
        ref.watch(adFilterMetaProvider).value ??
        (updatedAtMs: null, domainCount: 0);
    final colorScheme = Theme.of(context).colorScheme;
    final adBlocker = ref.read(adBlockerServiceProvider);
    final builtInCount = WebViewConfig.blockedAnalyticsHosts.length;
    final totalCount = adBlocker.downloadedCount > 0
        ? adBlocker.totalRuleCount
        : builtInCount + meta.domainCount;
    final updatedLabel = meta.updatedAtMs == null
        ? 'Built-in rules only ($builtInCount domains)'
        : '$totalCount active domains · Updated ${DateFormat('MMM d, HH:mm').format(DateTime.fromMillisecondsSinceEpoch(meta.updatedAtMs!))}';

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(Icons.shield_rounded, color: colorScheme.primary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Ad Blocker & Filter Lists',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Card(
                child: SwitchListTile(
                  title: const Text('Built-in Ad Blocker'),
                  subtitle: const Text(
                    'Blocks ads, trackers, and pop-ups in the browser',
                  ),
                  value: enabled,
                  onChanged: _busy ? null : _setEnabled,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Filter List Source',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final option in AdFilterListSource.values)
                    ChoiceChip(
                      label: Text(option.label),
                      selected: source == option,
                      onSelected: _busy ? null : (_) => _selectSource(option),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                updatedLabel,
                style: context.expressiveText.bodySmall.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              if (_statusMessage != null) ...[
                const SizedBox(height: 10),
                Text(
                  _statusMessage!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF7BD690)
                        : const Color(0xFF066C3F),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
              if (_errorMessage != null) ...[
                const SizedBox(height: 10),
                Text(
                  _errorMessage!,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colorScheme.error),
                ),
              ],
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _busy ? null : () => _updateFilterList(source),
                icon: _busy
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.download_rounded),
                label: Text(_busy ? 'Updating...' : 'Update Filter List'),
              ),
              if (meta.domainCount > 0) ...[
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _busy ? null : _clearDownloadedList,
                  icon: const Icon(Icons.delete_outline_rounded),
                  label: const Text('Clear Downloaded List'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
