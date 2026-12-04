import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/providers.dart';
import 'package:trackup/app/router.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/data/preferences/user_preferences_repository.dart';
import 'package:trackup/features/home/home_screen.dart';
import 'package:trackup/features/home/track_url_bottom_sheet.dart';
import 'package:trackup/features/settings/settings_screen.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('Auto domain tags', () {
    test(
      'ensureAndAttachDomainTag creates and deduplicates store tags',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);
        final now = DateTime.now().millisecondsSinceEpoch;

        final p1 = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Sony Headphones',
            url: 'https://www.amazon.in/dp/B001',
            currentPrice: 19990,
            createdAt: now,
          ),
        );
        final p2 = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Keychron Keyboard',
            url: 'https://amazon.in/dp/B002',
            currentPrice: 8999,
            createdAt: now + 1,
          ),
        );

        final t1 = await db.ensureAndAttachDomainTag(
          productId: p1,
          url: 'https://www.amazon.in/dp/B001',
        );
        final t2 = await db.ensureAndAttachDomainTag(
          productId: p2,
          url: 'https://amazon.in/dp/B002',
        );

        expect(t1, isNotNull);
        expect(t1!.name, 'Amazon');
        expect(t2, isNotNull);
        expect(t2!.id, t1.id);

        final allTags = await db.watchAllTags().first;
        expect(allTags.length, 1);
        expect((await db.getTagsForProduct(p1)).map((t) => t.name), ['Amazon']);
        expect((await db.getTagsForProduct(p2)).map((t) => t.name), ['Amazon']);
      },
    );
  });

  group('TrackUrlBottomSheet', () {
    testWidgets(
      'renders URL input, pastes from clipboard, validates, and pushes WebView route',
      (tester) async {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, (call) async {
              if (call.method == 'Clipboard.getData') {
                return <String, dynamic>{
                  'text': 'Look at this https://www.flipkart.com/item/p1!',
                };
              }
              return null;
            });
        addTearDown(() {
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
              .setMockMethodCallHandler(SystemChannels.platform, null);
        });

        String? navigatedUrl;
        final router = GoRouter(
          initialLocation: '/start',
          routes: [
            GoRoute(
              path: '/start',
              builder: (context, _) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () => showTrackUrlBottomSheet(context),
                    child: const Text('Open Sheet'),
                  ),
                ),
              ),
            ),
            GoRoute(
              path: AppRoutes.webview,
              builder: (_, state) {
                navigatedUrl = state.uri.queryParameters['url'];
                return const Scaffold(body: Text('Mock WebView'));
              },
            ),
          ],
        );

        await tester.pumpWidget(
          MaterialApp.router(
            routerConfig: router,
            theme: TrackUpTheme.build(
              brightness: Brightness.light,
              accentKey: 'red',
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Open Sheet'));
        await tester.pumpAndSettle();

        expect(find.text('Track Product'), findsOneWidget);
        expect(find.text('Paste from Clipboard'), findsOneWidget);

        // Invalid empty submission triggers validation error.
        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();
        expect(
          find.text('Enter a valid http:// or https:// product URL'),
          findsOneWidget,
        );

        // Clipboard paste extracts URL cleanly and navigates to WebView.
        await tester.tap(find.text('Paste from Clipboard'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Continue'));
        await tester.pumpAndSettle();

        expect(find.text('Mock WebView'), findsOneWidget);
        expect(navigatedUrl, 'https://www.flipkart.com/item/p1');
      },
    );
  });

  group('SettingsScreen Default Currency', () {
    testWidgets('displays and updates UserPreferences.currencyCode', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: TrackUpTheme.build(
              brightness: Brightness.light,
              accentKey: 'red',
            ),
            home: const SettingsScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Default Currency'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('Default Currency'));
      await tester.pumpAndSettle();
      expect(find.textContaining('USD — US Dollar'), findsOneWidget);

      await tester.tap(find.text('Default Currency'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'INR');
      await tester.pumpAndSettle();

      await tester.tap(find.textContaining('INR — Indian Rupee'));
      await tester.pumpAndSettle();

      expect(find.textContaining('INR — Indian Rupee'), findsOneWidget);
      final saved = await UserPreferencesRepository().load();
      expect(saved.currencyCode, 'INR');
    });
  });

  group('HomeScreen domain tags and group view', () {
    testWidgets('filters by auto-created tag and toggles Group by Store', (
      tester,
    ) async {
      final db = AppDatabase(NativeDatabase.memory());
      final now = DateTime.now().millisecondsSinceEpoch;

      final p1 = await db.insertProduct(
        ProductsCompanion.insert(
          name: 'Echo Speaker',
          url: 'https://www.amazon.in/dp/ECHO1',
          currentPrice: 4499,
          currency: const Value('INR'),
          createdAt: now,
        ),
      );
      final p2 = await db.insertProduct(
        ProductsCompanion.insert(
          name: 'Nova X5 Phone',
          url: 'https://www.flipkart.com/nova-x5',
          currentPrice: 19979,
          currency: const Value('INR'),
          createdAt: now + 1,
        ),
      );
      await db.ensureAndAttachDomainTag(
        productId: p1,
        url: 'https://www.amazon.in/dp/ECHO1',
      );
      await db.ensureAndAttachDomainTag(
        productId: p2,
        url: 'https://www.flipkart.com/nova-x5',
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

      expect(find.text('Echo Speaker'), findsOneWidget);
      expect(find.text('Nova X5 Phone'), findsOneWidget);
      expect(find.text('Track Product'), findsOneWidget);

      // Filter by auto-created Amazon tag chip (scroll horizontal strip first).
      await tester.ensureVisible(find.widgetWithText(FilterChip, 'Amazon'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilterChip, 'Amazon'));
      await tester.pumpAndSettle();

      expect(find.text('Echo Speaker'), findsOneWidget);
      expect(find.text('Nova X5 Phone'), findsNothing);

      // Clear tag filter so both items appear again.
      await tester.ensureVisible(find.widgetWithText(FilterChip, 'Amazon'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilterChip, 'Amazon'));
      await tester.pumpAndSettle();
      expect(find.text('Nova X5 Phone'), findsOneWidget);

      // Enable Tag Folder view.
      await tester.tap(find.byTooltip('Folder View'));
      await tester.pumpAndSettle();

      expect(find.byTooltip('List View'), findsOneWidget);
      expect(find.text('Amazon'), findsAtLeastNWidgets(2));
      expect(find.text('Flipkart'), findsAtLeastNWidgets(2));
      // Inside folder grid, individual product cards are hidden until folder is tapped.
      expect(find.text('Echo Speaker'), findsNothing);

      // Open Amazon folder card and confirm Echo Speaker opens as a list.
      await tester.ensureVisible(find.byIcon(Icons.folder_rounded).first);
      await tester.tap(find.text('Amazon').last);
      await tester.pumpAndSettle();
      expect(find.text('Echo Speaker'), findsOneWidget);
      expect(find.text('Nova X5 Phone'), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    });
  });
}
