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
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/features/notifications/notification_history_screen.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('NotificationHistoryScreen lists alerts and marks all read', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    final now = DateTime.now().millisecondsSinceEpoch;
    final productId = await db.insertProduct(
      ProductsCompanion.insert(
        name: 'Ergonomic Chair',
        url: 'https://office.example.com/chair',
        currentPrice: 249.0,
        createdAt: now,
      ),
    );
    await db.insertNotificationHistory(
      NotificationHistoryEntriesCompanion.insert(
        productId: productId,
        productName: 'Ergonomic Chair',
        productUrl: 'https://office.example.com/chair',
        oldPrice: 349.0,
        newPrice: 249.0,
        currency: 'USD',
        timestamp: now,
        changeType: 'DROP',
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
          home: const NotificationHistoryScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ergonomic Chair'), findsOneWidget);
    expect(find.text('DROP'), findsOneWidget);

    final beforeRows = await db.select(db.notificationHistoryEntries).get();
    expect(beforeRows.single.isRead, isFalse);

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    final afterRows = await db.select(db.notificationHistoryEntries).get();
    expect(afterRows.single.isRead, isTrue);

    await tester.tap(find.byTooltip('Clear all'));
    await tester.pumpAndSettle();
    expect(find.text('Clear notification history?'), findsOneWidget);

    await tester.tap(find.text('Clear All'));
    await tester.pumpAndSettle();

    final clearedRows = await db.select(db.notificationHistoryEntries).get();
    expect(clearedRows, isEmpty);
    expect(
      find.text('No price alerts yet. Drops and target hits will appear here.'),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });
}
