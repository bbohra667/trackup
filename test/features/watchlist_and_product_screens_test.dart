import 'package:drift/drift.dart' show driftRuntimeOptions, Value;
import 'package:drift/native.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/providers.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/features/edit_product/edit_product_screen.dart';
import 'package:trackup/features/product_details/product_details_screen.dart';
import 'package:trackup/features/search/search_screen.dart';
import 'package:trackup/features/tags/manage_tags_screen.dart';
import 'package:trackup/features/trash/recently_deleted_screen.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  Future<void> pumpWithDb(
    WidgetTester tester,
    AppDatabase db,
    Widget home,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWith((ref) {
            ref.onDispose(db.close);
            return db;
          }),
        ],
        child: MaterialApp(
          theme: TrackUpTheme.build(
            brightness: Brightness.light,
            accentKey: 'red',
          ),
          home: home,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> drainDriftTimers(WidgetTester tester, AppDatabase db) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  }

  testWidgets('ManageTagsScreen creates and deletes a tag', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    await pumpWithDb(tester, db, const ManageTagsScreen());

    await tester.tap(find.text('New Tag'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Electronics');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Electronics'), findsOneWidget);

    await tester.tap(find.byTooltip('Delete Tag'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Electronics'), findsNothing);
    await drainDriftTimers(tester, db);
  });

  testWidgets('RecentlyDeletedScreen restores a soft-deleted product', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    final id = await db.insertProduct(
      ProductsCompanion.insert(
        name: 'Coffee Grinder',
        url: 'https://shop.example.com/grinder',
        currentPrice: 89.99,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
    await db.softDeleteProduct(id);

    await pumpWithDb(tester, db, const RecentlyDeletedScreen());
    expect(find.text('Coffee Grinder'), findsOneWidget);

    await tester.tap(find.text('Restore'));
    await tester.pumpAndSettle();

    expect(find.text('Trash is empty.'), findsOneWidget);
    await drainDriftTimers(tester, db);
  });

  testWidgets('SearchScreen filters watchlist by query', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.insertProduct(
      ProductsCompanion.insert(
        name: 'Espresso Machine',
        url: 'https://coffee.example.com/espresso',
        currentPrice: 499.0,
        createdAt: now,
      ),
    );
    await db.insertProduct(
      ProductsCompanion.insert(
        name: 'Mechanical Keyboard',
        url: 'https://tech.example.com/kb',
        currentPrice: 129.0,
        createdAt: now - 1000,
      ),
    );

    await pumpWithDb(tester, db, const SearchScreen());
    expect(find.text('Espresso Machine'), findsOneWidget);
    expect(find.text('Mechanical Keyboard'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Espresso');
    await tester.pumpAndSettle();

    expect(find.text('Espresso Machine'), findsOneWidget);
    expect(find.text('Mechanical Keyboard'), findsNothing);
    await drainDriftTimers(tester, db);
  });

  testWidgets('ProductDetailsScreen renders KPI cards and fl_chart LineChart', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    final now = DateTime.now().millisecondsSinceEpoch;
    final id = await db.insertProduct(
      ProductsCompanion.insert(
        name: 'Noise Cancelling Headphones',
        url: 'https://audio.example.com/anc',
        currentPrice: 199.0,
        targetPrice: const Value(175.0),
        createdAt: now,
      ),
    );
    await db.insertPriceHistory(
      PriceHistoryEntriesCompanion.insert(
        productId: id,
        price: 229.0,
        timestamp: now - 86400000,
      ),
    );
    await db.insertPriceHistory(
      PriceHistoryEntriesCompanion.insert(
        productId: id,
        price: 199.0,
        timestamp: now,
      ),
    );

    await pumpWithDb(tester, db, ProductDetailsScreen(productId: id));

    expect(find.text('Noise Cancelling Headphones'), findsOneWidget);
    expect(find.text('Current'), findsOneWidget);
    expect(find.text('Target'), findsOneWidget);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -200));
    await tester.pumpAndSettle();
    expect(find.byType(LineChart), findsOneWidget);
    await drainDriftTimers(tester, db);
  });

  testWidgets('EditProductScreen saves title and image URL updates', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    final id = await db.insertProduct(
      ProductsCompanion.insert(
        name: 'Camera Lens',
        url: 'https://cam.example.com/50mm',
        currentPrice: 349.0,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );

    await pumpWithDb(tester, db, EditProductScreen(productId: id));

    await tester.enterText(find.byType(TextFormField).first, '50mm Prime Lens');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Product Image URL (optional)'),
      'https://cdn.example.com/50mm.jpg',
    );
    await tester.scrollUntilVisible(
      find.text('Save Changes'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    final updated = await db.getProductById(id);
    expect(updated!.name, '50mm Prime Lens');
    expect(updated.imageUrl, 'https://cdn.example.com/50mm.jpg');
    await drainDriftTimers(tester, db);
  });
}
