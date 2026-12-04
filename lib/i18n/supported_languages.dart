import 'package:flutter/widgets.dart';

import 'strings.g.dart';

/// Metadata for a user-selectable TrackUp UI language.
@immutable
class SupportedLanguage {
  const SupportedLanguage({
    required this.code,
    required this.locale,
    required this.englishName,
    required this.nativeName,
    required this.regionHint,
  });

  final String code;
  final AppLocale locale;
  final String englishName;
  final String nativeName;
  final String regionHint;
}

/// Registry of all 36 supported UI languages, sorted strictly alphabetically
/// by [SupportedLanguage.englishName], with English as default.
abstract final class SupportedLanguages {
  static const String defaultCode = 'en';

  static const List<SupportedLanguage> all = [
    SupportedLanguage(
      code: 'ar',
      locale: AppLocale.ar,
      englishName: 'Arabic',
      nativeName: 'العربية',
      regionHint: 'UAE · Saudi Arabia · MENA',
    ),
    SupportedLanguage(
      code: 'bn',
      locale: AppLocale.bn,
      englishName: 'Bengali',
      nativeName: 'বাংলা',
      regionHint: 'India · Bangladesh',
    ),
    SupportedLanguage(
      code: 'zh',
      locale: AppLocale.zh,
      englishName: 'Chinese (Simplified)',
      nativeName: '简体中文',
      regionHint: 'China · Singapore · Global',
    ),
    SupportedLanguage(
      code: 'cs',
      locale: AppLocale.cs,
      englishName: 'Czech',
      nativeName: 'Čeština',
      regionHint: 'Czechia',
    ),
    SupportedLanguage(
      code: 'nl',
      locale: AppLocale.nl,
      englishName: 'Dutch',
      nativeName: 'Nederlands',
      regionHint: 'Netherlands · Belgium',
    ),
    SupportedLanguage(
      code: 'en',
      locale: AppLocale.en,
      englishName: 'English',
      nativeName: 'English',
      regionHint: 'US · UK · India · Global',
    ),
    SupportedLanguage(
      code: 'fil',
      locale: AppLocale.fil,
      englishName: 'Filipino',
      nativeName: 'Filipino',
      regionHint: 'Philippines',
    ),
    SupportedLanguage(
      code: 'fr',
      locale: AppLocale.fr,
      englishName: 'French',
      nativeName: 'Français',
      regionHint: 'France · Canada · Global',
    ),
    SupportedLanguage(
      code: 'de',
      locale: AppLocale.de,
      englishName: 'German',
      nativeName: 'Deutsch',
      regionHint: 'Germany · Austria · Switzerland',
    ),
    SupportedLanguage(
      code: 'el',
      locale: AppLocale.el,
      englishName: 'Greek',
      nativeName: 'Ελληνικά',
      regionHint: 'Greece · Cyprus',
    ),
    SupportedLanguage(
      code: 'gu',
      locale: AppLocale.gu,
      englishName: 'Gujarati',
      nativeName: 'ગુજરાતી',
      regionHint: 'India',
    ),
    SupportedLanguage(
      code: 'hi',
      locale: AppLocale.hi,
      englishName: 'Hindi',
      nativeName: 'हिन्दी',
      regionHint: 'India',
    ),
    SupportedLanguage(
      code: 'id',
      locale: AppLocale.id,
      englishName: 'Indonesian',
      nativeName: 'Bahasa Indonesia',
      regionHint: 'Indonesia',
    ),
    SupportedLanguage(
      code: 'it',
      locale: AppLocale.it,
      englishName: 'Italian',
      nativeName: 'Italiano',
      regionHint: 'Italy · Switzerland',
    ),
    SupportedLanguage(
      code: 'ja',
      locale: AppLocale.ja,
      englishName: 'Japanese',
      nativeName: '日本語',
      regionHint: 'Japan',
    ),
    SupportedLanguage(
      code: 'kn',
      locale: AppLocale.kn,
      englishName: 'Kannada',
      nativeName: 'ಕನ್ನಡ',
      regionHint: 'India',
    ),
    SupportedLanguage(
      code: 'ko',
      locale: AppLocale.ko,
      englishName: 'Korean',
      nativeName: '한국어',
      regionHint: 'South Korea',
    ),
    SupportedLanguage(
      code: 'ms',
      locale: AppLocale.ms,
      englishName: 'Malay',
      nativeName: 'Bahasa Melayu',
      regionHint: 'Malaysia · Singapore · Brunei',
    ),
    SupportedLanguage(
      code: 'ml',
      locale: AppLocale.ml,
      englishName: 'Malayalam',
      nativeName: 'മലയാളം',
      regionHint: 'India',
    ),
    SupportedLanguage(
      code: 'mr',
      locale: AppLocale.mr,
      englishName: 'Marathi',
      nativeName: 'मराठी',
      regionHint: 'India',
    ),
    SupportedLanguage(
      code: 'fa',
      locale: AppLocale.fa,
      englishName: 'Persian',
      nativeName: 'فارسی',
      regionHint: 'Iran · Afghanistan',
    ),
    SupportedLanguage(
      code: 'pl',
      locale: AppLocale.pl,
      englishName: 'Polish',
      nativeName: 'Polski',
      regionHint: 'Poland',
    ),
    SupportedLanguage(
      code: 'pt',
      locale: AppLocale.pt,
      englishName: 'Portuguese',
      nativeName: 'Português',
      regionHint: 'Brazil · Portugal',
    ),
    SupportedLanguage(
      code: 'pa',
      locale: AppLocale.pa,
      englishName: 'Punjabi',
      nativeName: 'ਪੰਜਾਬੀ',
      regionHint: 'India · Pakistan',
    ),
    SupportedLanguage(
      code: 'ro',
      locale: AppLocale.ro,
      englishName: 'Romanian',
      nativeName: 'Română',
      regionHint: 'Romania · Moldova',
    ),
    SupportedLanguage(
      code: 'ru',
      locale: AppLocale.ru,
      englishName: 'Russian',
      nativeName: 'Русский',
      regionHint: 'Russia · CIS',
    ),
    SupportedLanguage(
      code: 'es',
      locale: AppLocale.es,
      englishName: 'Spanish',
      nativeName: 'Español',
      regionHint: 'Spain · Latin America',
    ),
    SupportedLanguage(
      code: 'sw',
      locale: AppLocale.sw,
      englishName: 'Swahili',
      nativeName: 'Kiswahili',
      regionHint: 'Kenya · Tanzania · East Africa',
    ),
    SupportedLanguage(
      code: 'sv',
      locale: AppLocale.sv,
      englishName: 'Swedish',
      nativeName: 'Svenska',
      regionHint: 'Sweden · Finland',
    ),
    SupportedLanguage(
      code: 'ta',
      locale: AppLocale.ta,
      englishName: 'Tamil',
      nativeName: 'தமிழ்',
      regionHint: 'India · Sri Lanka · Singapore',
    ),
    SupportedLanguage(
      code: 'te',
      locale: AppLocale.te,
      englishName: 'Telugu',
      nativeName: 'తెలుగు',
      regionHint: 'India',
    ),
    SupportedLanguage(
      code: 'th',
      locale: AppLocale.th,
      englishName: 'Thai',
      nativeName: 'ไทย',
      regionHint: 'Thailand',
    ),
    SupportedLanguage(
      code: 'tr',
      locale: AppLocale.tr,
      englishName: 'Turkish',
      nativeName: 'Türkçe',
      regionHint: 'Turkey',
    ),
    SupportedLanguage(
      code: 'uk',
      locale: AppLocale.uk,
      englishName: 'Ukrainian',
      nativeName: 'Українська',
      regionHint: 'Ukraine',
    ),
    SupportedLanguage(
      code: 'ur',
      locale: AppLocale.ur,
      englishName: 'Urdu',
      nativeName: 'اردو',
      regionHint: 'India · Pakistan',
    ),
    SupportedLanguage(
      code: 'vi',
      locale: AppLocale.vi,
      englishName: 'Vietnamese',
      nativeName: 'Tiếng Việt',
      regionHint: 'Vietnam',
    ),
  ];

  static final Map<String, SupportedLanguage> _byCode = {
    for (final lang in all) lang.code: lang,
  };

  static final Map<AppLocale, SupportedLanguage> _byLocale = {
    for (final lang in all) lang.locale: lang,
  };

  /// Finds language metadata by persisted code, defaulting to English.
  static SupportedLanguage byCode(String? code) {
    final normalized = (code ?? '').trim().toLowerCase();
    return _byCode[normalized] ?? _byCode[defaultCode]!;
  }

  /// Finds language metadata by [AppLocale], defaulting to English.
  static SupportedLanguage byLocale(AppLocale locale) =>
      _byLocale[locale] ?? _byCode[defaultCode]!;
}

/// Resolves active [Translations] reactively via [TranslationProvider] when
/// present, falling back safely to the active global [t] inside isolated tests.
Translations tr(BuildContext context) =>
    context
        .dependOnInheritedWidgetOfExactType<
          InheritedLocaleData<AppLocale, Translations>
        >()
        ?.translations ??
    t;
