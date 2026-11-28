import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../core/tracking/headless_price_checker.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';

/// Displays tracked price metrics, interactive `fl_chart` price history,
/// quarantine/out-of-stock status banners, and edit/recapture/trash actions.
class ProductDetailsScreen extends ConsumerWidget {
  const ProductDetailsScreen({super.key, required this.productId});

  final int productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsync = ref.watch(productByIdProvider(productId));
    final history =
        ref.watch(priceHistoryProvider(productId)).value ??
        const <PriceHistoryEntry>[];
    final tags =
        ref.watch(productTagsProvider(productId)).value ?? const <Tag>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          if (productAsync.value != null)
            IconButton(
              tooltip: 'Edit Product',
              onPressed: () =>
                  context.push(AppRoutes.editProductPath(productId)),
              icon: const Icon(Icons.edit_outlined),
            ),
        ],
      ),
      body: productAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error loading item: $err')),
        data: (product) {
          if (product == null) {
            return Center(
              child: FilledButton.tonal(
                onPressed: () => context.go(AppRoutes.home),
                child: const Text('Product not found — Back Home'),
              ),
            );
          }
          return _ProductDetailsBody(
            product: product,
            history: history,
            tags: tags,
            retentionDays: 365,
          );
        },
      ),
    );
  }
}

class _ProductDetailsBody extends ConsumerWidget {
  const _ProductDetailsBody({
    required this.product,
    required this.history,
    required this.tags,
    required this.retentionDays,
  });

  final Product product;
  final List<PriceHistoryEntry> history;
  final List<Tag> tags;
  final int retentionDays;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final density = context.densityTokens;
    final colorScheme = Theme.of(context).colorScheme;
    final db = ref.read(appDatabaseProvider);

    final cutoffMs = DateTime.now()
        .subtract(Duration(days: retentionDays))
        .millisecondsSinceEpoch;
    final windowedHistory = history
        .where((e) => e.timestamp >= cutoffMs)
        .toList();

    final prices = windowedHistory.isEmpty
        ? [product.currentPrice]
        : windowedHistory.map((e) => e.price).toList();
    final lowPrice = prices.reduce(math.min);
    final highPrice = prices.reduce(math.max);
    final host = Uri.tryParse(product.url)?.host ?? product.url;

