import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/providers.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/core/tracking/tracking_types.dart';
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/data/preferences/user_preferences_repository.dart';
import 'package:trackup/features/edit_product/edit_product_screen.dart';
import 'package:trackup/features/home/home_screen.dart';
import 'package:trackup/services/share/share_intent_service.dart';
import 'package:trackup/services/widget/watchlist_widget_sync.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('ShareIntentService', () {
    test('extracts normalized http/https URLs from shared text', () {
      expect(
        ShareIntentService.extractFirstUrl(
          'Check out this deal: https://store.example.com/item/42?ref=1!',
        ),
        'https://store.example.com/item/42?ref=1',
      );
      expect(
        ShareIntentService.extractFirstUrl('http://shop.test/p'),
        'http://shop.test/p',
      );
      expect(ShareIntentService.extractFirstUrl('Just plain notes'), isNull);
    });
  });

  group('Per-product custom intervals', () {
    test('persists, resolves, and clears custom check intervals', () async {
      final repo = UserPreferencesRepository();
      await repo.setCheckIntervalMinutes(180);

      await repo.setPerProductCustomInterval(productId: 7, minutes: 15);
      final loaded = await repo.load();
      expect(loaded.customIntervalFor(7), 15);
      expect(loaded.effectiveIntervalMinutesFor(7), 15);
      expect(loaded.effectiveIntervalMinutesFor(99), 180);

      await repo.setPerProductCustomInterval(productId: 7, minutes: null);
      final cleared = await repo.load();
      expect(cleared.customIntervalFor(7), isNull);
      expect(cleared.effectiveIntervalMinutesFor(7), 180);
    });
  });

  group('WatchlistWidgetSync', () {
    test('serializes up to 5 active products into JSON snapshot', () {
      final now = DateTime.now().millisecondsSinceEpoch;
      final products = [
        for (var i = 1; i <= 7; i++)
          Product(
            id: i,
            name: 'Item $i',
            url: 'https://shop.example.com/$i',
            currency: 'USD',
            currentPrice: 10.0 * i,
            targetPrice: i == 1 ? 15.0 : null,
            lastChecked: now,
            isActive: i != 2,
            notifyOnDecrease: true,
            notifyOnIncrease: false,
            notifyOnSignificantChange: false,
            significantChangePercent: 5,
            createdAt: now,
            notes: '',
            notifyOnTargetHit: true,
            sortOrder: 0,
            priceExtractionConfigJson: null,
            imageUrl: null,
            isDeleted: false,
            deletedAt: null,
            isOutOfStock: false,
            outOfStockSince: null,
            pendingPrice: null,
            pendingPriceTimestamp: null,
            reanchorFailureCount: 0,
            lastReanchorTimestamp: null,
            failureReason: null,
            pauseReason: null,
            nextCheckAt: null,
            lastCheckStartedAt: null,
            preferredFetchMode: 'auto',
            trackingMode: TrackingMode.price.dbValue,
            visualDiffThreshold: 5,
            isHighPriority: false,
          ),
      ];

      final payload = WatchlistWidgetSync.buildWidgetPayload(products);
      expect(payload, contains('"Item 1"'));
      expect(payload, isNot(contains('"Item 2"'))); // paused excluded
      expect(payload, isNot(contains('"Item 7"'))); // capped at 5
    });
  });

  group('HomeScreen multi-select bulk actions', () {
    testWidgets('long-press enters selection mode and bulk-pauses items', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final now = DateTime.now().millisecondsSinceEpoch;
      final id = await db.insertProduct(
        ProductsCompanion.insert(
          name: 'Studio Microphone',
          url: 'https://audio.example.com/mic',
          currentPrice: 149.0,
          createdAt: now,
        ),
      );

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
            home: const HomeScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.longPress(find.text('Studio Microphone'));
      await tester.pumpAndSettle();

      expect(find.text('1 selected'), findsAtLeastNWidgets(1));
      expect(find.byTooltip('Pause Selected'), findsOneWidget);
      await tester.tap(find.byTooltip('Pause Selected'));
      await tester.pumpAndSettle();

      final updated = await db.getProductById(id);
      expect(updated!.isActive, isFalse);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    });
  });

  group('EditProductScreen per-product Check Cadence', () {
    testWidgets('selecting 15m chip saves custom per-product check cadence', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final now = DateTime.now().millisecondsSinceEpoch;
      final id = await db.insertProduct(
        ProductsCompanion.insert(
          name: 'Mechanical Keyboard',
          url: 'https://keys.example.com/tkl',
          currentPrice: 129.0,
          createdAt: now,
        ),
      );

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
            home: EditProductScreen(productId: id),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.byType(ListView), const Offset(0, -550));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Check Frequency'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byType(Slider).last);
      await tester.pumpAndSettle();
      final sliderRect = tester.getRect(find.byType(Slider).last);
      await tester.tapAt(Offset(sliderRect.left + 8, sliderRect.center.dy));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Fast HTTP'));
      await tester.tap(find.text('Fast HTTP'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save Changes'));
      await tester.pumpAndSettle();

      final loaded = await UserPreferencesRepository().load();
      expect(loaded.customIntervalFor(id), 15);
      expect(loaded.effectiveIntervalMinutesFor(id), 15);
      final updatedProduct = await db.getProductById(id);
      expect(updatedProduct!.preferredFetchMode, 'http_only');

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    });
  });
}
