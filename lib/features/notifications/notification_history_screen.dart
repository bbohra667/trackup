import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../core/tracking/tracking_types.dart';
import '../../data/database/app_database.dart';
import '../../i18n/supported_languages.dart';

/// Chronological alert feed displaying price drops, target hits, and increases
/// with mark-read controls and deep links to product details.
class NotificationHistoryScreen extends ConsumerWidget {
  const NotificationHistoryScreen({super.key});

  Future<void> _confirmClearAll(BuildContext context, AppDatabase db) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear notification history?'),
        content: const Text(
          'This removes all saved price alert entries from your history.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      await db.clearAllNotifications();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Notification history cleared.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsAsync = ref.watch(allNotificationsProvider);
    final db = ref.read(appDatabaseProvider);
    final hasEntries = notificationsAsync.value?.isNotEmpty ?? false;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification History'),
        actions: [
          TextButton(
            onPressed: hasEntries ? db.markAllNotificationsRead : null,
            child: const Text('Mark all read'),
          ),
          IconButton(
            tooltip: 'Clear all',
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: hasEntries ? () => _confirmClearAll(context, db) : null,
          ),
        ],
      ),
      body: notificationsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (entries) {
          if (entries.isEmpty) {
            return const Center(
              child: Text(
                'No price alerts yet. Drops and target hits will appear here.',
                textAlign: TextAlign.center,
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: entries.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final entry = entries[index];
              return _NotificationCard(
                entry: entry,
                onTap: () async {
                  await db.markNotificationRead(entry.id);
                  if (context.mounted) {
                    await context.push(
                      AppRoutes.productDetailsPath(entry.productId),
                    );
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.entry, required this.onTap});

  final NotificationHistoryEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final colorScheme = Theme.of(context).colorScheme;

    final strings = tr(context);
    final isVisual = entry.changeType == AlertChangeType.visualChange;
    final detailLabel = isVisual
        ? strings.visual.notifDetail(percent: entry.newPrice.toStringAsFixed(1))
        : '${SupportedCurrencies.formatPrice(entry.oldPrice, entry.currency)} -> ${SupportedCurrencies.formatPrice(entry.newPrice, entry.currency)}';
    final dateLabel = DateFormat('MMM d, HH:mm')
        .format(DateTime.fromMillisecondsSinceEpoch(entry.timestamp));

    final (label, bgColor, fgColor) = switch (entry.changeType) {
      AlertChangeType.visualChange => (
        strings.visual.notifBadge,
        colorScheme.primaryContainer,
        colorScheme.onPrimaryContainer,
      ),
      AlertChangeType.target => (
        AlertChangeType.target,
        accent.softContainerFor(brightness),
        accent.foregroundFor(brightness),
      ),
      AlertChangeType.rise => (
        AlertChangeType.rise,
        colorScheme.surfaceContainerHigh,
        colorScheme.onSurfaceVariant,
      ),
      _ => (
        AlertChangeType.drop,
        accent.softContainerFor(brightness),
        accent.foregroundFor(brightness),
      ),
    };

    return Card(
      color: entry.isRead ? null : colorScheme.surfaceContainerHigh,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(TrackUpMotion.pillRadius),
              ),
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: fgColor, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                entry.productName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            children: [
              Text(detailLabel, style: context.expressiveText.priceSmall),
              const Spacer(),
              Text(dateLabel, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
