import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/core/tracking/price_tracking_config.dart';
import 'package:trackup/data/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'createProductWithInitialHistory and recapture update work atomically',
    () async {
      final now = DateTime.now().millisecondsSinceEpoch;
      final id = await db.createProductWithInitialHistory(
        initialPrice: 299.0,
        product: ProductsCompanion.insert(
          name: 'Mechanical Keyboard',
          url: 'https://shop.example.com/kb',
          currentPrice: 299.0,
          createdAt: now,
        ),
      );

      final initialHistory = await db.getPriceHistoryForProduct(id);
      expect(initialHistory.length, 1);
      expect(initialHistory.first.price, 299.0);

      await db.updateProductExtractionConfig(
        productId: id,
        config: const PriceTrackingConfig(cssSelectors: ['.price-now']),
        updatedPrice: 249.0,
        currency: 'EUR',
        imageUrl: 'https://cdn.example.com/kb.jpg',
      );

      final updated = await db.getProductById(id);
      expect(updated!.currentPrice, 249.0);
      expect(updated.currency, 'EUR');
      expect(updated.imageUrl, 'https://cdn.example.com/kb.jpg');

      final historyAfter = await db.getPriceHistoryForProduct(id);
      expect(historyAfter.length, 2);
      expect(historyAfter.last.price, 249.0);
    },
  );

  test(
    'softDeleteProduct moves to trash and restoreProduct restores it',
    () async {
      final now = DateTime.now().millisecondsSinceEpoch;
      final id = await db.insertProduct(
        ProductsCompanion.insert(
          name: 'Desk Lamp',
          url: 'https://shop.example.com/lamp',
          currentPrice: 45.0,
          createdAt: now,
        ),
      );

      await db.softDeleteProduct(id);
      expect((await db.watchActiveProducts().first), isEmpty);
      final trashed = await db.watchDeletedProducts().first;
      expect(trashed.length, 1);
      expect(trashed.first.isActive, isFalse);

      await db.restoreProduct(id);
      expect((await db.watchDeletedProducts().first), isEmpty);
      final active = await db.watchActiveProducts().first;
      expect(active.length, 1);
      expect(active.first.isActive, isTrue);
    },
  );

  test('setProductTags replaces tags and deleteTag cascades cleanly', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final productId = await db.insertProduct(
      ProductsCompanion.insert(
        name: 'Monitor',
        url: 'https://shop.example.com/monitor',
        currentPrice: 399.0,
        createdAt: now,
      ),
    );
    final t1 = await db.insertTag(
      TagsCompanion.insert(
        name: 'Office',
        colorArgb: 0xFF468BEE,
        createdAt: now,
      ),
    );
    final t2 = await db.insertTag(
      TagsCompanion.insert(
        name: 'Deals',
        colorArgb: 0xFF22A752,
        createdAt: now,
      ),
    );

    await db.setProductTags(productId: productId, tagIds: {t1, t2});
    expect((await db.getTagsForProduct(productId)).length, 2);

    await db.setProductTags(productId: productId, tagIds: {t2});
    final afterReplace = await db.getTagsForProduct(productId);
    expect(afterReplace.map((t) => t.name), ['Deals']);

    await db.updateTag(id: t2, name: 'Hot Deals', colorArgb: 0xFFDE5C53);
    expect((await db.getTagsForProduct(productId)).first.name, 'Hot Deals');

    await db.deleteTag(t2);
    expect(await db.getTagsForProduct(productId), isEmpty);
  });
}
