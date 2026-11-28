import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';

enum WatchlistFilter { all, active, dropped, targetHit, errors, paused }

enum WatchlistSortOption {
  dateAddedNewest('DATE_ADDED_NEWEST', 'Newest First'),
  dateAddedOldest('DATE_ADDED_OLDEST', 'Oldest First'),
  priceLowHigh('PRICE_LOW_HIGH', 'Price: Low to High'),
  priceHighLow('PRICE_HIGH_LOW', 'Price: High to Low'),
  nameAZ('NAME_A_Z', 'Name (A–Z)');

  const WatchlistSortOption(this.key, this.label);
  final String key;
  final String label;

  static WatchlistSortOption fromKey(String key) {
    for (final option in values) {
      if (option.key == key) return option;
    }
    return dateAddedNewest;
  }
}

/// Watchlist home screen built with Material 3 Expressive surface roles,
/// Archivo Black display branding, persisted sorting, status + tag filters,
/// and tabular prices.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  WatchlistFilter _selectedFilter = WatchlistFilter.all;
  int? _selectedTagId;

  List<Product> _filterAndSort(
    List<Product> items,
    Map<int, Set<int>> tagMap,
    WatchlistSortOption sortOption,
  ) {
    final filtered = items.where((p) {
      if (_selectedTagId != null) {
        final tags = tagMap[p.id] ?? const <int>{};
        if (!tags.contains(_selectedTagId)) return false;
      }
      return switch (_selectedFilter) {
        WatchlistFilter.all => true,
        WatchlistFilter.active => p.isActive,
        WatchlistFilter.dropped =>
          p.pendingPrice != null ||
              (p.targetPrice != null && p.currentPrice <= p.targetPrice!),
        WatchlistFilter.targetHit =>
          p.targetPrice != null && p.currentPrice <= p.targetPrice!,
        WatchlistFilter.errors =>
          p.failureReason != null && p.failureReason!.isNotEmpty,
        WatchlistFilter.paused => !p.isActive,
      };
    }).toList();

    switch (sortOption) {
      case WatchlistSortOption.dateAddedNewest:
        filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case WatchlistSortOption.dateAddedOldest:
        filtered.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      case WatchlistSortOption.priceLowHigh:
        filtered.sort((a, b) => a.currentPrice.compareTo(b.currentPrice));
      case WatchlistSortOption.priceHighLow:
        filtered.sort((a, b) => b.currentPrice.compareTo(a.currentPrice));
      case WatchlistSortOption.nameAZ:
        filtered.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
    }
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(activeProductsProvider);
    final tags = ref.watch(allTagsProvider).value ?? const <Tag>[];
    final tagMap = ref.watch(productTagIdsMapProvider).value ?? const {};
    final prefs =
        ref.watch(userPreferencesProvider).value ?? const UserPreferences();
    final sortOption = WatchlistSortOption.fromKey(prefs.sortOption);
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
              if (!prefs.isPremium)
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
              PopupMenuButton<WatchlistSortOption>(
                tooltip: 'Sort Watchlist',
                icon: const Icon(Icons.sort_rounded),
                initialValue: sortOption,
                onSelected: (opt) => ref
                    .read(userPreferencesProvider.notifier)
                    .setSortOption(opt.key),
                itemBuilder: (context) => [
                  for (final option in WatchlistSortOption.values)
                    PopupMenuItem(
                      value: option,
                      child: Row(
                        children: [
                          if (option == sortOption)
                            Icon(
                              Icons.check_rounded,
                              size: 18,
                              color: colorScheme.primary,
                            )
                          else
                            const SizedBox(width: 18),
                          const SizedBox(width: 8),
                          Text(option.label),
                        ],
                      ),
                    ),
                ],
              ),
              IconButton(
                tooltip: 'Notifications',
                onPressed: () => context.push(AppRoutes.notificationHistory),
                icon: Badge(
                  isLabelVisible:
                      (ref.watch(unreadNotificationCountProvider).value ?? 0) >
                      0,
                  label: Text(
                    '${ref.watch(unreadNotificationCountProvider).value ?? 0}',
                  ),
                  child: const Icon(Icons.notifications_none_rounded),
                ),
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
                        WatchlistFilter.errors => 'Errors',
                        WatchlistFilter.paused => 'Paused',
                      }),
                      onSelected: (_) {
                        setState(() => _selectedFilter = filter);
                      },
                    ),
                    const SizedBox(width: 8),
                  ],
                  if (tags.isNotEmpty) ...[
                    const SizedBox(width: 4),
                    for (final tag in tags) ...[
                      FilterChip(
                        selected: _selectedTagId == tag.id,
                        avatar: CircleAvatar(
                          backgroundColor: Color(tag.colorArgb),
                          radius: 6,
                        ),
                        label: Text(tag.name),
                        onSelected: (selected) {
                          setState(
                            () => _selectedTagId = selected ? tag.id : null,
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                    ],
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
              final filtered = _filterAndSort(items, tagMap, sortOption);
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
                                if (items.isEmpty)
                                  FilledButton.icon(
                                    onPressed: () =>
                                        context.push(AppRoutes.addProduct),
                                    icon: const Icon(Icons.add_rounded),
                                    label: const Text('Track First Product'),
                                  )
                                else
                                  FilledButton.tonal(
                                    onPressed: () => setState(() {
                                      _selectedFilter = WatchlistFilter.all;
                                      _selectedTagId = null;
                                    }),
                                    child: const Text('Reset Filters'),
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
                    final statusBadge = _statusBadgeFor(product);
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
                                    if (product.targetPrice != null ||
                                        statusBadge != null) ...[
                                      const SizedBox(height: 8),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 4,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          if (statusBadge != null)
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                    vertical: 3,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: colorScheme
                                                    .surfaceContainerHigh,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      TrackUpMotion.pillRadius,
                                                    ),
                                              ),
                                              child: Text(
                                                statusBadge,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall,
                                              ),
                                            ),
                                          if (product.targetPrice != null)
                                            Text(
                                              'Target ${SupportedCurrencies.formatPrice(product.targetPrice!, product.currency)}',
                                              style: context
                                                  .expressiveText
                                                  .priceSmall
                                                  .copyWith(
                                                    color: colorScheme
                                                        .onSurfaceVariant,
                                                  ),
                                            ),
                                        ],
                                      ),
                                    ],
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

  String? _statusBadgeFor(Product p) {
    if (p.pendingPrice != null) return 'Confirming drop';
    if (p.isOutOfStock) return 'Out of stock';
    if (p.targetPrice != null && p.currentPrice <= p.targetPrice!) {
      return 'Target hit';
    }
    if (p.failureReason != null && p.failureReason!.isNotEmpty) return 'Retry';
    if (!p.isActive) return 'Paused';
    return null;
  }
}
