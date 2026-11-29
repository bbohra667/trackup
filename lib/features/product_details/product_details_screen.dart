import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../app/theme/trackup_colors.dart';
import '../../app/theme/trackup_theme.dart';
import '../../core/currency/supported_currencies.dart';
import '../../core/tracking/headless_price_checker.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';

typedef _CheckFeedback = ({String message, bool isError, bool isPositive});

/// Displays tracked price metrics, interactive `fl_chart` price history,
/// status banners, Watch Logs, and quick navbar product actions.
class ProductDetailsScreen extends ConsumerStatefulWidget {
  const ProductDetailsScreen({super.key, required this.productId});

  final int productId;

  @override
  ConsumerState<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends ConsumerState<ProductDetailsScreen> {
  bool _checkingNow = false;
  _CheckFeedback? _lastCheckFeedback;

  Future<void> _triggerCheckNow(Product product) async {
    if (_checkingNow) return;
    setState(() {
      _checkingNow = true;
      _lastCheckFeedback = null;
    });
    try {
      final prefs =
          ref.read(userPreferencesProvider).value ?? const UserPreferences();
      final outcome = await ref
          .read(headlessPriceCheckerProvider)
          .checkProduct(product.id, prefs: prefs);
      if (!mounted) return;
      final feedback = switch (outcome) {
        CheckOutcome.updated => (
          message: 'Price check completed — price updated.',
          isError: false,
          isPositive: true,
        ),
        CheckOutcome.quarantined => (
          message:
              'Verifying an unusual price change on the next scheduled check.',
          isError: false,
          isPositive: false,
        ),
        CheckOutcome.unchanged => (
          message: 'Price is up to date — no change detected.',
          isError: false,
          isPositive: false,
        ),
        CheckOutcome.failed => (
          message: 'Check failed — tap Recapture if the store page changed.',
          isError: true,
          isPositive: false,
        ),
        CheckOutcome.skipped => (
          message: 'Tracking is paused for this product.',
          isError: false,
          isPositive: false,
        ),
      };
      setState(() => _lastCheckFeedback = feedback);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(feedback.message)));
    } finally {
      if (mounted) {
        setState(() => _checkingNow = false);
      }
    }
  }

  Future<void> _shareDeal(
    Product product,
    List<PriceHistoryEntry> history,
    TrackUpAccentTones accent,
  ) async {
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
  }

  void _openRecapture(Product product) {
    final uri = Uri(
      path: AppRoutes.webview,
      queryParameters: {'url': product.url, 'productId': product.id.toString()},
    );
    context.push(uri.toString());
  }

  Future<void> _handleMoreAction(String action, Product product) async {
    final db = ref.read(appDatabaseProvider);
    switch (action) {
      case 'toggle_active':
        await db.toggleProductActive(product.id, !product.isActive);
      case 'delete':
        await db.softDeleteProduct(product.id);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${product.name} moved to Recently Deleted'),
            ),
          );
          context.go(AppRoutes.home);
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final productAsync = ref.watch(productByIdProvider(widget.productId));
    final history =
        ref.watch(priceHistoryProvider(widget.productId)).value ??
        const <PriceHistoryEntry>[];
    final tags =
        ref.watch(productTagsProvider(widget.productId)).value ?? const <Tag>[];
    final product = productAsync.value;
    final accent = context.accentTones;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          if (product != null)
            IconButton(
              tooltip: 'Edit Product',
              onPressed: () =>
                  context.push(AppRoutes.editProductPath(product.id)),
              icon: const Icon(Icons.edit_outlined),
            ),
        ],
      ),
      body: productAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error loading item: $err')),
        data: (loadedProduct) {
          if (loadedProduct == null) {
            return Center(
              child: FilledButton.tonal(
                onPressed: () => context.go(AppRoutes.home),
                child: const Text('Product not found — Back Home'),
              ),
            );
          }
          return _ProductDetailsBody(
            product: loadedProduct,
            history: history,
            tags: tags,
            retentionDays: 365,
            lastCheckFeedback: _lastCheckFeedback,
            onDismissFeedback: () => setState(() => _lastCheckFeedback = null),
          );
        },
      ),
      bottomNavigationBar: product == null
          ? null
          : DecoratedBox(
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainer,
                border: Border(top: BorderSide(color: colorScheme.outline)),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_checkingNow)
                      const LinearProgressIndicator(minHeight: 3),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: _checkingNow
                                  ? null
                                  : () => _triggerCheckNow(product),
                              icon: _checkingNow
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.sync_rounded),
                              label: Text(
                                _checkingNow ? 'Checking...' : 'Check Now',
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          IconButton(
                            tooltip: 'Open Store',
                            onPressed: () {
                              final uri = Uri.tryParse(product.url);
                              if (uri != null) {
                                launchUrl(
                                  uri,
                                  mode: LaunchMode.externalApplication,
                                );
                              }
                            },
                            icon: const Icon(Icons.open_in_new_rounded),
                          ),
                          IconButton(
                            tooltip: 'Share Deal',
                            onPressed: () =>
                                _shareDeal(product, history, accent),
                            icon: const Icon(Icons.share_outlined),
                          ),
                          IconButton(
                            tooltip: 'Recapture',
                            onPressed: () => _openRecapture(product),
                            icon: const Icon(Icons.my_location_rounded),
                          ),
                          PopupMenuButton<String>(
                            tooltip: 'More actions',
                            icon: const Icon(Icons.more_vert_rounded),
                            onSelected: (action) =>
                                _handleMoreAction(action, product),
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 'toggle_active',
                                child: Row(
                                  children: [
                                    Icon(
                                      product.isActive
                                          ? Icons.pause_rounded
                                          : Icons.play_arrow_rounded,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      product.isActive
                                          ? 'Pause Tracking'
                                          : 'Resume Tracking',
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.delete_outline_rounded,
                                      size: 20,
                                      color: colorScheme.error,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      'Delete Product',
                                      style: TextStyle(
                                        color: colorScheme.error,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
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
    required this.lastCheckFeedback,
    required this.onDismissFeedback,
  });

  final Product product;
  final List<PriceHistoryEntry> history;
  final List<Tag> tags;
  final int retentionDays;
  final _CheckFeedback? lastCheckFeedback;
  final VoidCallback onDismissFeedback;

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
    final lastCheckFeedback = widget.lastCheckFeedback;
    final watchLogs =
        ref.watch(watchLogsProvider(product.id)).value ??
        const <WatchLogEntry>[];
    final brightness = Theme.of(context).brightness;
    final accent = context.accentTones;
    final density = context.densityTokens;
    final colorScheme = Theme.of(context).colorScheme;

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
        if (lastCheckFeedback != null) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: lastCheckFeedback.isError
                  ? colorScheme.errorContainer
                  : lastCheckFeedback.isPositive
                  ? accent.softContainerFor(brightness)
                  : colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(
                  lastCheckFeedback.isError
                      ? Icons.error_outline_rounded
                      : lastCheckFeedback.isPositive
                      ? Icons.check_circle_outline_rounded
                      : Icons.info_outline_rounded,
                  size: 18,
                  color: lastCheckFeedback.isError
                      ? colorScheme.onErrorContainer
                      : lastCheckFeedback.isPositive
                      ? accent.foregroundFor(brightness)
                      : colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    lastCheckFeedback.message,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: lastCheckFeedback.isError
                          ? colorScheme.onErrorContainer
                          : lastCheckFeedback.isPositive
                          ? accent.foregroundFor(brightness)
                          : colorScheme.onSurface,
                    ),
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Dismiss',
                  onPressed: widget.onDismissFeedback,
                  icon: const Icon(Icons.close_rounded, size: 16),
                ),
              ],
            ),
          ),
          SizedBox(height: density.listGap),
        ],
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
                          ? 'Verifying an unusual price change (${SupportedCurrencies.formatPrice(product.pendingPrice!, product.currency)}) on the next check.'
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
        GridView(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: density.listGap,
            crossAxisSpacing: density.listGap,
            mainAxisExtent: 78,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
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
            nextCheckAt: product.nextCheckAt,
            isActive: product.isActive,
            initialPriceEntry: history.isNotEmpty ? history.first : null,
            filter: _logFilter,
            onFilterChanged: (next) => setState(() => _logFilter = next),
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

class _WatchLogSection extends StatefulWidget {
  const _WatchLogSection({
    required this.logs,
    required this.currencyCode,
    required this.nextCheckAt,
    required this.isActive,
    required this.initialPriceEntry,
    required this.filter,
    required this.onFilterChanged,
  });

  final List<WatchLogEntry> logs;
  final String currencyCode;
  final int? nextCheckAt;
  final bool isActive;
  final PriceHistoryEntry? initialPriceEntry;
  final String filter;
  final ValueChanged<String> onFilterChanged;

  @override
  State<_WatchLogSection> createState() => _WatchLogSectionState();
}

class _WatchLogSectionState extends State<_WatchLogSection> {
  static const Set<String> _changeStatuses = {'dropped', 'rose', 'target_hit'};
  static const Set<String> _errorStatuses = {
    'failed',
    'offline_skipped',
    'quarantined',
    'out_of_stock',
  };

  bool _showAll = false;

  String _formatNextCheck() {
    if (!widget.isActive) return 'Paused';
    final nextAt = widget.nextCheckAt;
    if (nextAt == null) return 'Scheduled';
    final diffMin = ((nextAt - DateTime.now().millisecondsSinceEpoch) / 60000)
        .round();
    if (diffMin <= 1) return 'Due soon';
    if (diffMin < 60) return 'in about $diffMin min';
    final hours = (diffMin / 60).round();
    return hours == 1 ? 'in about 1 hr' : 'in about $hours hr';
  }

  List<_WatchActivityRow> _buildActivityRows(
    List<WatchLogEntry> filtered,
    ColorScheme colorScheme,
  ) {
    final rows = <_WatchActivityRow>[];
    final neutralDot = colorScheme.onSurfaceVariant.withValues(alpha: 0.7);
    final dropGreen = Colors.green.shade600;
    final warningAmber = Colors.orange.shade700;

    var i = 0;
    while (i < filtered.length) {
      final entry = filtered[i];
      if (entry.status == 'unchanged') {
        var count = 1;
        var lastTs = entry.timestamp;
        while (i + count < filtered.length &&
            filtered[i + count].status == 'unchanged') {
          lastTs = filtered[i + count].timestamp;
          count++;
        }
        final dateLabel = DateFormat('d MMM')
            .format(DateTime.fromMillisecondsSinceEpoch(lastTs));
        rows.add(
          _WatchActivityRow(
            dotColor: neutralDot,
            title: count > 1 ? 'No change · $count checks' : 'No change',
            trailing: dateLabel,
            isTrailingPrice: false,
          ),
        );
        i += count;
        continue;
      }

      rows.add(
        _describeRow(
          entry,
          colorScheme: colorScheme,
          neutralDot: neutralDot,
          dropGreen: dropGreen,
          warningAmber: warningAmber,
        ),
      );
      i++;
    }

    if (widget.filter == 'all' && widget.initialPriceEntry != null) {
      rows.add(
        _WatchActivityRow(
          dotColor: neutralDot,
          title: 'First price recorded',
          trailing: SupportedCurrencies.formatPrice(
            widget.initialPriceEntry!.price,
            widget.currencyCode,
          ),
          isTrailingPrice: true,
        ),
      );
    }

    return rows;
  }

  _WatchActivityRow _describeRow(
    WatchLogEntry e, {
    required ColorScheme colorScheme,
    required Color neutralDot,
    required Color dropGreen,
    required Color warningAmber,
  }) {
    final code = e.currency ?? widget.currencyCode;
    final dateLabel = DateFormat('d MMM')
        .format(DateTime.fromMillisecondsSinceEpoch(e.timestamp));
    final priceLabel = e.observedPrice != null
        ? SupportedCurrencies.formatPrice(e.observedPrice!, code)
        : dateLabel;

    switch (e.status) {
      case 'dropped':
        final pct = e.deltaPercent != null
            ? ' ${e.deltaPercent!.abs().toStringAsFixed(1)}%'
            : '';
        return _WatchActivityRow(
          dotColor: dropGreen,
          title: 'Dropped$pct',
          titleColor: dropGreen,
          trailing: priceLabel,
          isTrailingPrice: e.observedPrice != null,
        );
      case 'rose':
        final pct = e.deltaPercent != null
            ? ' ${e.deltaPercent!.abs().toStringAsFixed(1)}%'
            : '';
        return _WatchActivityRow(
          dotColor: colorScheme.error,
          title: 'Rose$pct',
          titleColor: colorScheme.error,
          trailing: priceLabel,
          isTrailingPrice: e.observedPrice != null,
        );
      case 'target_hit':
        return _WatchActivityRow(
          dotColor: dropGreen,
          title: 'Target hit',
          titleColor: dropGreen,
          trailing: priceLabel,
          isTrailingPrice: e.observedPrice != null,
        );
      case 'quarantined':
        return _WatchActivityRow(
          dotColor: warningAmber,
          title: 'Verifying unusual price',
          trailing: priceLabel,
          isTrailingPrice: e.observedPrice != null,
        );
      case 'out_of_stock':
        return _WatchActivityRow(
          dotColor: warningAmber,
          title: 'Out of stock',
          trailing: dateLabel,
          isTrailingPrice: false,
        );
      case 'offline_skipped':
        return _WatchActivityRow(
          dotColor: neutralDot,
          title: 'Skipped (offline)',
          trailing: dateLabel,
          isTrailingPrice: false,
        );
      case 'failed':
        return _WatchActivityRow(
          dotColor: colorScheme.error,
          title: 'Check Failed',
          titleColor: colorScheme.error,
          trailing: dateLabel,
          isTrailingPrice: false,
        );
      default:
        return _WatchActivityRow(
          dotColor: neutralDot,
          title: 'No change',
          trailing: dateLabel,
          isTrailingPrice: false,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final filtered = widget.logs.where((entry) {
      return switch (widget.filter) {
        'changes' => _changeStatuses.contains(entry.status),
        'errors' => _errorStatuses.contains(entry.status),
        _ => true,
      };
    }).toList();

    final rows = _buildActivityRows(filtered, colorScheme);
    final visibleRows = _showAll || rows.length <= 5
        ? rows
        : rows.take(5).toList(growable: false);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(context.densityTokens.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.schedule_rounded,
                  size: 16,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Text(
                  'Next check',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
                const Spacer(),
                Text(
                  _formatNextCheck(),
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ],
            ),
            const Divider(height: 20),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Watch Log (${widget.logs.length})',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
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
                    selected: widget.filter == item.$1,
                    onSelected: (_) => widget.onFilterChanged(item.$1),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            if (rows.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: Text(
                    widget.logs.isEmpty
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
                itemCount: visibleRows.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) =>
                    _WatchActivityTile(row: visibleRows[index]),
              ),
            if (rows.length > 5) ...[
              const SizedBox(height: 4),
              Center(
                child: TextButton(
                  onPressed: () => setState(() => _showAll = !_showAll),
                  child: Text(
                    _showAll ? 'SHOW LESS' : 'SHOW ALL ACTIVITY',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      letterSpacing: 1.0,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _WatchActivityRow {
  const _WatchActivityRow({
    required this.dotColor,
    required this.title,
    required this.trailing,
    required this.isTrailingPrice,
    this.titleColor,
  });

  final Color dotColor;
  final String title;
  final Color? titleColor;
  final String trailing;
  final bool isTrailingPrice;
}

class _WatchActivityTile extends StatelessWidget {
  const _WatchActivityTile({required this.row});

  final _WatchActivityRow row;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: row.dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              row.title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: row.titleColor ?? colorScheme.onSurface,
                fontWeight: row.titleColor != null
                    ? FontWeight.w600
                    : FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            row.trailing,
            style: row.isTrailingPrice
                ? context.expressiveText.priceSmall.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  )
                : Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
        ],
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
