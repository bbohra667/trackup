import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/providers.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/features/home/home_screen.dart';
import 'package:trackup/features/product_details/product_details_screen.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('HomeScreen Dashboard Summary Card', () {
    testWidgets(
      'displays Total Saved, Tracked, Price Drops, Last Check, and Check All button',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final now = DateTime.now().millisecondsSinceEpoch;

        // Initial ₹25,000 dropped to ₹19,979 -> ₹5,021 saved.
        final phoneId = await db.createProductWithInitialHistory(
          initialPrice: 25000,
          product: ProductsCompanion.insert(
            name: 'Nova X5 Phone',
            url: 'https://www.flipkart.com/nova-x5',
            currentPrice: 25000,
            currency: const Value('INR'),
            lastChecked: Value(now - 2 * 60 * 1000),
            createdAt: now - 10000,
          ),
        );
        await db.updateProduct(
          phoneId,
          const ProductsCompanion(currentPrice: Value(19979)),
        );

        await db.createProductWithInitialHistory(
          initialPrice: 5000,
          product: ProductsCompanion.insert(
            name: 'Smart Speaker',
            url: 'https://www.amazon.in/dp/SPK1',
            currentPrice: 5000,
            currency: const Value('INR'),
            createdAt: now - 5000,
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

        expect(find.text('Total Saved'), findsOneWidget);
        expect(find.textContaining('5,021'), findsOneWidget);
        expect(find.text('Tracked'), findsOneWidget);
        expect(find.text('2'), findsAtLeastNWidgets(1));
        expect(find.text('Price Drops'), findsAtLeastNWidgets(1));
        expect(find.text('1'), findsAtLeastNWidgets(1));
        expect(find.text('Last Check'), findsOneWidget);
        expect(find.text('2m ago'), findsOneWidget);
        expect(find.text('Check All'), findsOneWidget);
        expect(find.textContaining('20% added'), findsOneWidget);
        expect(find.text('Original price'), findsOneWidget);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
      },
    );
  });

  group('ProductDetailsScreen Watch Log & Actions redesign', () {
    testWidgets(
      'collapses unchanged checks, hides quarantined jargon, expands via SHOW ALL ACTIVITY, and renders clean actions',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final now = DateTime.now().millisecondsSinceEpoch;

        final id = await db.createProductWithInitialHistory(
          initialPrice: 87450,
          product: ProductsCompanion.insert(
            name: 'Flagship Laptop',
            url: 'https://store.example.com/laptop',
            currentPrice: 87530,
            currency: const Value('INR'),
            nextCheckAt: Value(now + 44 * 60 * 1000),
            createdAt: now - 500000,
          ),
        );

        // Insert logs newest -> oldest via timestamps.
        for (var k = 0; k < 3; k++) {
          await db.insertWatchLog(
            WatchLogEntriesCompanion.insert(
              productId: id,
              timestamp: now - (k + 1) * 60000,
              trigger: 'background_sweep',
              status: 'unchanged',
              observedPrice: const Value(87530),
              currency: const Value('INR'),
            ),
          );
        }
        await db.insertWatchLog(
          WatchLogEntriesCompanion.insert(
            productId: id,
            timestamp: now - 240000,
            trigger: 'background_sweep',
            status: 'rose',
            observedPrice: const Value(87530),
            deltaPercent: const Value(0.1),
            currency: const Value('INR'),
          ),
        );
        await db.insertWatchLog(
          WatchLogEntriesCompanion.insert(
            productId: id,
            timestamp: now - 300000,
            trigger: 'background_sweep',
            status: 'quarantined',
            observedPrice: const Value(42000),
            currency: const Value('INR'),
          ),
        );
        await db.insertWatchLog(
          WatchLogEntriesCompanion.insert(
            productId: id,
            timestamp: now - 360000,
            trigger: 'background_sweep',
            status: 'dropped',
            observedPrice: const Value(87442),
            deltaPercent: const Value(-0.01),
            currency: const Value('INR'),
          ),
        );
        await db.insertWatchLog(
          WatchLogEntriesCompanion.insert(
            productId: id,
            timestamp: now - 420000,
            trigger: 'background_sweep',
            status: 'failed',
            message: const Value('Timeout'),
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
              home: ProductDetailsScreen(productId: id),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Persistent bottom navigation bar and top Edit action are visible without scrolling.
        expect(find.text('Check Now'), findsOneWidget);
        expect(find.byTooltip('Open Store'), findsOneWidget);
        expect(find.byTooltip('Share Deal'), findsOneWidget);
        expect(find.byTooltip('Recapture'), findsOneWidget);
        expect(find.byTooltip('Edit Product'), findsOneWidget);
        expect(find.byTooltip('More actions'), findsOneWidget);

        await tester.tap(find.byTooltip('More actions'));
        await tester.pumpAndSettle();

        expect(find.text('Pause Tracking'), findsOneWidget);
        expect(find.text('Delete Product'), findsOneWidget);

        Navigator.of(tester.element(find.text('Pause Tracking'))).pop();
        await tester.pumpAndSettle();

        // Switch chart ranges (1D, 1W, 1M, 1Y) cleanly.
        expect(find.text('1D'), findsOneWidget);
        expect(find.text('1W'), findsOneWidget);
        expect(find.text('1M'), findsOneWidget);
        expect(find.text('1Y'), findsOneWidget);
        await tester.tap(find.text('1W'));
        await tester.pumpAndSettle();
        expect(find.text('Price History (1W)'), findsOneWidget);

        await tester.ensureVisible(find.text('Watch Log'));
        await tester.tap(find.text('Watch Log'));
        await tester.pumpAndSettle();

        expect(find.text('Next check'), findsOneWidget);
        expect(find.textContaining('No change · 3 checks'), findsOneWidget);
        expect(find.textContaining('Rose 0.1%'), findsOneWidget);
        expect(find.text('Verifying unusual price'), findsOneWidget);
        expect(find.textContaining('Quarantined'), findsNothing);
        expect(find.text('Clear Log'), findsOneWidget);

        await tester.ensureVisible(find.text('SHOW ALL ACTIVITY'));
        await tester.pumpAndSettle();
        expect(find.text('SHOW ALL ACTIVITY'), findsOneWidget);

        // Expand hidden rows so the bottom baseline entry becomes visible.
        await tester.tap(find.text('SHOW ALL ACTIVITY'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('First price recorded'));
        await tester.pumpAndSettle();
        expect(find.text('SHOW LESS'), findsOneWidget);
        expect(find.text('First price recorded'), findsOneWidget);

        // Clear Watch Log removes entries cleanly.
        await tester.ensureVisible(find.text('Clear Log'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Clear Log'));
        await tester.pumpAndSettle();
        expect(find.text('Watch Log (0)'), findsOneWidget);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
      },
    );
  });
}
