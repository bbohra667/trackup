import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../core/tracking/screenshot_diff_service.dart';
import '../../core/tracking/tracking_types.dart';
import '../../data/database/app_database.dart';
import '../../i18n/supported_languages.dart';

/// Soft-deleted products bin with one-tap Restore and permanent Delete dialog.
class RecentlyDeletedScreen extends ConsumerWidget {
  const RecentlyDeletedScreen({super.key});

  Future<void> _confirmPermanentDelete(
    BuildContext context,
    WidgetRef ref,
    Product product,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Permanently'),
        content: Text(
          'Permanently erase "${product.name}" and its price history?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('CANCEL'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('DELETE'),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      await ref.read(appDatabaseProvider).hardDeleteProduct(product.id);
      await ScreenshotStore().deleteForProduct(product.id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deletedAsync = ref.watch(deletedProductsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Recently Deleted')),
      body: deletedAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (items) {
          if (items.isEmpty) {
            return const Center(child: Text('Trash is empty.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final product = items[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              style: Theme.of(context).textTheme.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product.isScreenshotTracking
                                  ? tr(context).visual.visualWatch
                                  : SupportedCurrencies.formatPrice(
                                      product.currentPrice,
                                      product.currency,
                                    ),
                              style: context.expressiveText.priceSmall,
                            ),
                          ],
                        ),
                      ),
                      FilledButton.tonal(
                        onPressed: () => ref
                            .read(appDatabaseProvider)
                            .restoreProduct(product.id),
                        child: const Text('Restore'),
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        tooltip: 'Delete Permanently',
                        icon: const Icon(Icons.delete_forever_outlined),
                        onPressed: () =>
                            _confirmPermanentDelete(context, ref, product),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
