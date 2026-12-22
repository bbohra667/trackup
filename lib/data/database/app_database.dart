import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../core/tracking/page_metadata.dart';
import '../../core/tracking/price_tracking_config.dart';

part 'app_database.g.dart';

@TableIndex(name: 'idx_products_active', columns: {#isActive})
@TableIndex(name: 'idx_products_deleted', columns: {#isDeleted})
class Products extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get url => text()();
  TextColumn get currency => text().withDefault(const Constant('USD'))();
  RealColumn get currentPrice => real().named('currentPrice')();
  RealColumn get targetPrice => real().named('targetPrice').nullable()();
  IntColumn get lastChecked => integer().named('lastChecked').nullable()();
  BoolColumn get isActive =>
      boolean().named('isActive').withDefault(const Constant(true))();
  BoolColumn get notifyOnDecrease =>
      boolean().named('notifyOnDecrease').withDefault(const Constant(true))();
  BoolColumn get notifyOnIncrease =>
      boolean().named('notifyOnIncrease').withDefault(const Constant(false))();
  BoolColumn get notifyOnSignificantChange => boolean()
      .named('notifyOnSignificantChange')
      .withDefault(const Constant(false))();
  IntColumn get significantChangePercent => integer()
      .named('significantChangePercent')
      .withDefault(const Constant(5))();
  IntColumn get createdAt => integer().named('createdAt')();
  TextColumn get notes => text().withDefault(const Constant(''))();
  BoolColumn get notifyOnTargetHit =>
      boolean().named('notifyOnTargetHit').withDefault(const Constant(true))();
  IntColumn get sortOrder =>
      integer().named('sortOrder').withDefault(const Constant(0))();
  TextColumn get priceExtractionConfigJson =>
      text().named('priceExtractionConfig').nullable()();
  TextColumn get imageUrl => text().named('imageUrl').nullable()();
  BoolColumn get isDeleted =>
      boolean().named('isDeleted').withDefault(const Constant(false))();
  IntColumn get deletedAt => integer().named('deletedAt').nullable()();
  BoolColumn get isOutOfStock =>
      boolean().named('isOutOfStock').withDefault(const Constant(false))();
  IntColumn get outOfStockSince =>
      integer().named('outOfStockSince').nullable()();
  RealColumn get pendingPrice => real().named('pendingPrice').nullable()();
  IntColumn get pendingPriceTimestamp =>
      integer().named('pendingPriceTimestamp').nullable()();
  IntColumn get reanchorFailureCount =>
      integer().named('reanchorFailureCount').withDefault(const Constant(0))();
  IntColumn get lastReanchorTimestamp =>
      integer().named('lastReanchorTimestamp').nullable()();
  TextColumn get failureReason => text().named('failureReason').nullable()();
  TextColumn get pauseReason => text().named('pauseReason').nullable()();
  IntColumn get nextCheckAt => integer().named('nextCheckAt').nullable()();
  IntColumn get lastCheckStartedAt =>
      integer().named('lastCheckStartedAt').nullable()();
  TextColumn get preferredFetchMode =>
      text().named('preferredFetchMode').withDefault(const Constant('auto'))();
  TextColumn get trackingMode =>
      text().named('trackingMode').withDefault(const Constant('price'))();
  TextColumn get visualConfigJson =>
      text().named('visualConfigJson').nullable()();
  IntColumn get visualDiffThreshold =>
      integer().named('visualDiffThreshold').withDefault(const Constant(5))();
  RealColumn get lastVisualDiffPercent =>
      real().named('lastVisualDiffPercent').nullable()();
  BoolColumn get isHighPriority =>
      boolean().named('isHighPriority').withDefault(const Constant(false))();
}

@TableIndex(
  name: 'idx_price_history_product_ts',
  columns: {#productId, #timestamp},
)
class PriceHistoryEntries extends Table {
  @override
  String get tableName => 'price_history';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get productId => integer()
      .named('productId')
      .references(Products, #id, onDelete: KeyAction.cascade)();
  RealColumn get price => real()();
  IntColumn get timestamp => integer()();
  TextColumn get note => text().nullable()();
}

@TableIndex(name: 'idx_notif_product', columns: {#productId})
class NotificationHistoryEntries extends Table {
  @override
  String get tableName => 'notification_history';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get productId => integer()
      .named('productId')
      .references(Products, #id, onDelete: KeyAction.cascade)();
  TextColumn get productName => text().named('productName')();
  TextColumn get productUrl => text().named('productUrl')();
  RealColumn get oldPrice => real().named('oldPrice')();
  RealColumn get newPrice => real().named('newPrice')();
  TextColumn get currency => text()();
  IntColumn get timestamp => integer()();
  TextColumn get changeType => text().named('changeType')();
  BoolColumn get isRead =>
      boolean().named('isRead').withDefault(const Constant(false))();
}

@TableIndex(name: 'idx_tags_name', columns: {#name}, unique: true)
class Tags extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get colorArgb => integer().named('colorArgb')();
  IntColumn get createdAt => integer().named('createdAt')();
}

@TableIndex(name: 'idx_product_tags_tag', columns: {#tagId})
class ProductTags extends Table {
  @override
  String get tableName => 'product_tags';

  IntColumn get productId => integer()
      .named('productId')
      .references(Products, #id, onDelete: KeyAction.cascade)();
  IntColumn get tagId => integer()
      .named('tagId')
      .references(Tags, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column> get primaryKey => {productId, tagId};
}

@TableIndex(
  name: 'idx_watch_logs_product_ts',
  columns: {#productId, #timestamp},
)
class WatchLogEntries extends Table {
  @override
  String get tableName => 'watch_logs';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get productId => integer()
      .named('productId')
      .references(Products, #id, onDelete: KeyAction.cascade)();
  IntColumn get timestamp => integer()();
  IntColumn get scheduledFor => integer().named('scheduledFor').nullable()();
  TextColumn get trigger => text()();
  TextColumn get status => text()();
  RealColumn get previousPrice => real().named('previousPrice').nullable()();
  RealColumn get observedPrice => real().named('observedPrice').nullable()();
  RealColumn get deltaAmount => real().named('deltaAmount').nullable()();
  RealColumn get deltaPercent => real().named('deltaPercent').nullable()();
  TextColumn get currency => text().nullable()();
  TextColumn get fetchMethod => text().named('fetchMethod').nullable()();
  IntColumn get durationMs => integer().named('durationMs').nullable()();
  TextColumn get message => text().nullable()();
}

@DriftDatabase(
  tables: [
    Products,
    PriceHistoryEntries,
    NotificationHistoryEntries,
    Tags,
    ProductTags,
    WatchLogEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? _openDefaultConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(products, products.nextCheckAt);
        await m.addColumn(products, products.lastCheckStartedAt);
        await m.addColumn(products, products.preferredFetchMode);
        await m.createTable(watchLogEntries);
      }
      if (from < 3) {
        await m.addColumn(products, products.trackingMode);
        await m.addColumn(products, products.visualConfigJson);
        await m.addColumn(products, products.visualDiffThreshold);
        await m.addColumn(products, products.lastVisualDiffPercent);
        await m.addColumn(products, products.isHighPriority);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await customStatement('PRAGMA journal_mode = WAL');
      await customStatement('PRAGMA busy_timeout = 5000');
    },
  );

  static QueryExecutor _openDefaultConnection() {
    return driftDatabase(name: 'trackup');
  }

  Future<int> insertProduct(ProductsCompanion entry) =>
      into(products).insert(entry);

  Stream<List<Product>> watchActiveProducts() {
    return (select(products)
          ..where((p) => p.isDeleted.equals(false))
          ..orderBy([(p) => OrderingTerm.desc(p.createdAt)]))
        .watch();
  }

  Future<Product?> getProductById(int id) =>
      (select(products)..where((p) => p.id.equals(id))).getSingleOrNull();

  Future<int> hardDeleteProduct(int id) =>
      (delete(products)..where((p) => p.id.equals(id))).go();

  Future<int> insertPriceHistory(PriceHistoryEntriesCompanion entry) =>
      into(priceHistoryEntries).insert(entry);

  Future<List<PriceHistoryEntry>> getPriceHistoryForProduct(int productId) {
    return (select(priceHistoryEntries)
          ..where((e) => e.productId.equals(productId))
          ..orderBy([(e) => OrderingTerm.asc(e.timestamp)]))
        .get();
  }

  Future<int> insertNotificationHistory(
    NotificationHistoryEntriesCompanion entry, {
    int maxEntries = 200,
  }) {
    return transaction(() async {
      final id = await into(notificationHistoryEntries).insert(entry);
      await pruneNotificationHistory(maxEntries: maxEntries);
      return id;
    });
  }

  Future<void> pruneNotificationHistory({int maxEntries = 200}) async {
    final rows =
        await (select(notificationHistoryEntries)..orderBy([
              (n) => OrderingTerm.desc(n.timestamp),
              (n) => OrderingTerm.desc(n.id),
            ]))
            .get();
    if (rows.length <= maxEntries) return;
    final idsToDelete = rows.skip(maxEntries).map((r) => r.id).toList();
    await (delete(
      notificationHistoryEntries,
    )..where((n) => n.id.isIn(idsToDelete))).go();
  }

  Future<List<NotificationHistoryEntry>> getNotificationsForProduct(
    int productId,
  ) {
    return (select(notificationHistoryEntries)
          ..where((n) => n.productId.equals(productId))
          ..orderBy([(n) => OrderingTerm.desc(n.timestamp)]))
        .get();
  }

  Future<int> insertTag(TagsCompanion entry) => into(tags).insert(entry);

  Future<void> attachTag({required int productId, required int tagId}) {
    return into(productTags).insert(
      ProductTagsCompanion.insert(productId: productId, tagId: tagId),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<List<Tag>> getTagsForProduct(int productId) {
    final query = select(tags).join([
      innerJoin(productTags, productTags.tagId.equalsExp(tags.id)),
    ])..where(productTags.productId.equals(productId));
    return query.map((row) => row.readTable(tags)).get();
  }

  Future<int> createProductWithInitialHistory({
    required ProductsCompanion product,
    double? initialPrice,
    String note = 'Initial capture',
  }) {
    return transaction(() async {
      final productId = await into(products).insert(product);
      if (initialPrice != null && initialPrice > 0) {
        final ts = product.createdAt.present
            ? product.createdAt.value
            : DateTime.now().millisecondsSinceEpoch;
        await into(priceHistoryEntries).insert(
          PriceHistoryEntriesCompanion.insert(
            productId: productId,
            price: initialPrice,
            timestamp: ts,
            note: Value(note),
          ),
        );
      }
      return productId;
    });
  }

  Future<void> updateProductExtractionConfig({
    required int productId,
    required PriceTrackingConfig config,
    double? updatedPrice,
    String? currency,
    String? imageUrl,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return transaction(() async {
      await (update(products)..where((p) => p.id.equals(productId))).write(
        ProductsCompanion(
          priceExtractionConfigJson: Value(config.toJsonString()),
          lastChecked: Value(now),
          currentPrice: updatedPrice != null && updatedPrice > 0
              ? Value(updatedPrice)
              : const Value.absent(),
          currency: currency != null && currency.isNotEmpty
              ? Value(currency)
              : const Value.absent(),
          imageUrl: imageUrl != null && imageUrl.isNotEmpty
              ? Value(imageUrl)
              : const Value.absent(),
          pendingPrice: const Value(null),
          pendingPriceTimestamp: const Value(null),
          failureReason: const Value(null),
        ),
      );
      if (updatedPrice != null && updatedPrice > 0) {
        await into(priceHistoryEntries).insert(
          PriceHistoryEntriesCompanion.insert(
            productId: productId,
            price: updatedPrice,
            timestamp: now,
            note: const Value('Recaptured selector'),
          ),
        );
      }
    });
  }

  Stream<Product?> watchProductById(int id) =>
      (select(products)..where((p) => p.id.equals(id))).watchSingleOrNull();

  Stream<List<PriceHistoryEntry>> watchPriceHistoryForProduct(int productId) {
    return (select(priceHistoryEntries)
          ..where((e) => e.productId.equals(productId))
          ..orderBy([(e) => OrderingTerm.asc(e.timestamp)]))
        .watch();
  }

  Stream<List<Product>> watchDeletedProducts() {
    return (select(products)
          ..where((p) => p.isDeleted.equals(true))
          ..orderBy([(p) => OrderingTerm.desc(p.deletedAt)]))
        .watch();
  }

  Stream<List<Tag>> watchAllTags() {
    return (select(tags)..orderBy([(t) => OrderingTerm.asc(t.name)])).watch();
  }

  Stream<List<Tag>> watchTagsForProduct(int productId) {
    final query = select(tags).join([
      innerJoin(productTags, productTags.tagId.equalsExp(tags.id)),
    ])..where(productTags.productId.equals(productId));
    return query.map((row) => row.readTable(tags)).watch();
  }

  Stream<Map<int, Set<int>>> watchProductTagIdsMap() {
    return select(productTags).watch().map((rows) {
      final map = <int, Set<int>>{};
      for (final row in rows) {
        map.putIfAbsent(row.productId, () => <int>{}).add(row.tagId);
      }
      return map;
    });
  }

  Future<int> updateProduct(int id, ProductsCompanion entry) =>
      (update(products)..where((p) => p.id.equals(id))).write(entry);

  Future<void> setProductTags({
    required int productId,
    required Set<int> tagIds,
  }) {
    return transaction(() async {
      await (delete(
        productTags,
      )..where((pt) => pt.productId.equals(productId))).go();
      for (final tagId in tagIds) {
        await into(productTags).insert(
          ProductTagsCompanion.insert(productId: productId, tagId: tagId),
          mode: InsertMode.insertOrIgnore,
        );
      }
    });
  }

  Future<int> softDeleteProduct(int id) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return (update(products)..where((p) => p.id.equals(id))).write(
      ProductsCompanion(
        isDeleted: const Value(true),
        deletedAt: Value(now),
        isActive: const Value(false),
      ),
    );
  }

  Future<int> restoreProduct(int id) {
    return (update(products)..where((p) => p.id.equals(id))).write(
      const ProductsCompanion(
        isDeleted: Value(false),
        deletedAt: Value(null),
        isActive: Value(true),
      ),
    );
  }

  Future<int> toggleProductActive(int id, bool isActive) {
    return (update(products)..where((p) => p.id.equals(id))).write(
      ProductsCompanion(
        isActive: Value(isActive),
        pauseReason: isActive ? const Value(null) : const Value('USER_PAUSED'),
      ),
    );
  }

  Future<int> updateTag({
    required int id,
    required String name,
    required int colorArgb,
  }) {
    return (update(tags)..where((t) => t.id.equals(id))).write(
      TagsCompanion(name: Value(name), colorArgb: Value(colorArgb)),
    );
  }

  Future<int> deleteTag(int id) =>
      (delete(tags)..where((t) => t.id.equals(id))).go();

  Stream<List<NotificationHistoryEntry>> watchAllNotifications() {
    return (select(
      notificationHistoryEntries,
    )..orderBy([(n) => OrderingTerm.desc(n.timestamp)])).watch();
  }

  Stream<int> watchUnreadNotificationCount() {
    return (select(
      notificationHistoryEntries,
    )..where((n) => n.isRead.equals(false))).watch().map((rows) => rows.length);
  }

  Future<int> markNotificationRead(int id) {
    return (update(notificationHistoryEntries)..where((n) => n.id.equals(id)))
        .write(const NotificationHistoryEntriesCompanion(isRead: Value(true)));
  }

  Future<int> markAllNotificationsRead() {
    return (update(notificationHistoryEntries)
          ..where((n) => n.isRead.equals(false)))
        .write(const NotificationHistoryEntriesCompanion(isRead: Value(true)));
  }

  Future<int> clearAllNotifications() =>
      delete(notificationHistoryEntries).go();

  Future<int> storePendingPrice({
    required int productId,
    required double pendingPrice,
    required int timestampMs,
  }) {
    return (update(products)..where((p) => p.id.equals(productId))).write(
      ProductsCompanion(
        pendingPrice: Value(pendingPrice),
        pendingPriceTimestamp: Value(timestampMs),
        lastChecked: Value(timestampMs),
        failureReason: const Value(null),
      ),
    );
  }

  Future<int> recordCheckFailure({
    required int productId,
    required String reason,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return (update(products)..where((p) => p.id.equals(productId))).write(
      ProductsCompanion(lastChecked: Value(now), failureReason: Value(reason)),
    );
  }

  Future<int> stampReanchorAttempt(
    int productId, {
    required bool succeeded,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final current = await getProductById(productId);
    final nextCount = succeeded
        ? 0
        : ((current?.reanchorFailureCount ?? 0) + 1);
    return (update(products)..where((p) => p.id.equals(productId))).write(
      ProductsCompanion(
        lastReanchorTimestamp: Value(now),
        reanchorFailureCount: Value(nextCount),
      ),
    );
  }

  Future<void> commitEvaluatedPrice({
    required int productId,
    required double newPrice,
    String? newCurrency,
    required bool isOutOfStock,
    required bool recordHistory,
    required int timestampMs,
  }) {
    return transaction(() async {
      final current = await getProductById(productId);
      final nextOutOfStockSince = isOutOfStock
          ? (current?.outOfStockSince ?? timestampMs)
          : null;
      await (update(products)..where((p) => p.id.equals(productId))).write(
        ProductsCompanion(
          currentPrice: Value(newPrice),
          currency: newCurrency != null
              ? Value(newCurrency)
              : const Value.absent(),
          lastChecked: Value(timestampMs),
          isOutOfStock: Value(isOutOfStock),
          outOfStockSince: Value(nextOutOfStockSince),
          pendingPrice: const Value(null),
          pendingPriceTimestamp: const Value(null),
          failureReason: const Value(null),
          reanchorFailureCount: const Value(0),
        ),
      );
      if (recordHistory) {
        await into(priceHistoryEntries).insert(
          PriceHistoryEntriesCompanion.insert(
            productId: productId,
            price: newPrice,
            timestamp: timestampMs,
            note: const Value('Auto check'),
          ),
        );
        await prunePriceHistoryForProduct(productId);
      }
    });
  }

  /// Bounds stored price history per product while preserving the earliest
  /// baseline entry (used for initial-price deltas and total saved).
  Future<void> prunePriceHistoryForProduct(
    int productId, {
    int maxEntries = 1000,
  }) async {
    if (maxEntries < 2) return;
    final rows =
        await (select(priceHistoryEntries)
              ..where((e) => e.productId.equals(productId))
              ..orderBy([
                (e) => OrderingTerm.asc(e.timestamp),
                (e) => OrderingTerm.asc(e.id),
              ]))
            .get();
    if (rows.length <= maxEntries) return;
    final deleteCount = rows.length - maxEntries;
    final idsToDelete = rows
        .skip(1)
        .take(deleteCount)
        .map((r) => r.id)
        .toList();
    await (delete(
      priceHistoryEntries,
    )..where((e) => e.id.isIn(idsToDelete))).go();
  }

  Future<int> insertWatchLog(
    WatchLogEntriesCompanion entry, {
    int maxEntriesPerProduct = 100,
  }) {
    return transaction(() async {
      final id = await into(watchLogEntries).insert(entry);
      if (entry.productId.present) {
        await pruneWatchLogsForProduct(
          entry.productId.value,
          maxEntries: maxEntriesPerProduct,
        );
      }
      return id;
    });
  }

  Future<void> pruneWatchLogsForProduct(
    int productId, {
    int maxEntries = 100,
  }) async {
    final rows =
        await (select(watchLogEntries)
              ..where((w) => w.productId.equals(productId))
              ..orderBy([
                (w) => OrderingTerm.desc(w.timestamp),
                (w) => OrderingTerm.desc(w.id),
              ]))
            .get();
    if (rows.length <= maxEntries) return;
    final idsToDelete = rows.skip(maxEntries).map((r) => r.id).toList();
    await (delete(watchLogEntries)..where((w) => w.id.isIn(idsToDelete))).go();
  }

  Stream<List<WatchLogEntry>> watchLogsForProduct(int productId) {
    return (select(watchLogEntries)
          ..where((w) => w.productId.equals(productId))
          ..orderBy([
            (w) => OrderingTerm.desc(w.timestamp),
            (w) => OrderingTerm.desc(w.id),
          ]))
        .watch();
  }

  Future<List<WatchLogEntry>> getWatchLogsForProduct(int productId) {
    return (select(watchLogEntries)
          ..where((w) => w.productId.equals(productId))
          ..orderBy([
            (w) => OrderingTerm.desc(w.timestamp),
            (w) => OrderingTerm.desc(w.id),
          ]))
        .get();
  }

  Future<void> clearWatchLogsForProduct(int productId) async {
    await (delete(
      watchLogEntries,
    )..where((w) => w.productId.equals(productId))).go();
  }

  Future<WatchLogEntry?> getLatestWatchLogForProduct(int productId) {
    return (select(watchLogEntries)
          ..where((w) => w.productId.equals(productId))
          ..orderBy([
            (w) => OrderingTerm.desc(w.timestamp),
            (w) => OrderingTerm.desc(w.id),
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<List<Product>> getActiveTrackedProducts() {
    return (select(products)
          ..where((p) => p.isDeleted.equals(false) & p.isActive.equals(true))
          ..orderBy([(p) => OrderingTerm.asc(p.nextCheckAt)]))
        .get();
  }

  Future<List<Product>> getDueActiveProducts(int nowMs) {
    return (select(products)
          ..where(
            (p) =>
                p.isDeleted.equals(false) &
                p.isActive.equals(true) &
                (p.nextCheckAt.isNull() |
                    p.nextCheckAt.isSmallerOrEqualValue(nowMs)),
          )
          ..orderBy([(p) => OrderingTerm.asc(p.nextCheckAt)]))
        .get();
  }

  Future<int> markCheckStarted(int productId, int nowMs) {
    return (update(products)..where((p) => p.id.equals(productId))).write(
      ProductsCompanion(lastCheckStartedAt: Value(nowMs)),
    );
  }

  /// Atomically claims a check slot for [productId] by setting
  /// `lastCheckStartedAt = nowMs` only if the product is still active, due
  /// (when [requireDue] is true), and outside the deduplication cooldown
  /// (when [ignoreCooldown] is false). Returns `true` if claimed.
  Future<bool> tryClaimProductCheck({
    required int productId,
    required int nowMs,
    required int cooldownMs,
    bool ignoreCooldown = false,
    bool requireDue = false,
  }) async {
    final whereClauses = <String>['id = ?', 'isDeleted = 0', 'isActive = 1'];
    final variables = <Variable<Object>>[
      Variable.withInt(nowMs),
      Variable.withInt(productId),
    ];
    if (requireDue) {
      whereClauses.add('(nextCheckAt IS NULL OR nextCheckAt <= ?)');
      variables.add(Variable.withInt(nowMs));
    }
    if (!ignoreCooldown) {
      whereClauses.add(
        '(lastCheckStartedAt IS NULL OR lastCheckStartedAt <= ?)',
      );
      variables.add(Variable.withInt(nowMs - cooldownMs));
    }
    final updatedRows = await customUpdate(
      'UPDATE products SET lastCheckStartedAt = ? '
      'WHERE ${whereClauses.join(' AND ')}',
      variables: variables,
      updates: {products},
    );
    return updatedRows > 0;
  }

  Future<int> scheduleNextCheck(int productId, int nextCheckAtMs) {
    return (update(products)..where((p) => p.id.equals(productId))).write(
      ProductsCompanion(nextCheckAt: Value(nextCheckAtMs)),
    );
  }

  /// Pulls a future `nextCheckAt` back to [dueAtMs] when an offline check is
  /// skipped, leaving already-overdue timestamps intact without resetting
  /// `lastCheckStartedAt`.
  Future<int> markOfflineDeferred(int productId, int dueAtMs) async {
    final current = await getProductById(productId);
    if (current != null &&
        current.nextCheckAt != null &&
        current.nextCheckAt! <= dueAtMs) {
      return 0;
    }
    return scheduleNextCheck(productId, dueAtMs);
  }

  static const List<int> _domainTagPalette = [
    0xFFE53935,
    0xFF1E88E5,
    0xFF43A047,
    0xFFFB8C00,
    0xFF8E24AA,
    0xFF00897B,
    0xFF3949AB,
    0xFFD81B60,
  ];

  int _domainTagColor(String brand) {
    var hash = 0;
    for (final codeUnit in brand.toLowerCase().codeUnits) {
      hash = (hash * 31 + codeUnit) & 0x7fffffff;
    }
    return _domainTagPalette[hash % _domainTagPalette.length];
  }

  /// Automatically resolves a clean store brand tag for [url], creating it if
  /// not already present (case-insensitive), and attaches it to [productId].
  Future<Tag?> ensureAndAttachDomainTag({
    required int productId,
    required String url,
  }) async {
    final brand = DomainBrandHelper.brandNameForUrl(url).trim();
    if (brand.isEmpty) return null;

    var tag =
        await (select(tags)
              ..where((t) => t.name.lower().equals(brand.toLowerCase())))
            .getSingleOrNull();

    tag ??= await into(tags).insertReturning(
      TagsCompanion.insert(
        name: brand,
        colorArgb: _domainTagColor(brand),
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    await attachTag(productId: productId, tagId: tag.id);
    return tag;
  }

  /// Watches the earliest recorded price for every tracked product so savings
  /// summaries stay live as history entries are created or pruned.
  Stream<Map<int, double>> watchInitialPricesMap() {
    return (select(priceHistoryEntries)..orderBy([
          (e) => OrderingTerm.asc(e.timestamp),
          (e) => OrderingTerm.asc(e.id),
        ]))
        .watch()
        .map((rows) {
          final map = <int, double>{};
          for (final row in rows) {
            map.putIfAbsent(row.productId, () => row.price);
          }
          return map;
        });
  }

  /// Watches the previous recorded price (immediately preceding the latest
  /// reading) for each product so UI cards can show check-over-check deltas.
  Stream<Map<int, double>> watchPreviousPricesMap() {
    return (select(priceHistoryEntries)..orderBy([
          (e) => OrderingTerm.desc(e.timestamp),
          (e) => OrderingTerm.desc(e.id),
        ]))
        .watch()
        .map((rows) {
          final seenLatest = <int>{};
          final prevMap = <int, double>{};
          for (final row in rows) {
            if (seenLatest.add(row.productId)) {
              continue;
            }
            prevMap.putIfAbsent(row.productId, () => row.price);
          }
          return prevMap;
        });
  }

  /// Updates the latest visual screenshot diff status for a screenshot-tracked item.
  Future<void> recordVisualCheckResult({
    required int productId,
    required double diffPercent,
    required int checkedAt,
    String? imageUrl,
    bool clearError = true,
  }) async {
    await (update(products)..where((p) => p.id.equals(productId))).write(
      ProductsCompanion(
        lastChecked: Value(checkedAt),
        lastVisualDiffPercent: Value(diffPercent),
        failureReason: clearError ? const Value(null) : const Value.absent(),
        imageUrl: imageUrl != null ? Value(imageUrl) : const Value.absent(),
      ),
    );
  }

  /// Updates the high-priority alarm toggle for a tracked item.
  Future<void> setProductHighPriority(int productId, bool enabled) async {
    await (update(products)..where((p) => p.id.equals(productId))).write(
      ProductsCompanion(isHighPriority: Value(enabled)),
    );
  }
}
