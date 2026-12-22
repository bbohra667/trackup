import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';

import '../../core/tracking/tracking_types.dart';
import '../../data/database/app_database.dart';
import '../../data/preferences/user_preferences.dart';
import '../../data/preferences/user_preferences_repository.dart';

enum RestoreStrategy { merge, replaceAll }

@immutable
class BackupPreview {
  const BackupPreview({
    required this.exportedAt,
    required this.appVersion,
    required this.formatVersion,
    required this.productCount,
    required this.historyCount,
    required this.tagCount,
    required this.watchLogCount,
    required this.payload,
  });

  final int exportedAt;
  final String appVersion;
  final int formatVersion;
  final int productCount;
  final int historyCount;
  final int tagCount;
  final int watchLogCount;
  final Map<String, dynamic> payload;
}

/// Portable, versioned JSON backup & restore with SHA-256 integrity checks
/// and atomic Drift Merge / Replace All conflict handling.
class BackupRestoreService {
  const BackupRestoreService();

  static const int currentFormatVersion = 1;

  Future<String> exportBackupJson({
    required AppDatabase db,
    required UserPreferences prefs,
    bool includeWatchLogs = false,
    String appVersion = '1.0.0',
  }) async {
    final allTags = await db.select(db.tags).get();
    final activeOrPausedProducts = await (db.select(
      db.products,
    )..where((p) => p.isDeleted.equals(false))).get();

    final exportedProducts = <Map<String, dynamic>>[];
    for (final product in activeOrPausedProducts) {
      final history = await db.getPriceHistoryForProduct(product.id);
      final notifications = await db.getNotificationsForProduct(product.id);
      final productTags = await db.getTagsForProduct(product.id);
      final watchLogs = includeWatchLogs
          ? await db.getWatchLogsForProduct(product.id)
          : const <WatchLogEntry>[];

      exportedProducts.add(<String, dynamic>{
        'name': product.name,
        'url': product.url,
        'currency': product.currency,
        'currentPrice': product.currentPrice,
        'targetPrice': product.targetPrice,
        'lastChecked': product.lastChecked,
        'isActive': product.isActive,
        'notifyOnDecrease': product.notifyOnDecrease,
        'notifyOnIncrease': product.notifyOnIncrease,
        'notifyOnSignificantChange': product.notifyOnSignificantChange,
        'significantChangePercent': product.significantChangePercent,
        'createdAt': product.createdAt,
        'notes': product.notes,
        'notifyOnTargetHit': product.notifyOnTargetHit,
        'sortOrder': product.sortOrder,
        'priceExtractionConfigJson': product.priceExtractionConfigJson,
        'imageUrl': product.imageUrl,
        'isOutOfStock': product.isOutOfStock,
        'outOfStockSince': product.outOfStockSince,
        'pauseReason': product.pauseReason,
        'preferredFetchMode': product.preferredFetchMode,
        'trackingMode': product.trackingMode,
        'visualConfigJson': product.visualConfigJson,
        'visualDiffThreshold': product.visualDiffThreshold,
        'lastVisualDiffPercent': product.lastVisualDiffPercent,
        'isHighPriority': product.isHighPriority,
        'customIntervalMinutes': prefs.customIntervalFor(product.id),
        'tagNames': productTags.map((t) => t.name).toList(),
        'priceHistory': history
            .map(
              (h) => <String, dynamic>{
                'price': h.price,
                'timestamp': h.timestamp,
                'note': h.note,
              },
            )
            .toList(),
        'notifications': notifications
            .map(
              (n) => <String, dynamic>{
                'oldPrice': n.oldPrice,
                'newPrice': n.newPrice,
                'currency': n.currency,
                'timestamp': n.timestamp,
                'changeType': n.changeType,
                'isRead': n.isRead,
              },
            )
            .toList(),
        'watchLogs': watchLogs
            .map(
              (w) => <String, dynamic>{
                'timestamp': w.timestamp,
                'scheduledFor': w.scheduledFor,
                'trigger': w.trigger,
                'status': w.status,
                'previousPrice': w.previousPrice,
                'observedPrice': w.observedPrice,
                'deltaAmount': w.deltaAmount,
                'deltaPercent': w.deltaPercent,
                'currency': w.currency,
                'fetchMethod': w.fetchMethod,
                'durationMs': w.durationMs,
                'message': w.message,
              },
            )
            .toList(),
      });
    }

    final payload = <String, dynamic>{
      'preferences': <String, dynamic>{
        'checkIntervalMinutes': prefs.checkIntervalMinutes,
        'currencyCode': prefs.currencyCode,
        'themeMode': prefs.themeMode,
        'useDynamicColors': prefs.useDynamicColors,
        'accentColor': prefs.accentColor,
        'useDesktopMode': prefs.useDesktopMode,
        'quietHoursEnabled': prefs.quietHoursEnabled,
        'quietHoursStart': prefs.quietHoursStart,
        'quietHoursEnd': prefs.quietHoursEnd,
      },
      'tags': allTags
          .map(
            (t) => <String, dynamic>{
              'name': t.name,
              'colorArgb': t.colorArgb,
              'createdAt': t.createdAt,
            },
          )
          .toList(),
      'products': exportedProducts,
    };

    final payloadDigest = sha256.convert(utf8.encode(jsonEncode(payload)));
    final root = <String, dynamic>{
      'metadata': <String, dynamic>{
        'app': 'TrackUp',
        'formatVersion': currentFormatVersion,
        'appVersion': appVersion,
        'dbSchemaVersion': db.schemaVersion,
        'exportedAt': DateTime.now().millisecondsSinceEpoch,
        'sha256': payloadDigest.toString(),
      },
      'payload': payload,
    };
    return const JsonEncoder.withIndent('  ').convert(root);
  }

