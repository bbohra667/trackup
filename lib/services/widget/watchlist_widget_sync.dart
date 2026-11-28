import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

import '../../core/currency/supported_currencies.dart';
import '../../data/database/app_database.dart';

/// Syncs a compact JSON snapshot of the top active tracked products for
/// Android Glance / iOS WidgetKit home screen widgets.
class WatchlistWidgetSync {
  const WatchlistWidgetSync();

  static const String payloadKey = 'trackup_widget_items';
  static const String androidProviderName = 'TrackUpWidgetReceiver';
  static const String iosWidgetName = 'TrackUpWidget';

  static String buildWidgetPayload(List<Product> products, {int maxItems = 5}) {
    final active = products
        .where((p) => p.isActive && !p.isDeleted)
        .take(maxItems)
        .map(
          (p) => <String, dynamic>{
            'id': p.id,
            'name': p.name,
            'price': SupportedCurrencies.formatPrice(
              p.currentPrice,
              p.currency,
            ),
            'currency': p.currency,
            'targetHit':
                p.targetPrice != null && p.currentPrice <= p.targetPrice!,
            'outOfStock': p.isOutOfStock,
          },
        )
        .toList(growable: false);
    return jsonEncode(active);
  }

  Future<void> sync(List<Product> products) async {
    if (kIsWeb) return;
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS) {
      return;
    }
    try {
      final jsonPayload = buildWidgetPayload(products);
      await HomeWidget.saveWidgetData<String>(payloadKey, jsonPayload);
      await HomeWidget.updateWidget(
        androidName: androidProviderName,
        iOSName: iosWidgetName,
      );
    } catch (_) {
      // Safe fallback when native widget extension isn't registered yet.
    }
  }
}
