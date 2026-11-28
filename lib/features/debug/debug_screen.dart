import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_theme.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';

/// Internal diagnostics panel for inspecting watchlist counts, dispatching a
/// sample alert notification, and replaying onboarding.
class DebugScreen extends ConsumerWidget {
  const DebugScreen({super.key});

  Future<void> _sendTestAlert(BuildContext context, WidgetRef ref) async {
    final db = ref.read(appDatabaseProvider);
    final prefs =
        ref.read(userPreferencesProvider).value ?? const UserPreferences();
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

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Test price drop alert logged.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeCount = ref.watch(activeProductsProvider).value?.length ?? 0;
    final trashedCount = ref.watch(deletedProductsProvider).value?.length ?? 0;
    final unreadCount = ref.watch(unreadNotificationCountProvider).value ?? 0;
    final prefs =
        ref.watch(userPreferencesProvider).value ?? const UserPreferences();

    return Scaffold(
      appBar: AppBar(title: const Text('Debug Tools')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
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
                    '${prefs.checkIntervalMinutes}m',
                    style: context.expressiveText.priceSmall,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => _sendTestAlert(context, ref),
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
        ],
      ),
    );
  }
}
