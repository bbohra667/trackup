import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trackup/app/theme/trackup_colors.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/data/preferences/product_image_cache.dart';

class _MockBytesAdapter implements HttpClientAdapter {
  _MockBytesAdapter(this.handler);

  final Future<ResponseBody> Function(RequestOptions options) handler;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => handler(options);
}

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
  });

  group('ProductImageCache', () {
    test(
      'caches remote image bytes to disk and serves offline across instances',
      () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'trackup_img_cache_test_',
        );
        addTearDown(() async {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        });

        var fetchCount = 0;
        final onlineDio = Dio()
          ..httpClientAdapter = _MockBytesAdapter((options) async {
            fetchCount++;
            return ResponseBody.fromBytes(
              <int>[0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A],
              200,
              headers: {
                Headers.contentTypeHeader: ['image/png'],
              },
            );
          });

        final onlineCache = ProductImageCache(
          dio: onlineDio,
          cacheDirProvider: () async => tempDir,
        );

        const url = 'https://cdn.example.com/product/laptop.png';
        final file = await onlineCache.resolveOrFetch(url);
        expect(file, isNotNull);
        expect(await file!.exists(), isTrue);
        expect(fetchCount, 1);

        // Fresh instance with offline Dio must still resolve from disk.
        final offlineDio = Dio()
          ..httpClientAdapter = _MockBytesAdapter((options) async {
            throw DioException(
              requestOptions: options,
              type: DioExceptionType.connectionError,
              message: 'Offline',
            );
          });

        final offlineCache = ProductImageCache(
          dio: offlineDio,
          cacheDirProvider: () async => tempDir,
        );

        final offlineFile = await offlineCache.resolveOrFetch(url);
        expect(offlineFile, isNotNull);
        expect(offlineFile!.path, file.path);
        expect(offlineCache.getCachedFileSync(url), isNotNull);

        // Never-cached URL offline returns null gracefully.
        final missingFile = await offlineCache.resolveOrFetch(
          'https://cdn.example.com/product/uncached.png',
        );
        expect(missingFile, isNull);
      },
    );

    test('prunes oldest cached images beyond maxCachedFiles', () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'trackup_img_prune_test_',
      );
      addTearDown(() async {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final dio = Dio()
        ..httpClientAdapter = _MockBytesAdapter((options) async {
          return ResponseBody.fromBytes(<int>[1, 2, 3, 4], 200);
        });

      final cache = ProductImageCache(
        dio: dio,
        cacheDirProvider: () async => tempDir,
        maxCachedFiles: 2,
      );

      await cache.resolveOrFetch('https://cdn.example.com/1.png');
      await Future<void>.delayed(const Duration(milliseconds: 20));
      await cache.resolveOrFetch('https://cdn.example.com/2.png');
      await Future<void>.delayed(const Duration(milliseconds: 20));
      await cache.resolveOrFetch('https://cdn.example.com/3.png');

      // Allow best-effort async prune to complete.
      await Future<void>.delayed(const Duration(milliseconds: 80));

      final subDir = Directory('${tempDir.path}/product_image_cache');
      final remaining = subDir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.img'))
          .toList();
      expect(remaining.length, lessThanOrEqualTo(2));
    });
  });

  group('AccentToneRegistry custom color support', () {
    test('round-trips custom hex keys and builds light/dark themes', () {
      const darkBlue = Color(0xFF1A73E8);
      final encoded = AccentToneRegistry.customKeyForColor(darkBlue);
      expect(encoded, 'custom:#1A73E8');

      final parsed = AccentToneRegistry.tryParseCustomColor(encoded);
      expect(parsed?.toARGB32(), darkBlue.toARGB32());
      expect(
        AccentToneRegistry.tryParseCustomColor('#1a73e8')?.toARGB32(),
        darkBlue.toARGB32(),
      );
      expect(AccentToneRegistry.tryParseCustomColor('not-a-color'), isNull);

      final darkTone = AccentToneRegistry.byKey('custom:#1A73E8');
      expect(darkTone.label, 'Custom');
      expect(darkTone.fill.toARGB32(), darkBlue.toARGB32());
      expect(darkTone.onFill, Colors.white);

      final brightLime = AccentToneRegistry.byKey('custom:#C6FF00');
      expect(brightLime.onFill, AccentToneRegistry.sharedOnFill);

      final lightTheme = TrackUpTheme.build(
        brightness: Brightness.light,
        accentKey: encoded,
      );
      final darkTheme = TrackUpTheme.build(
        brightness: Brightness.dark,
        accentKey: encoded,
      );
      expect(lightTheme.colorScheme.primary.toARGB32(), darkBlue.toARGB32());
      expect(darkTheme.extension<TrackUpAccentTones>()?.key, 'custom:#1A73E8');
    });
  });
}
