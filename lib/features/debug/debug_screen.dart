import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/diagnostics/diagnostic_logger.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';

/// Internal diagnostics panel for inspecting watchlist counts, internal logs,
/// background sweep status, accelerated test intervals, and sample alerts.
class DebugScreen extends ConsumerStatefulWidget {
  const DebugScreen({super.key});

  @override
  ConsumerState<DebugScreen> createState() => _DebugScreenState();
}

class _DebugScreenState extends ConsumerState<DebugScreen> {
  List<DiagnosticEntry> _logs = const [];
  bool _loadingLogs = true;
  bool _runningSweep = false;

  @override
  void initState() {
    super.initState();
    unawaited(_refreshLogs());
  }

  Future<void> _refreshLogs() async {
    setState(() => _loadingLogs = true);
    final entries = await ref.read(diagnosticLoggerProvider).loadEntries();
    if (mounted) {
      setState(() {
        _logs = entries;
        _loadingLogs = false;
      });
    }
  }

  Future<void> _sendTestAlert(UserPreferences prefs) async {
    final db = ref.read(appDatabaseProvider);
    final active = await (db.select(
      db.products,
    )..where((p) => p.isDeleted.equals(false))).get();
    final now = DateTime.now().millisecondsSinceEpoch;

    final product = active.isNotEmpty
        ? active.first
        : await (() async {
            final id = await db.insertProduct(
              ProductsCompanion.insert(
                name: 'Sample Audio Monitor',
                url: 'https://store.example.com/monitor',
                currentPrice: 199.99,
                createdAt: now,
              ),
            );
            return (await db.getProductById(id))!;
          })();

    await db.insertNotificationHistory(
      NotificationHistoryEntriesCompanion.insert(
        productId: product.id,
        productName: product.name,
        productUrl: product.url,
        oldPrice: product.currentPrice + 30.0,
        newPrice: product.currentPrice,
        currency: product.currency,
        timestamp: now,
        changeType: 'DROP',
      ),
    );

    await ref
        .read(notificationServiceProvider)
        .showPriceAlert(
          product: product,
          oldPrice: product.currentPrice + 30.0,
          newPrice: product.currentPrice,
          changeType: 'DROP',
          prefs: prefs,
        );

    await _refreshLogs();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Test price drop alert logged.')),
      );
    }
  }

  Future<void> _runDueChecksNow(UserPreferences prefs) async {
    if (_runningSweep) return;
    setState(() => _runningSweep = true);
    try {
      final summary = await ref
          .read(headlessPriceCheckerProvider)
          .checkDueProducts(
            prefs: prefs,
            allowWebViewFallback: true,
            trigger: 'manual',
          );
      await ref
          .read(backgroundStatusStoreProvider)
          .recordSweep(
            timestampMs: DateTime.now().millisecondsSinceEpoch,
            outcome:
                'Manual due sweep: ${summary.checked} checked (${summary.updated} updated, ${summary.failed} failed)',
          );
      ref.invalidate(lastBackgroundSweepProvider);
      await ref.read(reconcileBackgroundScheduleProvider)();
      await _refreshLogs();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Checked ${summary.checked} due (${summary.updated} updated, ${summary.failed} failed).',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _runningSweep = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeCount = ref.watch(activeProductsProvider).value?.length ?? 0;
    final trashedCount = ref.watch(deletedProductsProvider).value?.length ?? 0;
    final unreadCount = ref.watch(unreadNotificationCountProvider).value ?? 0;
    final prefs =
        ref.watch(userPreferencesProvider).value ?? const UserPreferences();
    final lastSweep = ref.watch(lastBackgroundSweepProvider).value;
    final devEnabled = ref.watch(developerModeEnabledProvider).value ?? true;
    final colorScheme = Theme.of(context).colorScheme;
    final accelerated = prefs.debugCheckIntervalSeconds > 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Debug Tools')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: SwitchListTile(
              title: const Text('Developer Options'),
              subtitle: const Text(
                'Show Debug Tools and collect diagnostic logs (turning off clears logs)',
              ),
              value: devEnabled,
              onChanged: (enabled) async {
                await ref
                    .read(backgroundStatusStoreProvider)
                    .setDeveloperModeEnabled(enabled);
                if (!enabled && prefs.debugCheckIntervalSeconds > 0) {
                  await ref
                      .read(userPreferencesProvider.notifier)
                      .setDebugCheckIntervalSeconds(0);
                  await ref.read(reconcileBackgroundScheduleProvider)();
                }
                ref.invalidate(developerModeEnabledProvider);
                if (!enabled && context.mounted) {
                  context.pop();
                }
              },
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  title: const Text('Active Tracked Items'),
                  trailing: Text(
                    '$activeCount',
                    style: context.expressiveText.priceSmall,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Recently Deleted Items'),
                  trailing: Text(
                    '$trashedCount',
                    style: context.expressiveText.priceSmall,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Unread Alerts'),
                  trailing: Text(
                    '$unreadCount',
                    style: context.expressiveText.priceSmall,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Global Check Cadence'),
                  trailing: Text(
                    accelerated
                        ? '${prefs.debugCheckIntervalSeconds}s (Test)'
                        : '${prefs.checkIntervalMinutes}m',
                    style: context.expressiveText.priceSmall,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Last Background Sweep'),
                  subtitle: Text(
                    lastSweep?.outcome ?? 'No background sweeps recorded yet',
                  ),
                  trailing: lastSweep?.timestampMs != null
                      ? Text(
                          DateFormat.Hms().format(
                            DateTime.fromMillisecondsSinceEpoch(
                              lastSweep!.timestampMs!,
                            ),
                          ),
                          style: Theme.of(context).textTheme.bodySmall,
                        )
                      : null,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Accelerated 10s Test Interval'),
                  subtitle: const Text(
                    'Developer QA mode — keep off in production (default 15m+)',
                  ),
                  value: accelerated,
                  onChanged: (enabled) async {
                    final seconds = enabled ? 10 : 0;
                    await ref
                        .read(userPreferencesProvider.notifier)
                        .setDebugCheckIntervalSeconds(seconds);
                    await ref.read(reconcileBackgroundScheduleProvider)();
                    await _refreshLogs();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _runningSweep ? null : () => _runDueChecksNow(prefs),
            icon: const Icon(Icons.sync_rounded),
            label: Text(
              _runningSweep ? 'Checking Due...' : 'Run Due Checks Now',
            ),
          ),
          const SizedBox(height: 10),
          FilledButton.tonalIcon(
            onPressed: () => _sendTestAlert(prefs),
            icon: const Icon(Icons.notification_add_outlined),
            label: const Text('Send Test Alert'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () async {
              await ref
                  .read(userPreferencesProvider.notifier)
                  .setHasCompletedOnboarding(false);
              if (context.mounted) {
                context.go(AppRoutes.onboarding);
              }
            },
            icon: const Icon(Icons.replay_rounded),
            label: const Text('Replay Onboarding'),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Internal Diagnostic Logs (${_logs.length})',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Refresh Logs',
                        onPressed: _refreshLogs,
                        icon: const Icon(Icons.refresh_rounded, size: 20),
                      ),
                      IconButton(
                        tooltip: 'Copy Logs',
                        onPressed: _logs.isEmpty
                            ? null
                            : () async {
                                final text = ref
                                    .read(diagnosticLoggerProvider)
                                    .formatEntries(_logs);
                                await Clipboard.setData(
                                  ClipboardData(text: text),
                                );
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Diagnostic logs copied.'),
                                    ),
                                  );
                                }
                              },
                        icon: const Icon(Icons.copy_rounded, size: 20),
                      ),
                      IconButton(
                        tooltip: 'Clear Logs',
                        onPressed: _logs.isEmpty
                            ? null
                            : () async {
                                await ref
                                    .read(diagnosticLoggerProvider)
                                    .clear();
                                await _refreshLogs();
                              },
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (_loadingLogs)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (_logs.isEmpty)
                    Text(
                      'No internal diagnostic events recorded yet.',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: colorScheme.onSurfaceVariant),
                    )
                  else
                    for (final entry in _logs.take(30)) ...[
                      const Divider(height: 12),
                      Text(
                        '${DateFormat.Hms().format(DateTime.fromMillisecondsSinceEpoch(entry.timestampMs))} '
                        '[${entry.level.toUpperCase()}/${entry.category}]'
                        '${entry.productId != null ? ' #${entry.productId}' : ''} '
                        '${entry.message}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: entry.level == 'error'
                              ? colorScheme.error
                              : colorScheme.onSurface,
                          fontWeight: entry.level == 'error'
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                      if (entry.detail != null && entry.detail!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            entry.detail!,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ),
                    ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
