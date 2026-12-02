import 'dart:convert';

import 'package:crypto/crypto.dart';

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
import 'package:trackup/data/preferences/user_preferences.dart';
import 'package:trackup/data/preferences/user_preferences_repository.dart';
import 'package:trackup/features/settings/backup_restore_sheet.dart';
import 'package:trackup/features/settings/settings_screen.dart';
import 'package:trackup/services/backup/backup_restore_service.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('BackupRestoreService', () {
    const service = BackupRestoreService();

    test(
      'exports with SHA-256 checksum and restores identically via replaceAll',
      () async {
        final db1 = AppDatabase(NativeDatabase.memory());
        final prefsRepo = UserPreferencesRepository();
        final now = DateTime.now().millisecondsSinceEpoch;

        final p1 = await db1.insertProduct(
          ProductsCompanion.insert(
            name: 'Studio Desk',
            url: 'https://shop.example.com/desk',
            currentPrice: 299.0,
            targetPrice: const Value(250.0),
            createdAt: now,
            preferredFetchMode: const Value('http_only'),
          ),
        );
        await db1.insertPriceHistory(
          PriceHistoryEntriesCompanion.insert(
            productId: p1,
            price: 329.0,
            timestamp: now - 10000,
          ),
        );
        await db1.insertWatchLog(
          WatchLogEntriesCompanion.insert(
            productId: p1,
            timestamp: now - 5000,
            trigger: 'background_sweep',
            status: 'dropped',
            observedPrice: const Value(299.0),
          ),
        );
        final tagId = await db1.insertTag(
          TagsCompanion.insert(
            name: 'Home Office',
            colorArgb: 0xFFD25340,
            createdAt: now,
          ),
        );
        await db1.attachTag(productId: p1, tagId: tagId);

        await prefsRepo.setPerProductCustomInterval(productId: p1, minutes: 30);
        final prefs = (await prefsRepo.load()).copyWith(
          checkIntervalMinutes: 45,
          accentColor: 'teal',
        );

        final rawJson = await service.exportBackupJson(
          db: db1,
          prefs: prefs,
          includeWatchLogs: true,
        );
        await db1.close();

        final preview = service.parseAndValidateBackup(rawJson);
        expect(preview.productCount, 1);
        expect(preview.historyCount, 1);
        expect(preview.tagCount, 1);
        expect(preview.watchLogCount, 1);

        final db2 = AppDatabase(NativeDatabase.memory());
        await db2.insertProduct(
          ProductsCompanion.insert(
            name: 'Old Unwanted Item',
            url: 'https://shop.example.com/old',
            currentPrice: 10.0,
            createdAt: now,
          ),
        );

        final result = await service.restoreBackup(
          preview: preview,
          db: db2,
          prefsRepo: UserPreferencesRepository(),
          strategy: RestoreStrategy.replaceAll,
        );

        expect(result.productsImported, 1);
        expect(result.tagsImported, 1);
        expect(result.historyImported, 1);

        final restoredProducts = await db2.getActiveTrackedProducts();
        expect(restoredProducts.length, 1);
        expect(restoredProducts.first.name, 'Studio Desk');
        expect(restoredProducts.first.preferredFetchMode, 'http_only');
        expect(
          (await db2.getTagsForProduct(restoredProducts.first.id)).first.name,
          'Home Office',
        );
        expect(
          (await db2.getWatchLogsForProduct(restoredProducts.first.id)).length,
          1,
        );

        final reloadedPrefs = await UserPreferencesRepository().load();
        expect(reloadedPrefs.checkIntervalMinutes, 45);
        expect(reloadedPrefs.accentColor, 'teal');
        expect(reloadedPrefs.customIntervalFor(restoredProducts.first.id), 30);

        await db2.close();
      },
    );

    test(
      'merge strategy preserves existing items and deduplicates matching URLs',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        final prefsRepo = UserPreferencesRepository();
        final now = DateTime.now().millisecondsSinceEpoch;

        final existingId = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Existing Monitor',
            url: 'https://shop.example.com/monitor',
            currentPrice: 400.0,
            createdAt: now,
          ),
        );
        await db.insertPriceHistory(
          PriceHistoryEntriesCompanion.insert(
            productId: existingId,
            price: 400.0,
            timestamp: now - 1000,
          ),
        );

        // Export another item from a separate source DB.
        final sourceDb = AppDatabase(NativeDatabase.memory());
        final mId = await sourceDb.insertProduct(
          ProductsCompanion.insert(
            name: 'Existing Monitor',
            url: 'https://shop.example.com/monitor',
            currentPrice: 380.0,
            createdAt: now,
          ),
        );
        await sourceDb.insertPriceHistory(
          PriceHistoryEntriesCompanion.insert(
            productId: mId,
            price: 380.0,
            timestamp: now - 2000,
          ),
        );
        await sourceDb.insertProduct(
          ProductsCompanion.insert(
            name: 'Brand New Mouse',
            url: 'https://shop.example.com/mouse',
            currentPrice: 69.0,
            createdAt: now,
          ),
        );

        final json = await service.exportBackupJson(
          db: sourceDb,
          prefs: const UserPreferences(),
        );
        await sourceDb.close();

        final preview = service.parseAndValidateBackup(json);
        final result = await service.restoreBackup(
          preview: preview,
          db: db,
          prefsRepo: prefsRepo,
          strategy: RestoreStrategy.merge,
        );

        expect(result.productsImported, 1); // only Brand New Mouse
        final all = await db.getActiveTrackedProducts();
        expect(all.length, 2);
        expect((await db.getPriceHistoryForProduct(existingId)).length, 2);

        await db.close();
      },
    );

    test('rejects tampered SHA-256 checksums and non-http(s) URLs', () async {
      final db = AppDatabase(NativeDatabase.memory());
      final now = DateTime.now().millisecondsSinceEpoch;
      await db.insertProduct(
        ProductsCompanion.insert(
          name: 'Item',
          url: 'https://shop.example.com/item',
          currentPrice: 50.0,
          createdAt: now,
        ),
      );
      final raw = await service.exportBackupJson(
        db: db,
        prefs: const UserPreferences(),
      );
      await db.close();

      final tampered = raw.replaceFirst('50.0', '1.0');
      expect(
        () => service.parseAndValidateBackup(tampered),
        throwsA(isA<FormatException>()),
      );

      // Re-sign an invalid javascript: URL to ensure URL guard still triggers.
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final payload = map['payload'] as Map<String, dynamic>;
      final products = payload['products'] as List<dynamic>;
      (products.first as Map<String, dynamic>)['url'] = 'javascript:alert(1)';
      (map['metadata'] as Map<String, dynamic>)['sha256'] = sha256
          .convert(utf8.encode(jsonEncode(payload)))
          .toString();
      expect(
        () => service.parseAndValidateBackup(jsonEncode(map)),
        throwsA(isA<FormatException>()),
      );
    });
  });

  testWidgets('SettingsScreen opens BackupRestoreSheet', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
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
          home: const SettingsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Backup & Restore'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Backup & Restore'));
    await tester.pumpAndSettle();

    expect(find.byType(BackupRestoreSheet), findsOneWidget);
    expect(find.text('Export Backup (.json)'), findsOneWidget);
    expect(find.text('Choose Backup File'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });
}
