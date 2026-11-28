import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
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
    'supports CRUD across all 5 tables and cascades on product delete',
    () async {
      final now = DateTime.now().millisecondsSinceEpoch;
      final productId = await db.insertProduct(
        ProductsCompanion.insert(
          name: 'Wireless Headphones',
          url: 'https://example.com/headphones',
          currentPrice: 149.99,
          createdAt: now,
          targetPrice: const Value(120.0),
        ),
      );

      await db.insertPriceHistory(
        PriceHistoryEntriesCompanion.insert(
          productId: productId,
          price: 149.99,
          timestamp: now,
          note: const Value('Initial capture'),
        ),
      );

      await db.insertNotificationHistory(
        NotificationHistoryEntriesCompanion.insert(
          productId: productId,
          productName: 'Wireless Headphones',
          productUrl: 'https://example.com/headphones',
          oldPrice: 179.99,
          newPrice: 149.99,
          currency: 'USD',
          timestamp: now,
          changeType: 'DROP',
        ),
      );

      final tagId = await db.insertTag(
        TagsCompanion.insert(
          name: 'Audio',
          colorArgb: 0xFFDE5C53,
          createdAt: now,
        ),
      );
      await db.attachTag(productId: productId, tagId: tagId);

      expect(await db.getProductById(productId), isNotNull);
      expect((await db.getPriceHistoryForProduct(productId)).length, 1);
      expect((await db.getNotificationsForProduct(productId)).length, 1);
      expect((await db.getTagsForProduct(productId)).map((t) => t.name), [
        'Audio',
      ]);

      await db.hardDeleteProduct(productId);

      expect(await db.getProductById(productId), isNull);
      expect(await db.getPriceHistoryForProduct(productId), isEmpty);
      expect(await db.getNotificationsForProduct(productId), isEmpty);
      expect(await db.getTagsForProduct(productId), isEmpty);
    },
  );

  test('enforces unique index on tags.name', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.insertTag(
      TagsCompanion.insert(name: 'Tech', colorArgb: 0xFF468BEE, createdAt: now),
    );

    await expectLater(
      () => db.insertTag(
        TagsCompanion.insert(
          name: 'Tech',
          colorArgb: 0xFF22A752,
          createdAt: now,
        ),
      ),
      throwsException,
    );
  });
}
