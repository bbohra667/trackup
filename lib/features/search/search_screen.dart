import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../data/database/app_database.dart';

/// Instant watchlist search across product titles, notes, URLs, and tags.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchController = TextEditingController();
  int? _selectedTagId;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = ref.watch(activeProductsProvider).value ?? const [];
    final tags = ref.watch(allTagsProvider).value ?? const <Tag>[];
    final tagMap = ref.watch(productTagIdsMapProvider).value ?? const {};
    final query = _searchController.text.trim().toLowerCase();

    final matches = products.where((product) {
      if (_selectedTagId != null) {
        final productTags = tagMap[product.id] ?? const <int>{};
        if (!productTags.contains(_selectedTagId)) return false;
      }
      if (query.isEmpty) return true;
      return product.name.toLowerCase().contains(query) ||
          product.url.toLowerCase().contains(query) ||
          product.notes.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Watchlist')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchController,
              autofocus: true,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search_rounded),
                hintText: 'Search by title, notes, or domain...',
                border: const OutlineInputBorder(),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close_rounded),
                      ),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          if (tags.isNotEmpty)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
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
              ),
            ),
          Expanded(
            child: matches.isEmpty
                ? Center(
                    child: Text(
                      products.isEmpty
                          ? 'No tracked items yet.'
                          : 'No items match your search.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: matches.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final product = matches[index];
                      return Card(
                        child: ListTile(
                          title: Text(
                            product.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            Uri.tryParse(product.url)?.host ?? product.url,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Text(
                            SupportedCurrencies.formatPrice(
                              product.currentPrice,
                              product.currency,
                            ),
                            style: context.expressiveText.priceMedium,
                          ),
                          onTap: () => context.push(
                            AppRoutes.productDetailsPath(product.id),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
