import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trackup/app/theme/trackup_theme.dart';
import 'package:trackup/app/theme/trackup_typography.dart';
import 'package:trackup/data/preferences/background_status_store.dart';
import 'package:trackup/features/onboarding/onboarding_screen.dart';
import 'package:trackup/features/settings/settings_screen.dart';
import 'package:trackup/i18n/strings.g.dart';
import 'package:trackup/i18n/supported_languages.dart';

void main() {
  setUpAll(() {
    TrackUpTypography.useGoogleFonts = false;
  });

  setUp(() async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    await LocaleSettings.setLocale(AppLocale.en);
  });

  tearDown(() async {
    await LocaleSettings.setLocale(AppLocale.en);
  });

  group('SupportedLanguages & BackgroundStatusStore', () {
    test('contains 36 major languages strictly sorted alphabetically', () {
      expect(SupportedLanguages.all.length, 36);
      final names = SupportedLanguages.all.map((l) => l.englishName).toList();
      final sorted = [...names]..sort((a, b) => a.compareTo(b));
      expect(names, sorted);

      final arabic = SupportedLanguages.byCode('ar');
      expect(arabic.locale, AppLocale.ar);
      expect(arabic.regionHint, contains('UAE'));

      final filipino = SupportedLanguages.byCode('fil');
      expect(filipino.locale, AppLocale.fil);
      expect(filipino.regionHint, 'Philippines');

      for (final lang in SupportedLanguages.all) {
        expect(
          GlobalMaterialLocalizations.delegate.isSupported(
            lang.locale.flutterLocale,
          ),
          isTrue,
          reason:
              'Material localization must support ${lang.englishName} (${lang.code})',
        );
      }

      expect(SupportedLanguages.byCode('unknown').locale, AppLocale.en);
    });

    test('persists and restores language preference', () async {
      final store = BackgroundStatusStore();
      expect(await store.getAppLanguage(), 'en');

      await store.setAppLanguage('ar');
      expect(await store.getAppLanguage(), 'ar');
    });

    test('LocaleSettings translates Arabic and newly added locales', () {
      LocaleSettings.setLocaleSync(AppLocale.ar);
      expect(LocaleSettings.currentLocale, AppLocale.ar);
      expect(LocaleSettings.currentLocale.flutterLocale.languageCode, 'ar');
      expect(t.onboarding.languageTitle, 'اختر لغتك');
      expect(t.settings.title, 'الإعدادات');

      const newlyAddedCodes = [
        'fil',
        'bn',
        'gu',
        'kn',
        'ml',
        'mr',
        'pa',
        'ta',
        'te',
        'ur',
        'cs',
        'el',
        'fa',
        'ms',
        'ro',
        'sv',
        'sw',
        'th',
        'uk',
        'vi',
      ];
      for (final code in newlyAddedCodes) {
        final lang = SupportedLanguages.byCode(code);
        LocaleSettings.setLocaleSync(lang.locale);
        expect(LocaleSettings.currentLocale, lang.locale);
        expect(t.onboarding.languageTitle.trim(), isNotEmpty);
        expect(t.settings.title.trim(), isNotEmpty);
        expect(
          t.onboarding.languageTitle,
          isNot(equals('Choose your language')),
          reason: '${lang.englishName} ($code) should localize languageTitle',
        );
      }
    });
  });

  group('OnboardingScreen & SettingsScreen language switching', () {
    testWidgets(
      'OnboardingScreen shows English by default and switches live to Arabic',
      (tester) async {
        await tester.pumpWidget(
          ProviderScope(
            child: TranslationProvider(
              child: Builder(
                builder: (context) => MaterialApp(
                  locale: TranslationProvider.of(context).flutterLocale,
                  supportedLocales: AppLocaleUtils.supportedLocales,
                  localizationsDelegates: GlobalMaterialLocalizations.delegates,
                  theme: TrackUpTheme.build(
                    brightness: Brightness.light,
                    accentKey: 'red',
                  ),
                  home: const OnboardingScreen(),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Choose Your Language'), findsOneWidget);
        expect(find.text('English'), findsOneWidget);

        await tester.tap(find.text('English'));
        await tester.pumpAndSettle();

        expect(find.text('Select Language'), findsOneWidget);
        expect(find.text('Arabic'), findsOneWidget);

        await tester.tap(find.text('Arabic'));
        await tester.pumpAndSettle();

        expect(find.text('اختر لغتك'), findsOneWidget);
        expect(find.text('تخطي'), findsOneWidget);
        expect(await BackgroundStatusStore().getAppLanguage(), 'ar');
      },
    );

    testWidgets(
      'SettingsScreen displays Language row and updates locale to Spanish',
      (tester) async {
        await tester.pumpWidget(
          ProviderScope(
            child: TranslationProvider(
              child: Builder(
                builder: (context) => MaterialApp(
                  locale: TranslationProvider.of(context).flutterLocale,
                  supportedLocales: AppLocaleUtils.supportedLocales,
                  localizationsDelegates: GlobalMaterialLocalizations.delegates,
                  theme: TrackUpTheme.build(
                    brightness: Brightness.light,
                    accentKey: 'red',
                  ),
                  home: const SettingsScreen(),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Language'), findsOneWidget);
        await tester.tap(find.text('Language'));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField).last, 'Spanish');
        await tester.pumpAndSettle();

        await tester.tap(find.widgetWithText(ListTile, 'Spanish'));
        await tester.pumpAndSettle();

        expect(find.text('Select Language'), findsNothing);
        expect(await BackgroundStatusStore().getAppLanguage(), 'es');
        expect(find.text('Ajustes'), findsOneWidget);
        expect(find.text('Idioma'), findsOneWidget);
      },
    );
  });
}