  BackupPreview parseAndValidateBackup(String rawJson) {
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map) {
      throw const FormatException('Invalid backup JSON root object.');
    }

    final metadata = _asStringMap(decoded['metadata']);
    final payload = _asStringMap(decoded['payload']);
    if (metadata['app'] != 'TrackUp') {
      throw const FormatException('Backup file does not belong to TrackUp.');
    }

    final formatVersion = (metadata['formatVersion'] as num?)?.toInt() ?? 0;
    if (formatVersion < 1 || formatVersion > currentFormatVersion) {
      throw FormatException(
        'Unsupported backup format version $formatVersion.',
      );
    }

    final expectedDigest = metadata['sha256']?.toString() ?? '';
    final actualDigest = sha256
        .convert(utf8.encode(jsonEncode(payload)))
        .toString();
    if (expectedDigest.isEmpty || expectedDigest != actualDigest) {
      throw const FormatException(
        'Backup checksum mismatch — file may be corrupted or modified.',
      );
    }

    final tags = _asMapList(payload['tags']);
    final products = _asMapList(payload['products']);
    var historyCount = 0;
    var watchLogCount = 0;

    for (final p in products) {
      final rawUrl = p['url']?.toString() ?? '';
      final uri = Uri.tryParse(rawUrl);
      final validScheme =
          uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
      if (!validScheme || uri.host.trim().isEmpty) {
        throw FormatException('Invalid URL found in backup: $rawUrl');
      }
      final isVisual =
          TrackingMode.fromDbValue(p['trackingMode']?.toString()) ==
          TrackingMode.screenshot;
      final currentPrice = (p['currentPrice'] as num?)?.toDouble() ?? 0.0;
      if (!currentPrice.isFinite || (!isVisual && currentPrice <= 0.0)) {
        throw FormatException('Invalid price found for product: ${p['name']}');
      }
      historyCount += _asMapList(p['priceHistory']).length;
      watchLogCount += _asMapList(p['watchLogs']).length;
    }

