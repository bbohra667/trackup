import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/app.dart';
import 'package:trackup/app/providers.dart';
import 'package:trackup/app/router.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/data/database/app_database.dart';
import 'package:trackup/features/about/about_screen.dart';
import 'package:trackup/features/onboarding/onboarding_screen.dart';
import 'package:trackup/features/permissions/permissions_screen.dart';
import 'package:trackup/features/settings/settings_screen.dart';
import 'package:trackup/i18n/strings.g.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  testWidgets(
    'OnboardingScreen advances through all 8 slides including language and permission prompts to Get Started',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: TrackUpTheme.build(
              brightness: Brightness.light,
              accentKey: 'red',
            ),
            home: const OnboardingScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Choose Your Language'), findsOneWidget);
      expect(find.text('English'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Private by Design'), findsOneWidget);

      for (var i = 0; i < 4; i++) {
        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
      }

      expect(find.text('100% Open Source & Unlimited'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Allow Price Drop Alerts'), findsOneWidget);
      expect(find.text('Allow Notifications'), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Unrestricted Background Checks'), findsOneWidget);
      expect(find.text('Open Battery Settings'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
    },
  );

  testWidgets(
    'AboutScreen 5-tap version gesture opens DebugScreen and logs test alert',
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
          child: const TrackUpApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Complete onboarding -> navigate Settings -> About -> 5 taps -> Debug.
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      // Confirm no PRO paywall chip is rendered in open-source build.
      expect(find.text('PRO'), findsNothing);

      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();

      await tester.drag(find.byType(ListView), const Offset(0, -700));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('About TrackUp'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('About TrackUp'));
      await tester.pumpAndSettle();

      expect(find.byType(AboutScreen), findsOneWidget);
      // Diagnostics & Debug Tools stays hidden until Version is tapped 5 times.
      expect(find.text('Diagnostics & Debug Tools'), findsNothing);

      for (var i = 0; i < 5; i++) {
        await tester.tap(find.text('Version'));
        await tester.pumpAndSettle();
      }

      expect(find.text('Debug Tools'), findsOneWidget);
      expect(find.text('Developer Options'), findsOneWidget);
      await tester.drag(find.byType(ListView), const Offset(0, -350));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Send Test Alert'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send Test Alert'));
      await tester.pumpAndSettle();

      final alerts = await db.select(db.notificationHistoryEntries).get();
      expect(alerts.length, 1);

      // Toggling Developer Options off returns to AboutScreen and hides it again.
      await tester.drag(find.byType(ListView), const Offset(0, 350));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Developer Options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Developer Options'));
      await tester.pumpAndSettle();
      expect(find.byType(AboutScreen), findsOneWidget);
      expect(find.text('Diagnostics & Debug Tools'), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(Duration.zero);
    },
  );

  testWidgets(
    'PermissionsScreen and open-source 15m interval settings render',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: TrackUpTheme.build(
              brightness: Brightness.light,
              accentKey: 'teal',
            ),
            home: const PermissionsScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Price Drop Notifications'), findsOneWidget);
      expect(find.text('Unrestricted Background Checks'), findsOneWidget);
      expect(find.text('Test Heads-Up Alert'), findsNothing);

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: TrackUpTheme.build(
              brightness: Brightness.light,
              accentKey: 'teal',
            ),
            home: const SettingsScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Last Background Sweep'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      expect(find.text('Check Interval'), findsOneWidget);
      expect(find.text('15m'), findsOneWidget);
      expect(find.text('24h'), findsOneWidget);
      expect(find.text('Heads-Up for Price Rises'), findsOneWidget);
      expect(find.text('Last Background Sweep'), findsOneWidget);
      expect(AppRoutes.home, '/home');
    },
  );

  testWidgets('AboutScreen displays GitHub links and Apache-2.0 license', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: TrackUpTheme.build(
            brightness: Brightness.light,
            accentKey: 'red',
          ),
          home: const AboutScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Open Source · Local First · Apache-2.0'), findsNothing);
    expect(find.text('Built by Burhanuddin Bohra'), findsOneWidget);
    expect(find.text('v1.0.0'), findsOneWidget);
    expect(find.text('Source Code'), findsOneWidget);
    expect(find.text('github.com/bbohra667/trackup'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();

    expect(find.text('Releases & Updates'), findsOneWidget);
    expect(find.text('Report a Bug or Request Feature'), findsOneWidget);
    expect(find.text('License'), findsOneWidget);
    expect(find.text('Apache License 2.0'), findsOneWidget);
    expect(find.text('Open-Source Licenses'), findsOneWidget);
  });
}
