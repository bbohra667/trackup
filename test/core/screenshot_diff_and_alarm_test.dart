import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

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
import 'package:trackup/core/tracking/screenshot_diff_service.dart';
import 'package:trackup/core/tracking/tracking_types.dart';
import 'package:trackup/core/tracking/visual_tracking_config.dart';
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/features/home/home_screen.dart';
import 'package:trackup/features/permissions/permissions_screen.dart';
import 'package:trackup/features/product_details/product_details_screen.dart';
import 'package:trackup/i18n/strings.g.dart';
import 'package:trackup/services/notifications/notification_service.dart';

Future<Uint8List> _makeSolidPng({
  required int width,
  required int height,
  required Color color,
  Rect? accentBlock,
  Color accentColor = const Color(0xFFFF0000),
}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  canvas.drawRect(
    Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
    Paint()..color = color,
  );
  if (accentBlock != null) {
    canvas.drawRect(accentBlock, Paint()..color = accentColor);
  }
  final picture = recorder.endRecording();
  final image = await picture.toImage(width, height);
  try {
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  } finally {
    image.dispose();
    picture.dispose();
  }
}

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    await LocaleSettings.setLocale(AppLocale.en);
  });

  group('VisualTrackingConfig', () {
    test('serializes viewport and normalized crop region cleanly', () {
      const config = VisualTrackingConfig(
        scrollX: 10,
        scrollY: 420,
        viewportWidth: 1080,
        viewportHeight: 1920,
        cropLeft: 0.1,
        cropTop: 0.25,
        cropWidth: 0.8,
        cropHeight: 0.4,
      );
      expect(config.hasCrop, isTrue);

      final parsed = VisualTrackingConfig.tryParseJsonString(
        config.toJsonString(),
      );
      expect(parsed, isNotNull);
      expect(parsed!.scrollY, 420);
      expect(parsed.hasCrop, isTrue);
      expect(parsed.cropWidth, closeTo(0.8, 0.001));

      final fullView = config.copyWith(clearCrop: true);
      expect(fullView.hasCrop, isFalse);
      expect(fullView.toJson().containsKey('cropLeft'), isFalse);
    });
  });

  group('ScreenshotDiffService & ScreenshotStore', () {
    test(
      'computes 0% diff for identical buffers and >0% for changed pixels',
      () {
        final base = RgbaImageBuffer(
          width: 10,
          height: 10,
          pixels: Uint8List.fromList(
            List.generate(100 * 4, (i) => i % 4 == 3 ? 255 : 200),
          ),
        );
        final same = ScreenshotDiffService.compareRgbaBuffers(
          baseline: base,
          latest: base,
        );
        expect(same.diffPercent, 0.0);
        expect(same.changedPixels, 0);

        final modifiedPixels = Uint8List.fromList(base.pixels);
        // Mutate 20 pixels strongly (20%).
        for (var p = 0; p < 20; p++) {
          modifiedPixels[p * 4] = 0;
          modifiedPixels[p * 4 + 1] = 0;
          modifiedPixels[p * 4 + 2] = 0;
        }
        final changed = ScreenshotDiffService.compareRgbaBuffers(
          baseline: base,
          latest: RgbaImageBuffer(
            width: 10,
            height: 10,
            pixels: modifiedPixels,
          ),
        );
        expect(changed.diffPercent, closeTo(20.0, 0.01));
        expect(changed.changedPixels, 20);
      },
    );

    test(
      'comparePngs produces diff overlay and ScreenshotStore manages lifecycle',
      () async {
        final tempDir = await Directory.systemTemp.createTemp('trackup_vis_');
        addTearDown(() async {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        });

        final basePng = await _makeSolidPng(
          width: 100,
          height: 100,
          color: const Color(0xFFFFFFFF),
        );
        final changedPng = await _makeSolidPng(
          width: 100,
          height: 100,
          color: const Color(0xFFFFFFFF),
          accentBlock: const Rect.fromLTWH(0, 0, 50, 50), // 25% area
          accentColor: const Color(0xFF000000),
        );

        final identical = await ScreenshotDiffService.comparePngs(
          basePng,
          basePng,
          targetWidth: 50,
        );
        expect(identical.diffPercent, 0.0);
        expect(identical.diffPngBytes, isNotEmpty);

        final diff = await ScreenshotDiffService.comparePngs(
          basePng,
          changedPng,
          targetWidth: 50,
        );
        expect(diff.diffPercent, greaterThan(20.0));
        expect(diff.diffPercent, lessThan(30.0));
        expect(diff.diffPngBytes, isNotEmpty);

        final store = ScreenshotStore(
          documentsDirectoryProvider: () async => tempDir,
        );
        final latestPath = await store.saveInitialBaseline(7, basePng);
        expect(await File(latestPath).exists(), isTrue);
        expect(await File(await store.originalPath(7)).exists(), isTrue);

        await store.recordComparison(
          7,
          latestBytes: changedPng,
          diffBytes: diff.diffPngBytes,
          exceededThreshold: true,
        );
        expect(await File(await store.originalPath(7)).exists(), isTrue);
        expect(
          await File(await store.originalPath(7)).readAsBytes(),
          equals(basePng),
        );
        expect(await File(await store.previousPath(7)).exists(), isTrue);
        expect(await File(await store.diffPath(7)).exists(), isTrue);

        await store.acceptLatestAsBaseline(7);
        expect(await File(await store.originalPath(7)).exists(), isTrue);
        expect(
          await File(await store.originalPath(7)).readAsBytes(),
          equals(basePng),
        );
        expect(await File(await store.diffPath(7)).exists(), isFalse);
        expect(await File(await store.previousPath(7)).exists(), isFalse);

        // Legacy migration: when only baseline.png and latest.png exist
        // (no original.png), recordComparison preserves baseline.png as original.png.
        final legacyDir = await store.directoryForProduct(8);
        await legacyDir.create(recursive: true);
        await File(await store.baselinePath(8)).writeAsBytes(basePng);
        await File(await store.latestPath(8)).writeAsBytes(basePng);

        await store.recordComparison(
          8,
          latestBytes: changedPng,
          diffBytes: diff.diffPngBytes,
          exceededThreshold: true,
        );
        expect(
          await File(await store.originalPath(8)).readAsBytes(),
          equals(basePng),
        );
        expect(
          await File(await store.latestPath(8)).readAsBytes(),
          equals(changedPng),
        );
        expect(
          await File(await store.baselinePath(8)).readAsBytes(),
          equals(changedPng),
        );

        await store.deleteForProduct(7);
        expect(await (await store.directoryForProduct(7)).exists(), isFalse);
      },
    );
  });

  group('Drift v3 visual & high-priority persistence', () {
    test(
      'stores visual fields and high-priority alarm state cleanly',
      () async {
        final db = AppDatabase(NativeDatabase.memory());
        addTearDown(db.close);

        final id = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Concert Tickets Page',
            url: 'https://example.com/tickets',
            currentPrice: 0.0,
            createdAt: 1000,
          ),
        );
        final initial = await db.getProductById(id);
        expect(initial!.trackingMode, TrackingMode.price.dbValue);
        expect(initial.visualDiffThreshold, 5);
        expect(initial.isHighPriority, isFalse);

        await db.recordVisualCheckResult(
          productId: id,
          diffPercent: 14.5,
          checkedAt: 2000,
        );
        await db.setProductHighPriority(id, true);

        final updated = await db.getProductById(id);
        expect(updated!.lastVisualDiffPercent, closeTo(14.5, 0.001));
        expect(updated.isHighPriority, isTrue);
      },
    );
  });

  group('NotificationChannels constants', () {
    test('registers dedicated alarm and visual change channels', () {
      expect(NotificationChannels.highPriorityAlarm, 'high_priority_alarm_v1');
      expect(NotificationChannels.visualChanges, 'visual_changes_v1');
    });
  });

  group('UI integration for Visual Tracking & Alarms', () {
    testWidgets(
      'PermissionsScreen displays Alarms & Reminders card on Android',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWith((ref) {
                ref.onDispose(db.close);
                return db;
              }),
            ],
            child: TranslationProvider(
              child: MaterialApp(
                theme: TrackUpTheme.build(
                  brightness: Brightness.light,
                  accentKey: 'red',
                ),
                home: const PermissionsScreen(),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Alarms & Reminders'), findsOneWidget);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
      },
    );

    testWidgets(
      'HomeScreen shows Visual diff status and Alarm badge instead of \$0.00',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());

        await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Ticket Drop Banner',
            url: 'https://tickets.example.com/drop',
            currentPrice: 0.0,
            currency: const Value('%'),
            trackingMode: Value(TrackingMode.screenshot.dbValue),
            visualDiffThreshold: const Value(5),
            lastVisualDiffPercent: const Value(14.2),
            isHighPriority: const Value(true),
            createdAt: 1000,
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
            child: TranslationProvider(
              child: MaterialApp(
                theme: TrackUpTheme.build(
                  brightness: Brightness.light,
                  accentKey: 'red',
                ),
                home: const HomeScreen(),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Ticket Drop Banner'), findsOneWidget);
        expect(find.text('Changed · 14.2%'), findsOneWidget);
        expect(find.text('Visual'), findsOneWidget);
        expect(find.byIcon(Icons.alarm_on_rounded), findsOneWidget);
        expect(find.text('Alarm'), findsNothing);
        expect(find.text('\$0.00'), findsNothing);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
      },
    );

    testWidgets(
      'ProductDetailsScreen shows Visual Diff tabs without alarm toggle or recapture button',
      (tester) async {
        final db = AppDatabase(NativeDatabase.memory());

        final id = await db.insertProduct(
          ProductsCompanion.insert(
            name: 'Visa Appointment Slot',
            url: 'https://portal.example.com/slots',
            currentPrice: 0.0,
            currency: const Value('%'),
            trackingMode: Value(TrackingMode.screenshot.dbValue),
            visualDiffThreshold: const Value(5),
            lastVisualDiffPercent: const Value(12.4),
            isHighPriority: const Value(true),
            createdAt: 1000,
          ),
        );
        await db.insertWatchLog(
          WatchLogEntriesCompanion.insert(
            productId: id,
            timestamp: 2000,
            trigger: 'background_sweep',
            status: WatchLogStatus.visualChanged,
            deltaPercent: const Value(12.4),
            fetchMethod: const Value(FetchMethod.webviewScreenshot),
            message: const Value('Visual change: 12.4% (threshold 5%)'),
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
            child: TranslationProvider(
              child: MaterialApp(
                theme: TrackUpTheme.build(
                  brightness: Brightness.light,
                  accentKey: 'red',
                ),
                home: ProductDetailsScreen(productId: id),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('High-Priority Alarm'), findsNothing);
        expect(find.text('Visual'), findsOneWidget);
        expect(find.text('12.4%'), findsOneWidget);
        expect(find.text('Visual Diff'), findsOneWidget);
        expect(find.text('Visual Comparison'), findsOneWidget);
        expect(find.text('Original'), findsOneWidget);
        expect(find.text('Latest'), findsOneWidget);
        expect(find.text('Before'), findsOneWidget);
        expect(find.text('Diff'), findsOneWidget);
        expect(find.text('Re-capture'), findsNothing);

        await tester.tap(find.text('Watch Log'));
        await tester.pumpAndSettle();
        expect(find.text('Visual change detected'), findsOneWidget);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(Duration.zero);
      },
    );
  });
}
