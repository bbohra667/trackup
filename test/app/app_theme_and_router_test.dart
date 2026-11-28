import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/app.dart';
import 'package:trackup/app/providers.dart';
import 'package:trackup/app/theme/trackup_colors.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/data/database/app_database.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  group('TrackUpTheme', () {
    test('builds light and dark M3 Expressive themes for all 10 accents', () {
      expect(AccentToneRegistry.presets.length, 10);

      for (final preset in AccentToneRegistry.presets) {
        final light = TrackUpTheme.build(
          brightness: Brightness.light,
          accentKey: preset.key,
        );
        final dark = TrackUpTheme.build(
          brightness: Brightness.dark,
          accentKey: preset.key,
        );

        expect(
          light.scaffoldBackgroundColor,
          TrackUpSurfacePalette.lightBackground,
        );
        expect(
          dark.scaffoldBackgroundColor,
          TrackUpSurfacePalette.darkBackground,
        );
        expect(light.extension<TrackUpAccentTones>()?.key, preset.key);
        expect(dark.extension<ExpressiveTextTheme>(), isNotNull);
      }
    });
  });

  group('TrackUpApp routing & UI', () {
    testWidgets('navigates onboarding -> home -> settings and updates theme', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWith((ref) {
              final db = AppDatabase(NativeDatabase.memory());
              ref.onDispose(db.close);
              return db;
            }),
          ],
          child: const TrackUpApp(),
        ),
      );

      await tester.pumpAndSettle();

      // Starts in OnboardingShellScreen when hasCompletedOnboarding is false.
      expect(find.text('Get Started'), findsOneWidget);

      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      // Lands on HomeScreen with empty watchlist card.
      expect(find.text('TrackUp'), findsAtLeastNWidgets(1));
      expect(find.text('Your watchlist is ready'), findsOneWidget);

      // Navigates to SettingsScreen and switches to Dark theme.
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();

      expect(find.text('Accent Tone'), findsOneWidget);
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold).first);
      expect(
        Theme.of(tester.element(find.byWidget(scaffold))).brightness,
        Brightness.dark,
      );

      // Drain Drift's zero-duration StreamQueryStore cleanup timer before
      // FakeAsync checks invariants.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    });
  });
}