    return ListView(
      padding: EdgeInsets.all(density.cardPadding),
      children: [
        Card(
          child: Padding(
            padding: EdgeInsets.all(density.cardPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(host, style: Theme.of(context).textTheme.labelMedium),
                const SizedBox(height: 6),
                Text(
                  product.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                if (tags.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      for (final tag in tags)
                        Chip(
                          avatar: CircleAvatar(
                            backgroundColor: Color(tag.colorArgb),
                            radius: 6,
                          ),
                          label: Text(tag.name),
                        ),
                    ],
                  ),
                ],
                if (product.notes.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    product.notes,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
        ),
        if (product.pendingPrice != null ||
            product.isOutOfStock ||
            (product.failureReason?.isNotEmpty ?? false)) ...[
          SizedBox(height: density.listGap),
          Card(
            color: accent.softContainerFor(brightness),
            child: Padding(
              padding: EdgeInsets.all(density.cardPadding),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: accent.foregroundFor(brightness),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      product.pendingPrice != null
                          ? 'Unusual reading (${SupportedCurrencies.formatPrice(product.pendingPrice!, product.currency)}) quarantined for confirmation check.'
                          : product.isOutOfStock
                          ? 'Currently out of stock on the store page.'
                          : product.failureReason!,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: accent.foregroundFor(brightness)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        SizedBox(height: density.listGap),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: density.listGap,
          crossAxisSpacing: density.listGap,
          childAspectRatio: 2.1,
          children: [
            _MetricCard(
              label: 'Current',
              value: SupportedCurrencies.formatPrice(
                product.currentPrice,
                product.currency,
              ),
              highlight: true,
            ),
            _MetricCard(
              label: 'Target',
              value: product.targetPrice != null
                  ? SupportedCurrencies.formatPrice(
                      product.targetPrice!,
                      product.currency,
                    )
                  : 'Not set',
            ),
            _MetricCard(
              label: 'Lowest (${retentionDays}d)',
              value: SupportedCurrencies.formatPrice(
                lowPrice,
                product.currency,
              ),
            ),
            _MetricCard(
              label: 'Highest (${retentionDays}d)',
              value: SupportedCurrencies.formatPrice(
                highPrice,
                product.currency,
              ),
            ),
          ],
        ),
        SizedBox(height: density.listGap),
        Card(
          child: Padding(
            padding: EdgeInsets.all(density.cardPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Price History (${retentionDays}d)',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: windowedHistory.length < 2
                      ? Center(
                          child: Text(
                            windowedHistory.isEmpty
                                ? 'History points appear after checks run.'
                                : '1 reading logged — next check plots the trend curve.',
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        )
                      : _PriceLineChart(
                          entries: windowedHistory,
                          currencyCode: product.currency,
                          targetPrice: product.targetPrice,
                          lineColor: accent.foregroundFor(brightness),
                          fillColor: accent
                              .softContainerFor(brightness)
                              .withValues(alpha: 0.45),
                          gridColor: colorScheme.outline,
                          textColor: colorScheme.onSurfaceVariant,
                        ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: density.listGap),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            FilledButton.icon(
              onPressed: () async {
                final prefs =
                    ref.read(userPreferencesProvider).value ??
                    const UserPreferences();
                final outcome = await ref
                    .read(headlessPriceCheckerProvider)
                    .checkProduct(product.id, prefs: prefs);
                if (!context.mounted) return;
                final message = switch (outcome) {
                  CheckOutcome.updated => 'Price check completed — updated.',
                  CheckOutcome.quarantined =>
                    'Unusual drop quarantined for 10m confirmation.',
                  CheckOutcome.unchanged => 'Price unchanged.',
                  CheckOutcome.failed =>
                    'Check failed — tap Recapture if the page changed.',
                  CheckOutcome.skipped => 'Product is paused.',
                };
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message)));
              },
              icon: const Icon(Icons.sync_rounded),
              label: const Text('Check Now'),
            ),
            FilledButton.tonalIcon(
              onPressed: () async {
                double? previousPrice;
                for (var i = history.length - 1; i >= 0; i--) {
                  if ((history[i].price - product.currentPrice).abs() > 0.009) {
                    previousPrice = history[i].price;
                    break;
                  }
                }
                await ref
                    .read(dealCardRendererProvider)
                    .shareDealCard(
                      productName: product.name,
                      url: product.url,
                      currentPrice: product.currentPrice,
                      currencyCode: product.currency,
                      previousPrice: previousPrice,
                      accent: accent,
                    );
              },
              icon: const Icon(Icons.share_outlined),
              label: const Text('Share Deal'),
            ),
            FilledButton.tonalIcon(
              onPressed: () {
                final uri = Uri(
                  path: AppRoutes.webview,
                  queryParameters: {
                    'url': product.url,
                    'productId': product.id.toString(),
                  },
                );
                context.push(uri.toString());
              },
              icon: const Icon(Icons.my_location_rounded),
              label: const Text('Recapture'),
            ),
            OutlinedButton.icon(
              onPressed: () {
                final uri = Uri.tryParse(product.url);
                if (uri != null) {
                  launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
              icon: const Icon(Icons.open_in_new_rounded),
              label: const Text('Open Store'),
            ),
            OutlinedButton.icon(
              onPressed: () =>
                  db.toggleProductActive(product.id, !product.isActive),
              icon: Icon(
                product.isActive
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
              ),
              label: Text(product.isActive ? 'Pause' : 'Resume'),
            ),
            OutlinedButton.icon(
              onPressed: () async {
                await db.softDeleteProduct(product.id);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${product.name} moved to Recently Deleted',
                      ),
                    ),
                  );
                  context.go(AppRoutes.home);
                }
              },
              icon: Icon(
                Icons.delete_outline_rounded,
                color: colorScheme.error,
              ),
              label: Text('Delete', style: TextStyle(color: colorScheme.error)),
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    return Card(
      color: highlight ? accent.softContainerFor(brightness) : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label, style: Theme.of(context).textTheme.labelMedium),
            const SizedBox(height: 4),
            Text(
              value,
              style: context.expressiveText.priceMedium.copyWith(
                color: highlight ? accent.foregroundFor(brightness) : null,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceLineChart extends StatelessWidget {
  const _PriceLineChart({
    required this.entries,
    required this.currencyCode,
    required this.targetPrice,
    required this.lineColor,
    required this.fillColor,
    required this.gridColor,
    required this.textColor,
  });

  final List<PriceHistoryEntry> entries;
  final String currencyCode;
  final double? targetPrice;
  final Color lineColor;
  final Color fillColor;
  final Color gridColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    final spots = [
      for (var i = 0; i < entries.length; i++)
        FlSpot(i.toDouble(), entries[i].price),
    ];

    final allValues = [...entries.map((e) => e.price), ?targetPrice];
    final minVal = allValues.reduce(math.min);
    final maxVal = allValues.reduce(math.max);
    final padding = math.max(1.0, (maxVal - minVal) * 0.15);

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: (entries.length - 1).toDouble(),
        minY: math.max(0.0, minVal - padding),
        maxY: maxVal + padding,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) =>
              FlLine(color: gridColor.withValues(alpha: 0.4), strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 52,
              getTitlesWidget: (val, _) => Text(
                SupportedCurrencies.formatPrice(val, currencyCode),
                style: TextStyle(fontSize: 10, color: textColor),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: math.max(1, (entries.length / 3).floorToDouble()),
              getTitlesWidget: (val, _) {
                final idx = val.round().clamp(0, entries.length - 1);
                final dt = DateTime.fromMillisecondsSinceEpoch(
                  entries[idx].timestamp,
                );
                return Text(
                  DateFormat('MM/dd').format(dt),
                  style: TextStyle(fontSize: 10, color: textColor),
                );
              },
            ),
          ),
        ),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            if (targetPrice != null)
              HorizontalLine(
                y: targetPrice!,
                color: lineColor.withValues(alpha: 0.65),
                strokeWidth: 1.5,
                dashArray: [6, 4],
              ),
          ],
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => lineColor,
            getTooltipItems: (touched) => touched
                .map(
                  (spot) => LineTooltipItem(
                    SupportedCurrencies.formatPrice(spot.y, currencyCode),
                    const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: lineColor,
            barWidth: 3,
            dotData: FlDotData(show: entries.length <= 12),
            belowBarData: BarAreaData(show: true, color: fillColor),
          ),
        ],
      ),
    );
  }
}
