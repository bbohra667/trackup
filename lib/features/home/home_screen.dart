import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../data/database/app_database.dart';

enum WatchlistFilter { all, active, dropped, targetHit, paused }

/// Watchlist home screen built with Material 3 Expressive surface roles,
/// Archivo Black display branding, animated filter pills, and tabular prices.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  WatchlistFilter _selectedFilter = WatchlistFilter.all;

  List<Product> _applyFilter(List<Product> items) {
    return switch (_selectedFilter) {
      WatchlistFilter.all => items,
      WatchlistFilter.active => items.where((p) => p.isActive).toList(),
      WatchlistFilter.dropped =>
        items
            .where(
              (p) =>
                  p.pendingPrice != null ||
                  (p.targetPrice != null && p.currentPrice <= p.targetPrice!),
            )
            .toList(),
      WatchlistFilter.targetHit =>
        items
            .where(
              (p) => p.targetPrice != null && p.currentPrice <= p.targetPrice!,
            )
            .toList(),
      WatchlistFilter.paused => items.where((p) => !p.isActive).toList(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(activeProductsProvider);
    final prefs = ref.watch(userPreferencesProvider).value;
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final density = context.densityTokens;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: Text(
              'TrackUp',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            actions: [
              if (!(prefs?.isPremium ?? false))
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: ActionChip(
                    avatar: Icon(
                      Icons.workspace_premium_rounded,
                      size: 16,
                      color: accent.foregroundFor(brightness),
                    ),
                    backgroundColor: accent.softContainerFor(brightness),
                    side: BorderSide.none,
                    label: Text(
                      'PRO',
                      style: context.expressiveText.labelMedium.copyWith(
                        color: accent.foregroundFor(brightness),
                      ),
                    ),
                    onPressed: () =>
                        context.push('${AppRoutes.premium}?source=home'),
                  ),
                ),
              IconButton(
                tooltip: 'Search',
                onPressed: () => context.push(AppRoutes.search),
                icon: const Icon(Icons.search_rounded),
              ),
              IconButton(
                tooltip: 'Notifications',
                onPressed: () => context.push(AppRoutes.notificationHistory),
                icon: const Icon(Icons.notifications_none_rounded),
              ),
              IconButton(
                tooltip: 'Settings',
                onPressed: () => context.push(AppRoutes.settings),
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(
                horizontal: density.cardPadding,
                vertical: 8,
              ),
              child: Row(
                children: [
                  for (final filter in WatchlistFilter.values) ...[
                    FilterChip(
                      selected: _selectedFilter == filter,
                      showCheckmark: false,
                      selectedColor: accent.softContainerFor(brightness),
                      label: Text(switch (filter) {
                        WatchlistFilter.all => 'All',
                        WatchlistFilter.active => 'Active',
                        WatchlistFilter.dropped => 'Price Dropped',
                        WatchlistFilter.targetHit => 'Target Hit',
                        WatchlistFilter.paused => 'Paused',
                      }),
                      onSelected: (_) {
                        setState(() => _selectedFilter = filter);
                      },
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
          ),
          productsAsync.when(
            loading: () => const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (err, _) => SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('Unable to load watchlist: $err'),
                ),
              ),
            ),
            data: (items) {
              final filtered = _applyFilter(items);
              if (filtered.isEmpty) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: EdgeInsets.all(density.cardPadding),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CircleAvatar(
                                  radius: 30,
                                  backgroundColor: accent.softContainerFor(
                                    brightness,
                                  ),
                                  child: Icon(
                                    Icons.price_check_rounded,
                                    size: 32,
                                    color: accent.foregroundFor(brightness),
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  items.isEmpty
                                      ? 'Your watchlist is ready'
                                      : 'No matching items',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  items.isEmpty
                                      ? 'Add any store link and tap the price on the page to start private, on-device price monitoring.'
                                      : 'Try switching filters or clearing your active selection.',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 20),
                                FilledButton.icon(
                                  onPressed: () =>
                                      context.push(AppRoutes.addProduct),
                                  icon: const Icon(Icons.add_rounded),
                                  label: const Text('Track First Product'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }

              return SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  density.cardPadding,
                  8,
                  density.cardPadding,
                  96,
                ),
                sliver: SliverList.separated(
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => SizedBox(height: density.listGap),
                  itemBuilder: (context, index) {
                    final product = filtered[index];
                    final formatted = SupportedCurrencies.formatPrice(
                      product.currentPrice,
                      product.currency,
                    );
                    final host = Uri.tryParse(product.url)?.host ?? product.url;
                    return Card(
                      shape: TrackUpMotion.heroCardShape(
                        borderColor: colorScheme.outline,
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(
                          TrackUpMotion.heroCardRadius,
                        ),
                        onTap: () => context.push(
                          AppRoutes.productDetailsPath(product.id),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(density.cardPadding),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      host,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      product.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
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
                                  style: context.expressiveText.priceMedium
                                      .copyWith(
                                        color: accent.foregroundFor(brightness),
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.addProduct),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Track Price'),
      ),
    );
  }
}
