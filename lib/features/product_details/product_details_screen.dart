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

class _ProductDetailsBody extends ConsumerStatefulWidget {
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
  ConsumerState<_ProductDetailsBody> createState() =>
      _ProductDetailsBodyState();
}

class _ProductDetailsBodyState extends ConsumerState<_ProductDetailsBody> {
  String _activeTab = 'history';
  String _logFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final history = widget.history;
    final tags = widget.tags;
    final retentionDays = widget.retentionDays;
    final watchLogs =
        ref.watch(watchLogsProvider(product.id)).value ??
        const <WatchLogEntry>[];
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
        SizedBox(
          width: double.infinity,
          child: SegmentedButton<String>(
            segments: const [
              ButtonSegment(
                value: 'history',
                icon: Icon(Icons.show_chart_rounded),
                label: Text('Price History'),
              ),
              ButtonSegment(
                value: 'logs',
                icon: Icon(Icons.receipt_long_rounded),
                label: Text('Watch Log'),
              ),
            ],
            selected: {_activeTab},
            onSelectionChanged: (sel) => setState(() => _activeTab = sel.first),
          ),
        ),
        SizedBox(height: density.listGap),
        if (_activeTab == 'history')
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
          )
        else
          _WatchLogSection(
            logs: watchLogs,
            currencyCode: product.currency,
            filter: _logFilter,
            onFilterChanged: (next) => setState(() => _logFilter = next),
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

class _WatchLogSection extends StatelessWidget {
  const _WatchLogSection({
    required this.logs,
    required this.currencyCode,
    required this.filter,
    required this.onFilterChanged,
  });

  final List<WatchLogEntry> logs;
  final String currencyCode;
  final String filter;
  final ValueChanged<String> onFilterChanged;

  static const Set<String> _changeStatuses = {'dropped', 'rose', 'target_hit'};
  static const Set<String> _errorStatuses = {
    'failed',
    'offline_skipped',
    'quarantined',
    'out_of_stock',
  };

  @override
  Widget build(BuildContext context) {
    final filtered = logs.where((entry) {
      return switch (filter) {
        'changes' => _changeStatuses.contains(entry.status),
        'errors' => _errorStatuses.contains(entry.status),
        _ => true,
      };
    }).toList();

    return Card(
      child: Padding(
        padding: EdgeInsets.all(context.densityTokens.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Watch Log (${logs.length})',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final item in const [
                  ('all', 'All'),
                  ('changes', 'Changes'),
                  ('errors', 'Errors'),
                ])
                  ChoiceChip(
                    label: Text(item.$2),
                    selected: filter == item.$1,
                    onSelected: (_) => onFilterChanged(item.$1),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            if (filtered.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: Text(
                    logs.isEmpty
                        ? 'No checks recorded yet.'
                        : 'No log entries match this filter.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) => _WatchLogTile(
                  entry: filtered[index],
                  currencyCode: currencyCode,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _WatchLogTile extends StatelessWidget {
  const _WatchLogTile({required this.entry, required this.currencyCode});

  final WatchLogEntry entry;
  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final effectiveCurrency = entry.currency ?? currencyCode;
    final runAt = DateTime.fromMillisecondsSinceEpoch(entry.timestamp);
    final timeStr = DateFormat('MMM d, HH:mm').format(runAt);
    final triggerLabel = switch (entry.trigger) {
      'background_sweep' => 'Background',
      'foreground_catchup' => 'Catch-up',
      'confirm_pass' => 'Confirm',
      'retry' => 'Retry',
      _ => 'Manual',
    };
    final methodLabel = entry.fetchMethod == null
        ? ''
        : ' • ${entry.fetchMethod!.toUpperCase()}';
    final durationLabel = entry.durationMs == null
        ? ''
        : ' • ${entry.durationMs}ms';

    var delayLine = '';
    if (entry.scheduledFor != null) {
      final diffMin = ((entry.timestamp - entry.scheduledFor!) / 60000).round();
      if (diffMin >= 1) {
        final schedStr = DateFormat('HH:mm')
            .format(DateTime.fromMillisecondsSinceEpoch(entry.scheduledFor!));
        delayLine = '\nScheduled $schedStr (+${diffMin}m OS delay)';
      }
    }

    final (icon, iconColor, title) = _describeEntry(
      entry,
      effectiveCurrency,
      colorScheme,
    );

    final detailMessage = entry.message != null && entry.message!.isNotEmpty
        ? '\n${entry.message}'
        : '';

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: iconColor.withValues(alpha: 0.14),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(title, style: Theme.of(context).textTheme.bodyMedium),
      subtitle: Text(
        '$timeStr • $triggerLabel$methodLabel$durationLabel$delayLine$detailMessage',
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(color: colorScheme.onSurfaceVariant),
      ),
      isThreeLine: delayLine.isNotEmpty || detailMessage.isNotEmpty,
    );
  }

  (IconData, Color, String) _describeEntry(
    WatchLogEntry e,
    String code,
    ColorScheme scheme,
  ) {
    String fmtDelta(double delta, double? pct) {
      final sign = delta >= 0 ? '+' : '-';
      final absFmt = SupportedCurrencies.formatPrice(delta.abs(), code);
      final pctStr = pct == null
          ? ''
          : ' (${pct >= 0 ? '+' : ''}${pct.toStringAsFixed(1)}%)';
      return '$sign$absFmt$pctStr';
    }

    switch (e.status) {
      case 'dropped':
        final deltaStr = e.deltaAmount != null
            ? ' ${fmtDelta(e.deltaAmount!, e.deltaPercent)}'
            : '';
        return (
          Icons.trending_down_rounded,
          Colors.green.shade700,
          'Dropped$deltaStr',
        );
      case 'rose':
        final deltaStr = e.deltaAmount != null
            ? ' ${fmtDelta(e.deltaAmount!, e.deltaPercent)}'
            : '';
        return (Icons.trending_up_rounded, scheme.error, 'Rose$deltaStr');
      case 'target_hit':
        final priceStr = e.observedPrice != null
            ? ' at ${SupportedCurrencies.formatPrice(e.observedPrice!, code)}'
            : '';
        return (Icons.star_rounded, scheme.primary, 'Target Hit$priceStr');
      case 'quarantined':
        final obsStr = e.observedPrice != null
            ? ' (${SupportedCurrencies.formatPrice(e.observedPrice!, code)})'
            : '';
        return (
          Icons.hourglass_top_rounded,
          Colors.orange.shade700,
          'Quarantined$obsStr',
        );
      case 'offline_skipped':
        return (
          Icons.cloud_off_rounded,
          scheme.onSurfaceVariant,
          'Offline — Deferred',
        );
      case 'out_of_stock':
        return (
          Icons.inventory_2_outlined,
          Colors.orange.shade800,
          'Out of Stock',
        );
      case 'failed':
        return (Icons.error_outline_rounded, scheme.error, 'Check Failed');
      default:
        final obsStr = e.observedPrice != null
            ? ' at ${SupportedCurrencies.formatPrice(e.observedPrice!, code)}'
            : '';
        return (
          Icons.check_circle_outline_rounded,
          scheme.primary,
          'Unchanged$obsStr',
        );
    }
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
