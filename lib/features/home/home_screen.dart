import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_colors.dart';
import '../../app/theme/trackup_motion.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../core/tracking/page_metadata.dart';
import '../../core/tracking/tracking_types.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/product_image_style_store.dart';
import '../../data/preferences/user_preferences.dart';
import '../../i18n/supported_languages.dart';
import '../shared/app_update_sheet.dart';
import '../shared/product_thumbnail.dart';
import 'track_url_bottom_sheet.dart';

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
  static const int _untaggedFolderId = -1;
  static bool _checkedUpdatesThisSession = false;

  WatchlistFilter _selectedFilter = WatchlistFilter.all;
  int? _selectedTagId;
  int? _openFolderTagId;
  final Set<int> _selectedIds = <int>{};
  bool _checkingAll = false;
  int _checkAllCompleted = 0;
  int _checkAllTotal = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _maybeCheckForAppUpdate();
    });
  }

  Future<void> _maybeCheckForAppUpdate() async {
    if (_checkedUpdatesThisSession) return;
    if (!kIsWeb && Platform.environment.containsKey('FLUTTER_TEST')) {
      return;
    }
    _checkedUpdatesThisSession = true;
    final updateService = ref.read(appUpdateServiceProvider);
    unawaited(updateService.clearCachedApks().catchError((_) {}));
    try {
      final enabled = await ref
          .read(backgroundStatusStoreProvider)
          .getAutoCheckUpdates();
      if (!enabled || !mounted) return;
      final update = await updateService.checkForUpdate(ignoreSkipped: false);
      if (update != null && mounted) {
        await showAppUpdateSheet(context, update);
      }
    } catch (_) {
      // Silent failure on automatic background check; manual check reports errors.
    }
  }

  bool get _inSelectionMode => _selectedIds.isNotEmpty;

  Future<void> _runCheckAll(List<Product> items) async {
    final activeCount = items.where((p) => p.isActive && !p.isDeleted).length;
    if (_checkingAll || activeCount == 0) return;
    setState(() {
      _checkingAll = true;
      _checkAllCompleted = 0;
      _checkAllTotal = activeCount;
    });

    try {
      final prefs =
          ref.read(userPreferencesProvider).value ?? const UserPreferences();
      final result = await ref
          .read(headlessPriceCheckerProvider)
          .checkAllActiveProducts(
            prefs: prefs,
            onProgress: (done, total) {
              if (mounted) {
                setState(() {
                  _checkAllCompleted = done;
                  _checkAllTotal = total;
                });
              }
            },
          );
      if (!mounted) return;
      final summary = result.updated == 0 && result.failed == 0
          ? 'All ${result.checked} products are up to date'
          : 'Checked ${result.checked} products · ${result.updated} updated${result.failed > 0 ? ' · ${result.failed} failed' : ''}';
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(summary)));
    } finally {
      if (mounted) {
        setState(() => _checkingAll = false);
      }
    }
  }

  void _toggleSelection(int productId) {
    setState(() {
      if (!_selectedIds.remove(productId)) {
        _selectedIds.add(productId);
      }
    });
  }

  Future<void> _applyBulkActive(bool active) async {
    final ids = _selectedIds.toList(growable: false);
    final db = ref.read(appDatabaseProvider);
    for (final id in ids) {
      await db.toggleProductActive(id, active);
    }
    if (mounted) {
      setState(_selectedIds.clear);
    }
  }

  Future<void> _deleteSelected() async {
    final ids = _selectedIds.toList(growable: false);
    final db = ref.read(appDatabaseProvider);
    for (final id in ids) {
      await db.softDeleteProduct(id);
    }
    if (mounted) {
      setState(_selectedIds.clear);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${ids.length} item(s) moved to trash.')),
      );
    }
  }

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
          (p.isScreenshotTracking &&
                  (p.lastVisualDiffPercent ?? 0) >= p.visualDiffThreshold) ||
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
        filtered.sort((a, b) {
          final aVis = a.isScreenshotTracking;
          final bVis = b.isScreenshotTracking;
          if (aVis != bVis) return aVis ? 1 : -1;
          return a.currentPrice.compareTo(b.currentPrice);
        });
      case WatchlistSortOption.priceHighLow:
        filtered.sort((a, b) {
          final aVis = a.isScreenshotTracking;
          final bVis = b.isScreenshotTracking;
          if (aVis != bVis) return aVis ? 1 : -1;
          return b.currentPrice.compareTo(a.currentPrice);
        });
      case WatchlistSortOption.nameAZ:
        filtered.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
    }
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(activeProductsProvider, (_, next) {
      final list = next.value;
      if (list != null) {
        ref.read(watchlistWidgetSyncProvider).sync(list);
      }
    });

    final productsAsync = ref.watch(activeProductsProvider);
    final initialPrices =
        ref.watch(initialPricesMapProvider).value ?? const <int, double>{};
    final previousPrices =
        ref.watch(previousPricesMapProvider).value ?? const <int, double>{};
    final checkingIds =
        ref.watch(checkingProductIdsProvider).value ?? const <int>{};
    final tags = ref.watch(allTagsProvider).value ?? const <Tag>[];
    final tagMap = ref.watch(productTagIdsMapProvider).value ?? const {};
    final prefs =
        ref.watch(userPreferencesProvider).value ?? const UserPreferences();
    final imageStyles =
        ref.watch(productImageStylesProvider).value ??
        const <int, ProductImageStyle>{};
    final folderView = ref.watch(groupByStoreProvider).value ?? false;
    final sortOption = WatchlistSortOption.fromKey(prefs.sortOption);
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final strings = tr(context);
    final density = context.densityTokens;
    final colorScheme = Theme.of(context).colorScheme;

    String appBarTitle = strings.home.title;
    if (_inSelectionMode) {
      appBarTitle = '${_selectedIds.length} selected';
    } else if (folderView && _openFolderTagId != null) {
      if (_openFolderTagId == _untaggedFolderId) {
        appBarTitle = 'Untagged';
      } else {
        for (final t in tags) {
          if (t.id == _openFolderTagId) {
            appBarTitle = t.name;
            break;
          }
        }
      }
    }
    final isBrandTitle =
        !_inSelectionMode && !(folderView && _openFolderTagId != null);

    return PopScope(
      canPop: !(folderView && _openFolderTagId != null && !_inSelectionMode),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && folderView && _openFolderTagId != null) {
          setState(() => _openFolderTagId = null);
        }
      },
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              leading: _inSelectionMode
                  ? IconButton(
                      tooltip: strings.home.clearSelection,
                      onPressed: () => setState(_selectedIds.clear),
                      icon: const Icon(Icons.close_rounded),
                    )
                  : (folderView && _openFolderTagId != null)
                  ? IconButton(
                      tooltip: strings.home.backToFolders,
                      onPressed: () => setState(() => _openFolderTagId = null),
                      icon: const Icon(Icons.arrow_back_rounded),
                    )
                  : null,
              title: Text(
                appBarTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: isBrandTitle
                    ? Theme.of(context).textTheme.headlineLarge
                    : Theme.of(context).textTheme.titleLarge,
              ),
              actions: _inSelectionMode
                  ? [
                      IconButton(
                        tooltip: strings.home.selectAll,
                        onPressed: () {
                          final visible = _filterAndSort(
                            productsAsync.value ?? const [],
                            tagMap,
                            sortOption,
                          );
                          setState(() {
                            _selectedIds
                              ..clear()
                              ..addAll(visible.map((p) => p.id));
                          });
                        },
                        icon: const Icon(Icons.select_all_rounded),
                      ),
                      IconButton(
                        tooltip: strings.home.pauseSelected,
                        onPressed: () => _applyBulkActive(false),
                        icon: const Icon(Icons.pause_circle_outline_rounded),
                      ),
                      IconButton(
                        tooltip: strings.home.resumeSelected,
                        onPressed: () => _applyBulkActive(true),
                        icon: const Icon(Icons.play_circle_outline_rounded),
                      ),
                      IconButton(
                        tooltip: strings.home.deleteSelected,
                        onPressed: _deleteSelected,
                        icon: Icon(
                          Icons.delete_outline_rounded,
                          color: colorScheme.error,
                        ),
                      ),
                    ]
                  : [
                      IconButton(
                        tooltip: folderView
                            ? strings.home.listView
                            : strings.home.folderView,
                        onPressed: () async {
                          setState(() => _openFolderTagId = null);
                          await ref
                              .read(backgroundStatusStoreProvider)
                              .setGroupByStore(!folderView);
                          ref.invalidate(groupByStoreProvider);
                        },
                        icon: Icon(
                          folderView
                              ? Icons.view_list_rounded
                              : Icons.folder_copy_outlined,
                        ),
                      ),
                      PopupMenuButton<WatchlistSortOption>(
                        tooltip: strings.home.sortWatchlist,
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
                        tooltip: strings.home.notifications,
                        onPressed: () =>
                            context.push(AppRoutes.notificationHistory),
                        icon: Badge(
                          isLabelVisible:
                              (ref
                                      .watch(unreadNotificationCountProvider)
                                      .value ??
                                  0) >
                              0,
                          label: Text(
                            '${ref.watch(unreadNotificationCountProvider).value ?? 0}',
                          ),
                          child: const Icon(Icons.notifications_none_rounded),
                        ),
                      ),
                      IconButton(
                        tooltip: strings.home.settings,
                        onPressed: () => context.push(AppRoutes.settings),
                        icon: const Icon(Icons.settings_outlined),
                      ),
                    ],
            ),
            if (!_inSelectionMode && (productsAsync.value?.isNotEmpty ?? false))
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    density.cardPadding,
                    8,
                    density.cardPadding,
                    4,
                  ),
                  child: _DashboardSummaryCard(
                    products: productsAsync.value!,
                    initialPrices: initialPrices,
                    fallbackCurrency: prefs.currencyCode,
                    checkingAll: _checkingAll,
                    activeCheckingCount: checkingIds.length,
                    checkAllCompleted: _checkAllCompleted,
                    checkAllTotal: _checkAllTotal,
                    onCheckAll: () => _runCheckAll(productsAsync.value!),
                  ),
                ),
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
                          WatchlistFilter.all => strings.home.filterAll,
                          WatchlistFilter.active => strings.home.filterActive,
                          WatchlistFilter.dropped =>
                            strings.home.filterPriceDropped,
                          WatchlistFilter.targetHit =>
                            strings.home.filterTargetHit,
                          WatchlistFilter.errors => strings.home.filterErrors,
                          WatchlistFilter.paused => strings.home.filterPaused,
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
                                        ? strings.home.emptyTitle
                                        : strings.home.noMatchTitle,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall,
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    items.isEmpty
                                        ? strings.home.emptyBody
                                        : strings.home.noMatchBody,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium,
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 20),
                                  if (items.isEmpty)
                                    FilledButton.icon(
                                      onPressed: () =>
                                          showTrackUrlBottomSheet(context),
                                      icon: const Icon(Icons.add_rounded),
                                      label: Text(
                                        strings.home.trackFirstProduct,
                                      ),
                                    )
                                  else
                                    FilledButton.tonal(
                                      onPressed: () => setState(() {
                                        _selectedFilter = WatchlistFilter.all;
                                        _selectedTagId = null;
                                      }),
                                      child: Text(strings.home.resetFilters),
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

                if (folderView) {
                  if (_openFolderTagId == null) {
                    final folders =
                        <({int id, String name, Color color, int count})>[];
                    for (final tag in tags) {
                      final count = filtered
                          .where(
                            (p) => (tagMap[p.id] ?? const <int>{}).contains(
                              tag.id,
                            ),
                          )
                          .length;
                      if (count > 0 || items.isNotEmpty) {
                        folders.add((
                          id: tag.id,
                          name: tag.name,
                          color: Color(tag.colorArgb),
                          count: count,
                        ));
                      }
                    }
                    final untaggedCount = filtered
                        .where((p) => (tagMap[p.id] ?? const <int>{}).isEmpty)
                        .length;
                    if (untaggedCount > 0 || folders.isEmpty) {
                      folders.add((
                        id: _untaggedFolderId,
                        name: 'Untagged',
                        color: colorScheme.primary,
                        count: untaggedCount,
                      ));
                    }

                    return SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        density.cardPadding,
                        8,
                        density.cardPadding,
                        96,
                      ),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: density.listGap,
                          crossAxisSpacing: density.listGap,
                          mainAxisExtent: 108,
                        ),
                        delegate: SliverChildBuilderDelegate((context, idx) {
                          final folder = folders[idx];
                          return Card(
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(
                                TrackUpMotion.heroCardRadius,
                              ),
                              onTap: () =>
                                  setState(() => _openFolderTagId = folder.id),
                              child: Padding(
                                padding: EdgeInsets.all(density.cardPadding),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.folder_rounded,
                                          size: 28,
                                          color: folder.color,
                                        ),
                                        const Spacer(),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: colorScheme
                                                .surfaceContainerHigh,
                                            borderRadius: BorderRadius.circular(
                                              TrackUpMotion.pillRadius,
                                            ),
                                          ),
                                          child: Text(
                                            '${folder.count}',
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelSmall,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      folder.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }, childCount: folders.length),
                      ),
                    );
                  }

                  final folderItems = filtered.where((p) {
                    final pTags = tagMap[p.id] ?? const <int>{};
                    if (_openFolderTagId == _untaggedFolderId) {
                      return pTags.isEmpty;
                    }
                    return pTags.contains(_openFolderTagId);
                  }).toList();

                  if (folderItems.isEmpty) {
                    return SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'No items in this folder',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 12),
                              FilledButton.tonal(
                                onPressed: () =>
                                    setState(() => _openFolderTagId = null),
                                child: const Text('Back to Folders'),
                              ),
                            ],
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
                      itemCount: folderItems.length,
                      separatorBuilder: (_, _) =>
                          SizedBox(height: density.listGap),
                      itemBuilder: (context, index) => _buildProductCard(
                        context,
                        product: folderItems[index],
                        imageStyle:
                            imageStyles[folderItems[index].id] ??
                            ProductImageStyle.defaultStyle,
                        initialPrice: initialPrices[folderItems[index].id],
                        previousPrice: previousPrices[folderItems[index].id],
                        isChecking: checkingIds.contains(folderItems[index].id),
                        brightness: brightness,
                        accent: accent,
                        density: density,
                        colorScheme: colorScheme,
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
                    separatorBuilder: (_, _) =>
                        SizedBox(height: density.listGap),
                    itemBuilder: (context, index) => _buildProductCard(
                      context,
                      product: filtered[index],
                      imageStyle:
                          imageStyles[filtered[index].id] ??
                          ProductImageStyle.defaultStyle,
                      initialPrice: initialPrices[filtered[index].id],
                      previousPrice: previousPrices[filtered[index].id],
                      isChecking: checkingIds.contains(filtered[index].id),
                      brightness: brightness,
                      accent: accent,
                      density: density,
                      colorScheme: colorScheme,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        floatingActionButton: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton.extended(
              heroTag: 'track_product_fab',
              onPressed: () => showTrackUrlBottomSheet(context),
              icon: const Icon(Icons.add_rounded),
              label: Text(strings.home.trackProduct),
            ),
            const SizedBox(width: 12),
            FloatingActionButton(
              heroTag: 'search_watchlist_fab',
              tooltip: strings.home.search,
              onPressed: () => context.push(AppRoutes.search),
              child: const Icon(Icons.search_rounded),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(
    BuildContext context, {
    required Product product,
    required ProductImageStyle imageStyle,
    required double? initialPrice,
    required double? previousPrice,
    required bool isChecking,
    required Brightness brightness,
    required TrackUpAccentTones accent,
    required TrackUpDensity density,
    required ColorScheme colorScheme,
  }) {
    final strings = tr(context);
    final isVisual = product.isScreenshotTracking;
    final visualDiff = product.lastVisualDiffPercent;
    final visualChanged =
        isVisual && (visualDiff ?? 0) >= product.visualDiffThreshold;
    final formatted = isVisual
        ? (visualDiff == null
              ? strings.visual.baseline
              : visualChanged
              ? strings.visual.changedStatus(
                  percent: visualDiff.toStringAsFixed(1),
                )
              : strings.visual.noChangeStatus(
                  percent: visualDiff.toStringAsFixed(1),
                ))
        : SupportedCurrencies.formatPrice(
            product.currentPrice,
            product.currency,
          );
    final brand = DomainBrandHelper.brandNameForUrl(product.url);
    final storeLabel = brand.isNotEmpty
        ? brand
        : (Uri.tryParse(product.url)?.host ?? product.url);
    final statusBadge = _statusBadgeFor(product);
    final isSelected = _selectedIds.contains(product.id);
    final dropFg = brightness == Brightness.dark
        ? const Color(0xFF7BD690)
        : const Color(0xFF066C3F);
    final dropBg = brightness == Brightness.dark
        ? const Color(0xFF183820)
        : const Color(0xFFCFF3D6);
    final riseFg = brightness == Brightness.dark
        ? const Color(0xFFFF9B91)
        : const Color(0xFFB32309);
    final riseBg = brightness == Brightness.dark
        ? const Color(0xFF451E1B)
        : const Color(0xFFFFE0DB);

    Widget buildDeltaBadge({required double baseline, required String suffix}) {
      final diff = product.currentPrice - baseline;
      final absDiff = diff.abs();
      if (absDiff <= 0.01) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(TrackUpMotion.pillRadius),
          ),
          child: Text(
            'Original price',
            style: Theme.of(context).textTheme.labelSmall,
          ),
        );
      }
      final isDrop = diff < 0;
      final pct = baseline > 0 ? (absDiff / baseline) * 100.0 : 0.0;
      final pctText = pct >= 1.0
          ? '${pct.toStringAsFixed(0)}%'
          : '${pct.toStringAsFixed(1)}%';
      final fg = isDrop ? dropFg : riseFg;
      final bg = isDrop ? dropBg : riseBg;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(TrackUpMotion.pillRadius),
        ),
        child: Text(
          '${isDrop ? '▼' : '▲'} $pctText $suffix',
          style: Theme.of(context).textTheme.labelSmall
              ?.copyWith(color: fg, fontWeight: FontWeight.w600),
        ),
      );
    }

    final initialDeltaBadge = !isVisual && initialPrice != null
        ? buildDeltaBadge(baseline: initialPrice, suffix: 'added')
        : null;
    final hasPrevDelta =
        !isVisual &&
        previousPrice != null &&
        (product.currentPrice - previousPrice).abs() > 0.01 &&
        (initialPrice == null || (previousPrice - initialPrice).abs() > 0.01);
    final prevDeltaBadge = hasPrevDelta
        ? buildDeltaBadge(baseline: previousPrice, suffix: 'prev')
        : null;

    final hasFooter =
        isChecking ||
        isVisual ||
        statusBadge != null ||
        initialDeltaBadge != null ||
        prevDeltaBadge != null ||
        (!isVisual && product.targetPrice != null);

    return Card(
      clipBehavior: Clip.antiAlias,
      color: isSelected ? accent.softContainerFor(brightness) : null,
      shape: TrackUpMotion.heroCardShape(
        borderColor: isSelected
            ? accent.foregroundFor(brightness)
            : colorScheme.outline,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(TrackUpMotion.heroCardRadius),
        onLongPress: () => _toggleSelection(product.id),
        onTap: () {
          if (_inSelectionMode) {
            _toggleSelection(product.id);
          } else {
            context.push(AppRoutes.productDetailsPath(product.id));
          }
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(density.cardPadding),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      if (_inSelectionMode) ...[
                        Icon(
                          isSelected
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          color: isSelected
                              ? accent.foregroundFor(brightness)
                              : colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 12),
                      ] else ...[
                        ProductThumbnail(
                          imageUrl: product.imageUrl,
                          style: imageStyle,
                          size: 56,
                          borderRadius: 12,
                          placeholderText: product.name,
                        ),
                        const SizedBox(width: 12),
                      ],
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              storeLabel,
                              style: Theme.of(context).textTheme.labelMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              product.name,
                              style: Theme.of(context).textTheme.titleMedium,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (product.isHighPriority) ...[
                            Tooltip(
                              message: strings.alarm.title,
                              child: Icon(
                                Icons.alarm_on_rounded,
                                size: 16,
                                color: accent.foregroundFor(brightness),
                              ),
                            ),
                            const SizedBox(height: 6),
                          ],
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isVisual && !visualChanged
                                  ? colorScheme.surfaceContainerHigh
                                  : accent.softContainerFor(brightness),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              formatted,
                              style: isVisual
                                  ? Theme.of(context).textTheme.labelLarge
                                        ?.copyWith(
                                          color: visualChanged
                                              ? accent.foregroundFor(brightness)
                                              : colorScheme.onSurfaceVariant,
                                          fontWeight: FontWeight.w700,
                                        )
                                  : context.expressiveText.priceMedium.copyWith(
                                      color: accent.foregroundFor(brightness),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (hasFooter) ...[
                    const SizedBox(height: 10),
                    Divider(
                      height: 1,
                      thickness: 1,
                      color: colorScheme.outline.withValues(alpha: 0.45),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              if (isChecking)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: accent.softContainerFor(brightness),
                                    borderRadius: BorderRadius.circular(
                                      TrackUpMotion.pillRadius,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                        width: 12,
                                        height: 12,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: accent.foregroundFor(
                                            brightness,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Checking...',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: accent.foregroundFor(
                                                brightness,
                                              ),
                                            ),
                                      ),
                                    ],
                                  ),
                                )
                              else if (statusBadge != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colorScheme.surfaceContainerHigh,
                                    borderRadius: BorderRadius.circular(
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
                              if (isVisual)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colorScheme.secondaryContainer,
                                    borderRadius: BorderRadius.circular(
                                      TrackUpMotion.pillRadius,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.screenshot_rounded,
                                        size: 12,
                                        color: colorScheme.onSecondaryContainer,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        strings.visual.badge,
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall
                                            ?.copyWith(
                                              color: colorScheme
                                                  .onSecondaryContainer,
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ?initialDeltaBadge,
                            ],
                          ),
                        ),
                        if (prevDeltaBadge != null ||
                            product.targetPrice != null) ...[
                          const SizedBox(width: 8),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ?prevDeltaBadge,
                              if (prevDeltaBadge != null &&
                                  product.targetPrice != null)
                                const SizedBox(width: 8),
                              if (product.targetPrice != null)
                                Text(
                                  'Target ${SupportedCurrencies.formatPrice(product.targetPrice!, product.currency)}',
                                  style: context.expressiveText.priceSmall
                                      .copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
            if (isChecking) const LinearProgressIndicator(minHeight: 2.5),
          ],
        ),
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

class _DashboardSummaryCard extends StatelessWidget {
  const _DashboardSummaryCard({
    required this.products,
    required this.initialPrices,
    required this.fallbackCurrency,
    required this.checkingAll,
    required this.activeCheckingCount,
    required this.checkAllCompleted,
    required this.checkAllTotal,
    required this.onCheckAll,
  });

  final List<Product> products;
  final Map<int, double> initialPrices;
  final String fallbackCurrency;
  final bool checkingAll;
  final int activeCheckingCount;
  final int checkAllCompleted;
  final int checkAllTotal;
  final VoidCallback onCheckAll;

  String _formatLastChecked(int? timestampMs) {
    if (timestampMs == null || timestampMs <= 0) return 'Not yet';
    final diff = DateTime.now().difference(
      DateTime.fromMillisecondsSinceEpoch(timestampMs),
    );
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return DateFormat('MMM d')
        .format(DateTime.fromMillisecondsSinceEpoch(timestampMs));
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final colorScheme = Theme.of(context).colorScheme;

    String? savingsCurrency;
    var dropsCount = 0;
    int? latestCheckMs;

    for (final p in products) {
      final baseline = initialPrices[p.id] ?? p.currentPrice;
      if (baseline - p.currentPrice > 0.01) {
        dropsCount++;
        savingsCurrency ??= p.currency;
      }
      if (p.lastChecked != null) {
        latestCheckMs = latestCheckMs == null
            ? p.lastChecked
            : math.max(latestCheckMs, p.lastChecked!);
      }
    }

    final displayCurrency = savingsCurrency ?? fallbackCurrency;
    var totalSaved = 0.0;
    for (final p in products) {
      if (p.currency != displayCurrency) continue;
      final baseline = initialPrices[p.id] ?? p.currentPrice;
      if (baseline > p.currentPrice) {
        totalSaved += baseline - p.currentPrice;
      }
    }

    final activeCount = products
        .where((p) => p.isActive && !p.isDeleted)
        .length;
    final isBusy = checkingAll || activeCheckingCount > 0;
    final progressValue = checkingAll && checkAllTotal > 0
        ? (checkAllCompleted / checkAllTotal).clamp(0.0, 1.0)
        : null;

    return Card(
      shape: TrackUpMotion.heroCardShape(borderColor: colorScheme.outline),
      child: Padding(
        padding: EdgeInsets.all(context.densityTokens.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr(context).home.totalSaved,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        SupportedCurrencies.formatPrice(
                          totalSaved,
                          displayCurrency,
                        ),
                        style: context.expressiveText.priceLarge.copyWith(
                          color: totalSaved > 0
                              ? accent.foregroundFor(brightness)
                              : colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: (isBusy || activeCount == 0) ? null : onCheckAll,
                  style: FilledButton.styleFrom(
                    backgroundColor: accent.softContainerFor(brightness),
                    foregroundColor: accent.foregroundFor(brightness),
                  ),
                  icon: isBusy
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.sync_rounded, size: 18),
                  label: Text(
                    checkingAll
                        ? '$checkAllCompleted/$checkAllTotal'
                        : activeCheckingCount > 0
                        ? tr(context).home.checking
                        : tr(context).home.checkAll,
                  ),
                ),
              ],
            ),
            if (isBusy) ...[
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(TrackUpMotion.pillRadius),
                child: LinearProgressIndicator(value: progressValue),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _DashboardStatTile(
                    label: tr(context).home.tracked,
                    value: '${products.length}',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _DashboardStatTile(
                    label: tr(context).home.priceDrops,
                    value: '$dropsCount',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _DashboardStatTile(
                    label: tr(context).home.lastCheck,
                    value: _formatLastChecked(latestCheckMs),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardStatTile extends StatelessWidget {
  const _DashboardStatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: colorScheme.onSurfaceVariant),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: Theme.of(context).textTheme.titleSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