    return BackupPreview(
      exportedAt:
          (metadata['exportedAt'] as num?)?.toInt() ??
          DateTime.now().millisecondsSinceEpoch,
      appVersion: metadata['appVersion']?.toString() ?? '1.0.0',
      formatVersion: formatVersion,
      productCount: products.length,
      historyCount: historyCount,
      tagCount: tags.length,
      watchLogCount: watchLogCount,
      payload: payload,
    );
  }

  Future<({int productsImported, int tagsImported, int historyImported})>
  restoreBackup({
    required BackupPreview preview,
    required AppDatabase db,
    required UserPreferencesRepository prefsRepo,
    RestoreStrategy strategy = RestoreStrategy.merge,
  }) async {
    final payload = preview.payload;
    final tagMaps = _asMapList(payload['tags']);
    final productMaps = _asMapList(payload['products']);
    final prefMap = _asStringMap(payload['preferences']);

    var productsImported = 0;
    var tagsImported = 0;
    var historyImported = 0;
    final remappedCustomIntervals = <int, int>{};

    await db.transaction(() async {
      if (strategy == RestoreStrategy.replaceAll) {
        await db.delete(db.watchLogEntries).go();
        await db.delete(db.productTags).go();
        await db.delete(db.notificationHistoryEntries).go();
        await db.delete(db.priceHistoryEntries).go();
        await db.delete(db.products).go();
        await db.delete(db.tags).go();
      }

      final existingTags = await db.select(db.tags).get();
      final tagIdByLowerName = <String, int>{
        for (final t in existingTags) t.name.trim().toLowerCase(): t.id,
      };

      for (final tm in tagMaps) {
        final name = tm['name']?.toString().trim() ?? '';
        if (name.isEmpty) continue;
        final key = name.toLowerCase();
        if (!tagIdByLowerName.containsKey(key)) {
          final id = await db.insertTag(
            TagsCompanion.insert(
              name: name,
              colorArgb: (tm['colorArgb'] as num?)?.toInt() ?? 0xFFD25340,
              createdAt:
                  (tm['createdAt'] as num?)?.toInt() ??
                  DateTime.now().millisecondsSinceEpoch,
            ),
          );
          tagIdByLowerName[key] = id;
          tagsImported++;
        }
      }

      final existingProducts = await (db.select(
        db.products,
      )..where((p) => p.isDeleted.equals(false))).get();
      final productByLowerUrl = <String, Product>{
        for (final p in existingProducts) p.url.trim().toLowerCase(): p,
      };

      for (final pm in productMaps) {
        final name = pm['name']?.toString().trim() ?? 'Tracked Item';
        final url = pm['url']?.toString().trim() ?? '';
        final lowerUrl = url.toLowerCase();
        final currentPrice = (pm['currentPrice'] as num).toDouble();
        final currency = pm['currency']?.toString() ?? 'USD';

        int productId;
        final existing = strategy == RestoreStrategy.merge
            ? productByLowerUrl[lowerUrl]
            : null;

        if (existing != null) {
          productId = existing.id;
        } else {
          final insertedId = await db.insertProduct(
            ProductsCompanion.insert(
              name: name,
              url: url,
              currency: Value(currency),
              currentPrice: currentPrice,
              targetPrice: Value((pm['targetPrice'] as num?)?.toDouble()),
              lastChecked: Value((pm['lastChecked'] as num?)?.toInt()),
              isActive: Value(pm['isActive'] as bool? ?? true),
              notifyOnDecrease: Value(pm['notifyOnDecrease'] as bool? ?? true),
              notifyOnIncrease: Value(pm['notifyOnIncrease'] as bool? ?? false),
              notifyOnSignificantChange: Value(
                pm['notifyOnSignificantChange'] as bool? ?? false,
              ),
              significantChangePercent: Value(
                (pm['significantChangePercent'] as num?)?.toInt() ?? 5,
              ),
              createdAt:
                  (pm['createdAt'] as num?)?.toInt() ??
                  DateTime.now().millisecondsSinceEpoch,
              notes: Value(pm['notes']?.toString() ?? ''),
              notifyOnTargetHit: Value(
                pm['notifyOnTargetHit'] as bool? ?? true,
              ),
              sortOrder: Value((pm['sortOrder'] as num?)?.toInt() ?? 0),
              priceExtractionConfigJson: Value(
                pm['priceExtractionConfigJson']?.toString(),
              ),
              imageUrl: Value(pm['imageUrl']?.toString()),
              isOutOfStock: Value(pm['isOutOfStock'] as bool? ?? false),
              outOfStockSince: Value((pm['outOfStockSince'] as num?)?.toInt()),
              pauseReason: Value(pm['pauseReason']?.toString()),
              preferredFetchMode: Value(
                pm['preferredFetchMode']?.toString() ?? 'auto',
              ),
              trackingMode: Value(
                TrackingMode.fromDbValue(pm['trackingMode']?.toString())
                    .dbValue,
              ),
              visualConfigJson: Value(pm['visualConfigJson']?.toString()),
              visualDiffThreshold: Value(
                (pm['visualDiffThreshold'] as num?)?.toInt() ?? 5,
              ),
              lastVisualDiffPercent: Value(
                (pm['lastVisualDiffPercent'] as num?)?.toDouble(),
              ),
              isHighPriority: Value(pm['isHighPriority'] as bool? ?? false),
            ),
          );
          productId = insertedId;
          productsImported++;
        }

        final customInterval = (pm['customIntervalMinutes'] as num?)?.toInt();
        if (customInterval != null && customInterval >= 15) {
          remappedCustomIntervals[productId] = customInterval;
        }

        // Attach tags cleanly by name.
        final rawTagNames = pm['tagNames'];
        if (rawTagNames is List) {
          for (final rawName in rawTagNames) {
            final lower = rawName.toString().trim().toLowerCase();
            final tagId = tagIdByLowerName[lower];
            if (tagId != null) {
              await db.attachTag(productId: productId, tagId: tagId);
            }
          }
        }

        // Merge missing price history points deduplicated by timestamp.
        final existingHistory = await db.getPriceHistoryForProduct(productId);
        final seenHistoryTs = existingHistory.map((h) => h.timestamp).toSet();
        for (final hm in _asMapList(pm['priceHistory'])) {
          final ts = (hm['timestamp'] as num?)?.toInt();
          final price = (hm['price'] as num?)?.toDouble();
          if (ts == null || price == null || seenHistoryTs.contains(ts)) {
            continue;
          }
          await db.insertPriceHistory(
            PriceHistoryEntriesCompanion.insert(
              productId: productId,
              price: price,
              timestamp: ts,
              note: Value(hm['note']?.toString()),
            ),
          );
          seenHistoryTs.add(ts);
          historyImported++;
        }

        // Merge missing notification history entries deduplicated by timestamp.
        final existingNotifs = await db.getNotificationsForProduct(productId);
        final seenNotifTs = existingNotifs.map((n) => n.timestamp).toSet();
        for (final nm in _asMapList(pm['notifications'])) {
          final ts = (nm['timestamp'] as num?)?.toInt();
          if (ts == null || seenNotifTs.contains(ts)) continue;
          await db.insertNotificationHistory(
            NotificationHistoryEntriesCompanion.insert(
              productId: productId,
              productName: name,
              productUrl: url,
              oldPrice: (nm['oldPrice'] as num?)?.toDouble() ?? currentPrice,
              newPrice: (nm['newPrice'] as num?)?.toDouble() ?? currentPrice,
              currency: nm['currency']?.toString() ?? currency,
              timestamp: ts,
              changeType: nm['changeType']?.toString() ?? 'DROP',
              isRead: Value(nm['isRead'] as bool? ?? true),
            ),
          );
          seenNotifTs.add(ts);
        }

        // Merge missing watch logs deduplicated by timestamp.
        final existingLogs = await db.getWatchLogsForProduct(productId);
        final seenLogTs = existingLogs.map((w) => w.timestamp).toSet();
        for (final wm in _asMapList(pm['watchLogs'])) {
          final ts = (wm['timestamp'] as num?)?.toInt();
          if (ts == null || seenLogTs.contains(ts)) continue;
          await db.insertWatchLog(
            WatchLogEntriesCompanion.insert(
              productId: productId,
              timestamp: ts,
              scheduledFor: Value((wm['scheduledFor'] as num?)?.toInt()),
              trigger: wm['trigger']?.toString() ?? 'background_sweep',
              status: wm['status']?.toString() ?? 'unchanged',
              previousPrice: Value((wm['previousPrice'] as num?)?.toDouble()),
              observedPrice: Value((wm['observedPrice'] as num?)?.toDouble()),
              deltaAmount: Value((wm['deltaAmount'] as num?)?.toDouble()),
              deltaPercent: Value((wm['deltaPercent'] as num?)?.toDouble()),
              currency: Value(wm['currency']?.toString()),
              fetchMethod: Value(wm['fetchMethod']?.toString()),
              durationMs: Value((wm['durationMs'] as num?)?.toInt()),
              message: Value(wm['message']?.toString()),
            ),
          );
          seenLogTs.add(ts);
        }
      }
    });

    if (strategy == RestoreStrategy.replaceAll) {
      await prefsRepo.clearPerProductCustomIntervals();
    }
    if (prefMap.isNotEmpty) {
      final interval = (prefMap['checkIntervalMinutes'] as num?)?.toInt();
      if (interval != null && interval >= 15) {
        await prefsRepo.setCheckIntervalMinutes(interval);
      }
      final currency = prefMap['currencyCode']?.toString();
      if (currency != null && currency.isNotEmpty) {
        await prefsRepo.setCurrencyCode(currency);
      }
      final themeMode = prefMap['themeMode']?.toString();
      if (themeMode != null && themeMode.isNotEmpty) {
        await prefsRepo.setThemeMode(themeMode);
      }
      final useDynamic = prefMap['useDynamicColors'];
      if (useDynamic is bool) {
        await prefsRepo.setUseDynamicColors(useDynamic);
      }
      final accent = prefMap['accentColor']?.toString();
      if (accent != null && accent.isNotEmpty) {
        await prefsRepo.setAccentColor(accent);
      }
      final desktop = prefMap['useDesktopMode'];
      if (desktop is bool) {
        await prefsRepo.setUseDesktopMode(desktop);
      }
      final qEnabled = prefMap['quietHoursEnabled'];
      final qStart = (prefMap['quietHoursStart'] as num?)?.toInt();
      final qEnd = (prefMap['quietHoursEnd'] as num?)?.toInt();
      if (qEnabled is bool && qStart != null && qEnd != null) {
        await prefsRepo.setQuietHours(
          enabled: qEnabled,
          startHour: qStart,
          endHour: qEnd,
        );
      }
    }
    for (final entry in remappedCustomIntervals.entries) {
      await prefsRepo.setPerProductCustomInterval(
        productId: entry.key,
        minutes: entry.value,
      );
    }

    return (
      productsImported: productsImported,
      tagsImported: tagsImported,
      historyImported: historyImported,
    );
  }

  static Map<String, dynamic> _asStringMap(Object? raw) {
    if (raw is Map<String, dynamic>) return raw;
    if (raw is Map) {
      return raw.map((k, v) => MapEntry(k.toString(), v));
    }
    return const <String, dynamic>{};
  }

  static List<Map<String, dynamic>> _asMapList(Object? raw) {
    if (raw is! List) return const <Map<String, dynamic>>[];
    return raw.whereType<Map>().map(_asStringMap).toList(growable: false);
  }
}
