///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsKn extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsKn({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.kn,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <kn>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsKn _root = this; // ignore: unused_field

	@override 
	TranslationsKn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsKn(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$kn common = _Translations$common$kn._(_root);
	@override late final _Translations$languagePicker$kn languagePicker = _Translations$languagePicker$kn._(_root);
	@override late final _Translations$onboarding$kn onboarding = _Translations$onboarding$kn._(_root);
	@override late final _Translations$home$kn home = _Translations$home$kn._(_root);
	@override late final _Translations$trackSheet$kn trackSheet = _Translations$trackSheet$kn._(_root);
	@override late final _Translations$settings$kn settings = _Translations$settings$kn._(_root);
	@override late final _Translations$permissions$kn permissions = _Translations$permissions$kn._(_root);
	@override late final _Translations$about$kn about = _Translations$about$kn._(_root);
	@override late final _Translations$productDetails$kn productDetails = _Translations$productDetails$kn._(_root);
	@override late final _Translations$update$kn update = _Translations$update$kn._(_root);
	@override late final _Translations$alarm$kn alarm = _Translations$alarm$kn._(_root);
	@override late final _Translations$visual$kn visual = _Translations$visual$kn._(_root);
}

// Path: common
class _Translations$common$kn extends Translations$common$en {
	_Translations$common$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'ರದ್ದುಮಾಡಿ';
	@override String get save => 'ಉಳಿಸಿ';
	@override String get continueLabel => 'ಮುಂದುವರಿಸಿ';
	@override String get close => 'ಮುಚ್ಚಿ';
	@override String get search => 'ಹುಡುಕಿ';
	@override String get clear => 'ತೆರವುಗೊಳಿಸಿ';
	@override String get done => 'ಮುಗಿದಿದೆ';
	@override String get reset => 'ಮರುಹೊಂದಿಸಿ';
	@override String get paste => 'ಅಂಟಿಸಿ';
}

// Path: languagePicker
class _Translations$languagePicker$kn extends Translations$languagePicker$en {
	_Translations$languagePicker$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get title => 'ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ';
	@override String get searchHint => 'ಭಾಷೆ ಅಥವಾ ಪ್ರದೇಶವನ್ನು ಹುಡುಕಿ...';
	@override String get defaultBadge => 'ಡೀಫಾಲ್ಟ್';
}

// Path: onboarding
class _Translations$onboarding$kn extends Translations$onboarding$en {
	_Translations$onboarding$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get skip => 'ಬಿಟ್ಟುಬಿಡಿ';
	@override String get next => 'ಮುಂದೆ';
	@override String get getStarted => 'ಪ್ರಾರಂಭಿಸಿ';
	@override String get languageTitle => 'ನಿಮ್ಮ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ';
	@override String get languageBody => 'TrackUp ಗಾಗಿ ನಿಮ್ಮ ಆದ್ಯತೆಯ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ. ಇಂಗ್ಲಿಷ್ ಡೀಫಾಲ್ಟ್ ಆಗಿದ್ದು, ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಬದಲಾಯಿಸಬಹುದು.';
	@override String get chooseLanguage => 'ಭಾಷೆ ಬದಲಾಯಿಸಿ';
	@override String get privateTitle => 'ವಿನ್ಯಾಸದಿಂದಲೇ ಗೌಪ್ಯತೆ';
	@override String get privateBody => 'ಎಲ್ಲಾ ಬೆಲೆ ಸಂಗ್ರಹಣೆ, ಅಸಹಜ ಬದಲಾವಣೆ ಪತ್ತೆ ಮತ್ತು ಬೆಲೆ ಇತಿಹಾಸ ನಿಮ್ಮ ಸಾಧನದಲ್ಲೇ ಉಳಿಯುತ್ತದೆ — ಯಾವುದೇ ಖಾತೆ ಅಥವಾ ಸರ್ವರ್ ಇಲ್ಲ.';
	@override String get pickerTitle => 'ಯಾವುದೇ ಅಂಗಡಿಯಲ್ಲಿ ಬೆಲೆಯನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ';
	@override String get pickerBody => 'ನೇರವಾಗಿ TrackUp ನಲ್ಲಿ ಬ್ರೌಸ್ ಮಾಡಿ, ಕುಕೀ ಪಾಪ್‌ಅಪ್‌ಗಳನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಮುಚ್ಚಿ ಮತ್ತು ಟ್ರ್ಯಾಕ್ ಮಾಡಲು ಬೆಲೆಯನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ.';
	@override String get chartsTitle => 'ಸ್ಮಾರ್ಟ್ ಚಾರ್ಟ್‌ಗಳು ಮತ್ತು ರಕ್ಷಣೆ';
	@override String get chartsBody => '365 ದಿನಗಳ ಬೆಲೆ ಪ್ರವೃತ್ತಿಗಳು ಮತ್ತು ಗುರಿ ಬೆಲೆಗಳನ್ನು ವೀಕ್ಷಿಸಿ; ಅನುಮಾನಾಸ್ಪದ ಇಳಿಕೆಗಳನ್ನು ಎಚ್ಚರಿಸುವ ಮೊದಲು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಪರಿಶೀಲಿಸಲಾಗುತ್ತದೆ.';
	@override String get alertsTitle => 'ತಕ್ಷಣದ ಎಚ್ಚರಿಕೆಗಳು ಮತ್ತು ಶಾಂತ ಸಮಯ';
	@override String get alertsBody => 'ಬೆಲೆ ಇಳಿದಾಗ, ಗುರಿ ತಲುಪಿದಾಗ ಅಥವಾ ಸ್ಟಾಕ್‌ಗೆ ಮರಳಿದಾಗ ತಕ್ಷಣ ಸೂಚನೆ ಪಡೆಯಿರಿ — ಶಾಂತ ಸಮಯದೊಂದಿಗೆ.';
	@override String get openSourceTitle => '100% ಓಪನ್ ಸೋರ್ಸ್ ಮತ್ತು ಅಪರಿಮಿತ';
	@override String get openSourceBody => 'ಚಂದಾದಾರಿಕೆ ಇಲ್ಲ, ಪೇವಾಲ್ ಇಲ್ಲ, ಜಾಹೀರಾತುಗಳಿಲ್ಲ ಮತ್ತು ಐಟಂ ಮಿತಿಯಿಲ್ಲ. TrackUp ನ ಪ್ರತಿಯೊಂದು ವೈಶಿಷ್ಟ್ಯವೂ ಉಚಿತವಾಗಿದೆ.';
	@override String get notificationsTitle => 'ಬೆಲೆ ಇಳಿಕೆ ಎಚ್ಚರಿಕೆಗಳನ್ನು ಅನುಮತಿಸಿ';
	@override String get notificationsBody => 'ಬೆಲೆ ಇಳಿದಾಗ ಅಥವಾ ಗುರಿ ತಲುಪಿದಾಗ TrackUp ತಕ್ಷಣ ನಿಮಗೆ ತಿಳಿಸಲು ಅಧಿಸೂಚನೆಗಳನ್ನು ಆನ್ ಮಾಡಿ.';
	@override String get allowNotifications => 'ಅಧಿಸೂಚನೆಗಳನ್ನು ಅನುಮತಿಸಿ';
	@override String get notificationsEnabled => 'ಅಧಿಸೂಚನೆಗಳು ಸಕ್ರಿಯವಾಗಿವೆ';
	@override String get batteryTitle => 'ನಿರ್ಬಂಧವಿಲ್ಲದ ಹಿನ್ನೆಲೆ ಪರಿಶೀಲನೆಗಳು';
	@override String get batteryBody => 'ನಿಗದಿತ ಬೆಲೆ ಪರಿಶೀಲನೆಗಳು ವಿಶ್ವಾಸಾರ್ಹವಾಗಿ ನಡೆಯಲು Android ಬ್ಯಾಟರಿ ಆಪ್ಟಿಮೈಸೇಶನ್‌ನಲ್ಲಿ TrackUp ಅನ್ನು Unrestricted ಗೆ ಹೊಂದಿಸಿ.';
	@override String get openBatterySettings => 'ಬ್ಯಾಟರಿ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ';
	@override String get batteryUnrestricted => 'ಬ್ಯಾಟರಿ Unrestricted ಆಗಿದೆ';
}

// Path: home
class _Translations$home$kn extends Translations$home$en {
	_Translations$home$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'ಫೋಲ್ಡರ್ ವೀಕ್ಷಣೆ';
	@override String get listView => 'ಪಟ್ಟಿ ವೀಕ್ಷಣೆ';
	@override String get sortWatchlist => 'ಪಟ್ಟಿ ವಿಂಗಡಿಸಿ';
	@override String get notifications => 'ಅಧಿಸೂಚನೆಗಳು';
	@override String get settings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';
	@override String get search => 'ಹುಡುಕಿ';
	@override String get clearSelection => 'ಆಯ್ಕೆ ತೆರವುಗೊಳಿಸಿ';
	@override String get backToFolders => 'ಫೋಲ್ಡರ್‌ಗಳಿಗೆ ಹಿಂತಿರುಗಿ';
	@override String get selectAll => 'ಎಲ್ಲವನ್ನೂ ಆಯ್ಕೆಮಾಡಿ';
	@override String get pauseSelected => 'ಆಯ್ಕೆ ಮಾಡಿದ್ದನ್ನು ವಿರಾಮಗೊಳಿಸಿ';
	@override String get resumeSelected => 'ಆಯ್ಕೆ ಮಾಡಿದ್ದನ್ನು ಪುನರಾರಂಭಿಸಿ';
	@override String get deleteSelected => 'ಆಯ್ಕೆ ಮಾಡಿದ್ದನ್ನು ಅಳಿಸಿ';
	@override String get totalSaved => 'ಒಟ್ಟು ಉಳಿತಾಯ';
	@override String get checkAll => 'ಎಲ್ಲವನ್ನೂ ಪರಿಶೀಲಿಸಿ';
	@override String get tracked => 'ಟ್ರ್ಯಾಕ್ ಮಾಡಲಾಗಿದೆ';
	@override String get priceDrops => 'ಬೆಲೆ ಇಳಿಕೆ';
	@override String get lastCheck => 'ಕೊನೆಯ ಪರಿಶೀಲನೆ';
	@override String get filterAll => 'ಎಲ್ಲಾ';
	@override String get filterActive => 'ಸಕ್ರಿಯ';
	@override String get filterPriceDropped => 'ಬೆಲೆ ಇಳಿದಿದೆ';
	@override String get filterTargetHit => 'ಗುರಿ ತಲುಪಿದೆ';
	@override String get filterErrors => 'ದೋಷಗಳು';
	@override String get filterPaused => 'ವಿರಾಮಗೊಂಡಿದೆ';
	@override String get trackProduct => 'ಉತ್ಪನ್ನ ಟ್ರ್ಯಾಕ್ ಮಾಡಿ';
	@override String get trackFirstProduct => 'ಮೊದಲ ಉತ್ಪನ್ನ ಟ್ರ್ಯಾಕ್ ಮಾಡಿ';
	@override String get resetFilters => 'ಫಿಲ್ಟರ್‌ಗಳನ್ನು ಮರುಹೊಂದಿಸಿ';
	@override String get emptyTitle => 'ನಿಮ್ಮ ವಾಚ್‌ಲಿಸ್ಟ್ ಸಿದ್ಧವಾಗಿದೆ';
	@override String get emptyBody => 'ಯಾವುದೇ ಅಂಗಡಿ ಲಿಂಕ್ ಸೇರಿಸಿ ಮತ್ತು ನಿಮ್ಮ ಸಾಧನದಲ್ಲಿ ಖಾಸಗಿ ಬೆಲೆ ಮೇಲ್ವಿಚಾರಣೆ ಪ್ರಾರಂಭಿಸಲು ಪುಟದಲ್ಲಿನ ಬೆಲೆಯನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ.';
	@override String get noMatchTitle => 'ಹೊಂದಾಣಿಕೆಯಾಗುವ ಐಟಂಗಳು ಇಲ್ಲ';
	@override String get noMatchBody => 'ಫಿಲ್ಟರ್ ಬದಲಾಯಿಸಿ ಅಥವಾ ನಿಮ್ಮ ಆಯ್ಕೆಯನ್ನು ತೆರವುಗೊಳಿಸಿ.';
	@override String get checking => 'ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ...';
}

// Path: trackSheet
class _Translations$trackSheet$kn extends Translations$trackSheet$en {
	_Translations$trackSheet$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get title => 'ಉತ್ಪನ್ನ ಟ್ರ್ಯಾಕ್ ಮಾಡಿ';
	@override String get subtitle => 'ಪುಟವನ್ನು ಲೋಡ್ ಮಾಡಲು ಮತ್ತು ಬೆಲೆಯನ್ನು ಆಯ್ಕೆಮಾಡಲು ಯಾವುದೇ ಸ್ಟೋರ್ ಉತ್ಪನ್ನ ಲಿಂಕ್ ನಮೂದಿಸಿ ಅಥವಾ ಅಂಟಿಸಿ.';
	@override String get urlLabel => 'ಉತ್ಪನ್ನ URL';
	@override String get pasteFromClipboard => 'ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ನಿಂದ ಅಂಟಿಸಿ';
	@override String get continueLabel => 'ಮುಂದುವರಿಸಿ';
	@override String get clearUrl => 'URL ತೆರವುಗೊಳಿಸಿ';
	@override String get invalidUrl => 'ಮಾನ್ಯ http:// ಅಥವಾ https:// ಉತ್ಪನ್ನ URL ನಮೂದಿಸಿ';
	@override String get emptyClipboard => 'ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ನಲ್ಲಿ ಯಾವುದೇ ಲಿಂಕ್ ಇಲ್ಲ.';
}

// Path: settings
class _Translations$settings$kn extends Translations$settings$en {
	_Translations$settings$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get title => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';
	@override String get appearance => 'ನೋಟ';
	@override String get theme => 'ಥೀಮ್';
	@override String get themeSystem => 'ಸಿಸ್ಟಮ್';
	@override String get themeLight => 'ಬೆಳಕು';
	@override String get themeDark => 'ಗಾಢ';
	@override String get dynamicColors => 'ಡೈನಾಮಿಕ್ ಬಣ್ಣಗಳು';
	@override String get dynamicColorsSubtitle => 'ಬೆಂಬಲಿತವಾದಾಗ ವಾಲ್‌ಪೇಪರ್ ಬಣ್ಣಕ್ಕೆ ಹೊಂದಿಸಿ';
	@override String get accentTone => 'ಆಕ್ಸೆಂಟ್ ಬಣ್ಣ';
	@override String get language => 'ಭಾಷೆ';
	@override String get displaySize => 'ಡಿಸ್‌ಪ್ಲೇ ಗಾತ್ರ (DPI)';
	@override String get displaySizeSubtitle => 'ಸಂಪೂರ್ಣ ಅಪ್ಲಿಕೇಶನ್ ಇಂಟರ್ಫೇಸ್ ಗಾತ್ರ ಬದಲಿಸಿ';
	@override String get trackingNotifications => 'ಟ್ರ್ಯಾಕಿಂಗ್ ಮತ್ತು ಅಧಿಸೂಚನೆಗಳು';
	@override String get checkInterval => 'ಪರಿಶೀಲನಾ ಮಧ್ಯಂತರ';
	@override String get defaultCurrency => 'ಡೀಫಾಲ್ಟ್ ಕರೆನ್ಸಿ';
	@override String get lastBackgroundSweep => 'ಕೊನೆಯ ಹಿನ್ನೆಲೆ ಪರಿಶೀಲನೆ';
	@override String get noSweepYet => 'ಇನ್ನೂ ಯಾವುದೇ ಹಿನ್ನೆಲೆ ಪರಿಶೀಲನೆ ದಾಖಲಾಗಿಲ್ಲ';
	@override String get headsUpPriceRises => 'ಬೆಲೆ ಏರಿಕೆಗೆ ಹೆಡ್ಸ್-ಅಪ್ ಎಚ್ಚರಿಕೆ';
	@override String get headsUpSubtitle => 'ಆದ್ಯತೆಯ ಪಾಪ್-ಅಪ್ ಬ್ಯಾನರ್‌ಗಳನ್ನು ತೋರಿಸಿ';
	@override String get desktopWebView => 'ಡೀಫಾಲ್ಟ್ ಡೆಸ್ಕ್‌ಟಾಪ್ WebView';
	@override String get desktopWebViewSubtitle => 'ಡೆಸ್ಕ್‌ಟಾಪ್ Chrome ಯೂಸರ್-ಏಜೆಂಟ್ ಬಳಸಿ';
	@override String get adBlocker => 'ಆಡ್ ಬ್ಲಾಕರ್';
	@override String get quietHours => 'ಶಾಂತ ಗಂಟೆಗಳು';
	@override String get organizationApp => 'ವ್ಯವಸ್ಥೆ ಮತ್ತು ಅಪ್ಲಿಕೇಶನ್';
	@override String get manageTags => 'ಟ್ಯಾಗ್‌ಗಳನ್ನು ನಿರ್ವಹಿಸಿ';
	@override String get backupRestore => 'ಬ್ಯಾಕಪ್ ಮತ್ತು ಮರುಸ್ಥಾಪನೆ';
	@override String get recentlyDeleted => 'ಇತ್ತೀಚೆಗೆ ಅಳಿಸಲಾದವು';
	@override String get permissions => 'ಅನುಮತಿಗಳು';
	@override String get aboutTrackUp => 'TrackUp ಬಗ್ಗೆ';
	@override String get autoCheckUpdates => 'ಸ್ವಯಂ-ಅಪ್‌ಡೇಟ್ ಪರಿಶೀಲನೆ';
	@override String get autoCheckUpdatesSubtitle => 'ಆ್ಯಪ್ ತೆರೆದಾಗ GitHub Releases ಪರಿಶೀಲಿಸಿ';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start} ರಿಂದ ${end} ವರೆಗೆ ಎಲ್ಲಾ ಎಚ್ಚರಿಕೆಗಳನ್ನು ಮೌನಗೊಳಿಸಿ';
	@override String get quietHoursSheetDesc => 'ಈ ಅವಧಿಯಲ್ಲಿ ಎಲ್ಲಾ ಅಧಿಸೂಚನೆಗಳು ಮತ್ತು ಹೆಚ್ಚಿನ ಆದ್ಯತೆಯ ಅಲಾರಂಗಳನ್ನು ಮೌನಗೊಳಿಸಿ.';
	@override String get quietHoursStart => 'ಪ್ರಾರಂಭ ಸಮಯ';
	@override String get quietHoursEnd => 'ಅಂತ್ಯ ಸಮಯ';
	@override String get saveQuietHours => 'ಶಾಂತ ಸಮಯವನ್ನು ಉಳಿಸಿ';
	@override String get quietHoursAllowAlarms => 'ಹೆಚ್ಚಿನ ಆದ್ಯತೆಯ ಅಲಾರಂಗಳನ್ನು ಅನುಮತಿಸಿ';
	@override String get quietHoursAllowAlarmsSubtitle => 'ಶಾಂತ ಸಮಯದಲ್ಲೂ ಫುಲ್-ಸ್ಕ್ರೀನ್ ಅಲಾರಂಗಳನ್ನು ಮೊಳಗಿಸಿ';
}

// Path: permissions
class _Translations$permissions$kn extends Translations$permissions$en {
	_Translations$permissions$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get title => 'ಅನುಮತಿಗಳು';
	@override String get refreshStatus => 'ಸ್ಥಿತಿಯನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಿ';
	@override String get priceDropNotifications => 'ಬೆಲೆ ಇಳಿಕೆ ಅಧಿಸೂಚನೆಗಳು';
	@override String get priceDropNotificationsDesc => 'ಬೆಲೆ ಇಳಿದಾಗ ಅಥವಾ ಗುರಿ ತಲುಪಿದಾಗ ಪಾಪ್-ಅಪ್ ಬ್ಯಾನರ್‌ಗಳನ್ನು ತೋರಿಸಲು TrackUp ಗೆ ಅನುಮತಿಸುತ್ತದೆ.';
	@override String get enableNotifications => 'ಅಧಿಸೂಚನೆಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ';
	@override String get granted => 'ಅನುಮತಿಸಲಾಗಿದೆ';
	@override String get unrestrictedBackgroundChecks => 'ನಿರ್ಬಂಧವಿಲ್ಲದ ಹಿನ್ನೆಲೆ ಪರಿಶೀಲನೆಗಳು';
	@override String get unrestrictedBackgroundChecksDesc => 'TrackUp ಅನ್ನು Unrestricted ಗೆ ಹೊಂದಿಸಲು Android ಬ್ಯಾಟರಿ ಆಪ್ಟಿಮೈಸೇಶನ್ ತೆರೆಯುತ್ತದೆ.';
	@override String get openBatterySettings => 'ಬ್ಯಾಟರಿ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ';
	@override String get unrestricted => 'Unrestricted';
	@override String get lastBackgroundSweep => 'ಕೊನೆಯ ಹಿನ್ನೆಲೆ ಪರಿಶೀಲನೆ';
	@override String get openSystemSettings => 'ಸಿಸ್ಟಮ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ';
	@override String get alarmsReminders => 'ಅಲಾರಂಗಳು ಮತ್ತು ಜ್ಞಾಪನೆಗಳು';
	@override String get alarmsRemindersDesc => 'ಹೆಚ್ಚಿನ ಆದ್ಯತೆಯ ಐಟಂಗಳಿಗೆ ತಕ್ಷಣ ಅಲಾರಂ ಎಚ್ಚರಿಕೆ ನೀಡಲು ಅನುಮತಿಸುತ್ತದೆ (ಶಾಂತ ಸಮಯವನ್ನು ಪಾಲಿಸುತ್ತದೆ).';
	@override String get allowed => 'ಅನುಮತಿಸಲಾಗಿದೆ';
	@override String get openAlarmSettings => 'ಅಲಾರಂ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ';
	@override String get fullScreenAlarms => 'ಫುಲ್-ಸ್ಕ್ರೀನ್ ಅಲಾರ್ಮ್‌ಗಳು';
	@override String get fullScreenAlarmsDesc => 'ಲಾಕ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ಮತ್ತು ಇತರ ಅಪ್ಲಿಕೇಶನ್‌ಗಳ ಮೇಲೆ ಹೆಚ್ಚು ಆದ್ಯತೆಯ ಅಲಾರ್ಮ್‌ಗಳನ್ನು ಪೂರ್ಣ ಪರದೆಯಲ್ಲಿ ತೋರಿಸಲು ಅನುಮತಿಸುತ್ತದೆ.';
	@override String get openFullScreenAlarmSettings => 'ಫುಲ್-ಸ್ಕ್ರೀನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ';
}

// Path: about
class _Translations$about$kn extends Translations$about$en {
	_Translations$about$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp ಬಗ್ಗೆ';
	@override String get appName => 'TrackUp';
	@override String get description => 'ನಿಮ್ಮ ಸಾಧನದಲ್ಲೇ 100% ಕಾರ್ಯನಿರ್ವಹಿಸುವ ಸಂಪೂರ್ಣ ಓಪನ್-ಸೋರ್ಸ್, ಖಾಸಗಿ ಬೆಲೆ ಟ್ರ್ಯಾಕರ್. ಖಾತೆ ಇಲ್ಲ, ಜಾಹೀರಾತಿಲ್ಲ, ಡೇಟಾ ಸಂಗ್ರಹವಿಲ್ಲ.';
	@override String get builtBy => 'ನಿರ್ಮಾತೃ: ಬುರ್ಹಾನುದ್ದೀನ್ ಬೋಹ್ರಾ';
	@override String get version => 'ಆವೃತ್ತಿ';
	@override String get diagnosticsDebug => 'ರೋಗನಿರ್ಣಯ ಮತ್ತು ಡೀಬಗ್ ಸಾಧನಗಳು';
	@override String get sourceCode => 'ಮೂಲ ಕೋಡ್';
	@override String get releasesUpdates => 'ಬಿಡುಗಡೆಗಳು ಮತ್ತು ನವೀಕರಣಗಳು';
	@override String get releasesSubtitle => 'ಹೊಸ APK ಗಳಿಗಾಗಿ GitHub Releases ಪರಿಶೀಲಿಸಿ';
	@override String get reportBug => 'ದೋಷ ವರದಿ ಮಾಡಿ ಅಥವಾ ವೈಶಿಷ್ಟ್ಯ ಕೇಳಿ';
	@override String get reportBugSubtitle => 'GitHub ನಲ್ಲಿ ಇಶ್ಯೂ ತೆರೆಯಿರಿ';
	@override String get license => 'ಪರವಾನಗಿ';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'ಓಪನ್-ಸೋರ್ಸ್ ಪರವಾನಗಿಗಳು';
	@override String get openSourceLicensesSubtitle => 'ಮೂರನೇ ವ್ಯಕ್ತಿಯ ಪ್ಯಾಕೇಜ್ ಸೂಚನೆಗಳನ್ನು ನೋಡಿ';
	@override String get openLinkError => 'ಬ್ರೌಸರ್‌ನಲ್ಲಿ ಲಿಂಕ್ ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';
	@override String get checkForUpdates => 'ಅಪ್‌ಡೇಟ್‌ಗಳನ್ನು ಪರಿಶೀಲಿಸಿ';
	@override String get checkingForUpdates => 'GitHub Releases ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ...';
	@override String get upToDate => 'ನೀವು ಈಗಾಗಲೇ ಇತ್ತೀಚಿನ ಆವೃತ್ತಿಯನ್ನು ಬಳಸುತ್ತಿದ್ದೀರಿ.';
	@override String get updateCheckFailed => 'ಈಗ ಅಪ್‌ಡೇಟ್‌ಗಳನ್ನು ಪರಿಶೀಲಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';
}

// Path: productDetails
class _Translations$productDetails$kn extends Translations$productDetails$en {
	_Translations$productDetails$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get current => 'ಪ್ರಸ್ತುತ';
	@override String get target => 'ಗುರಿ';
	@override String get notSet => 'ಹೊಂದಿಸಿಲ್ಲ';
	@override String lowest({required Object range}) => 'ಕನಿಷ್ಠ (${range})';
	@override String highest({required Object range}) => 'ಗರಿಷ್ಠ (${range})';
	@override String get priceHistory => 'ಬೆಲೆ ಇತಿಹಾಸ';
	@override String get watchLog => 'ವೀಕ್ಷಣಾ ಲಾಗ್';
	@override String get checkNow => 'ಈಗ ಪರಿಶೀಲಿಸಿ';
	@override String get clearLog => 'ಲಾಗ್ ತೆರವುಗೊಳಿಸಿ';
	@override String get watchLogCleared => 'ವೀಕ್ಷಣಾ ಲಾಗ್ ತೆರವುಗೊಳಿಸಲಾಗಿದೆ.';
}

// Path: update
class _Translations$update$kn extends Translations$update$en {
	_Translations$update$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get title => 'ಅಪ್‌ಡೇಟ್ ಲಭ್ಯವಿದೆ';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'ಹೊಸದೇನಿದೆ';
	@override String get noReleaseNotes => 'ದೋಷ ಪರಿಹಾರಗಳು ಮತ್ತು ಕಾರ್ಯಕ್ಷಮತೆ ಸುಧಾರಣೆಗಳು.';
	@override String get updateNow => 'ಈಗ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ';
	@override String get downloadApk => 'APK ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ';
	@override String downloading({required Object percent}) => 'APK ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 ಚೆಕ್‌ಸಮ್ ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ...';
	@override String get startingInstaller => 'Android ಇನ್‌ಸ್ಟಾಲರ್ ತೆರೆಯಲಾಗುತ್ತಿದೆ...';
	@override String savedToDownloads({required Object path}) => '${path} ನಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ';
	@override String get installPermissionNeeded => 'Android ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ TrackUp ಗೆ ಅಪ್‌ಡೇಟ್‌ಗಳನ್ನು ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಲು ಅನುಮತಿಸಿ, ನಂತರ ಮತ್ತೆ ಈಗ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ ಟ್ಯಾಪ್ ಮಾಡಿ.';
	@override String get openSettings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ';
	@override String get skipVersion => 'ಈ ಆವೃತ್ತಿಯನ್ನು ಬಿಟ್ಟುಬಿಡಿ';
	@override String get viewOnGithub => 'GitHub ನಲ್ಲಿ ವೀಕ್ಷಿಸಿ';
	@override String get cancelDownload => 'ರದ್ದುಮಾಡಿ';
	@override String downloadFailed({required Object error}) => 'ಅಪ್‌ಡೇಟ್ ವಿಫಲವಾಗಿದೆ: ${error}';
}

// Path: alarm
class _Translations$alarm$kn extends Translations$alarm$en {
	_Translations$alarm$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get title => 'ಹೆಚ್ಚಿನ ಆದ್ಯತೆಯ ಅಲಾರಂ';
	@override String get subtitleDefault => 'ಅಲಾರಂ ಎಚ್ಚರಿಕೆ ನೀಡಿ (ಶಾಂತ ಸಮಯವನ್ನು ಪಾಲಿಸುತ್ತದೆ)';
	@override String get subtitlePrice => 'ಬೆಲೆ ಬದಲಾದಾಗ ಅಲಾರಂ (ಶಾಂತ ಸಮಯವನ್ನು ಪಾಲಿಸುತ್ತದೆ)';
	@override String get subtitleVisual => 'ದೊಡ್ಡ ದೃಶ್ಯ ಬದಲಾವಣೆಯಲ್ಲಿ ಅಲಾರಂ (ಶಾಂತ ಸಮಯವನ್ನು ಪಾಲಿಸುತ್ತದೆ)';
	@override String get badge => 'ಅಲಾರಂ';
	@override String get permissionSnackBar => 'TrackUp ಅಲಾರಂಗಳು ಸರಿಯಾಗಿ ಬಾರಿಸಲು "Alarms and reminders" ಅನುಮತಿ ನೀಡಿ.';
}

// Path: visual
class _Translations$visual$kn extends Translations$visual$en {
	_Translations$visual$kn._(TranslationsKn root) : this._root = root, super.internal(root);

	final TranslationsKn _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'ಬೆಲೆ ಆಯ್ಕೆ';
	@override String get trackVisual => 'ದೃಶ್ಯ ಟ್ರ್ಯಾಕ್';
	@override String get badge => 'ದೃಶ್ಯ';
	@override String get visualWatch => 'ದೃಶ್ಯ ವೀಕ್ಷಣೆ';
	@override String get fullView => 'ಪೂರ್ಣ ನೋಟ';
	@override String get cropRegion => 'ಪ್ರದೇಶ ಕತ್ತರಿಸಿ';
	@override String get cropHint => 'ನೋಡಬೇಕಾದ ಭಾಗವನ್ನು ಆಯ್ಕೆ ಮಾಡಲು ಬಾಕ್ಸ್ ಅಥವಾ ಮೂಲೆಗಳನ್ನು ಎಳೆಯಿರಿ.';
	@override String get scrollHint => 'ಗಮನಿಸಬೇಕಾದ ಭಾಗಕ್ಕೆ ಸ್ಕ್ರಾಲ್ ಮಾಡಿ ಸೆರೆಹಿಡಿಯಿರಿ.';
	@override String get capturing => 'ಸೆರೆಹಿಡಿಯಲಾಗುತ್ತಿದೆ...';
	@override String get captureAndTrack => 'ಸೆರೆಹಿಡಿದು ಟ್ರ್ಯಾಕ್ ಮಾಡಿ';
	@override String get captureFailed => 'ಸ್ಕ್ರೀನ್‌ಶಾಟ್ ತೆಗೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
	@override String get confirmTitle => 'ದೃಶ್ಯ ಬದಲಾವಣೆಗಳನ್ನು ಟ್ರ್ಯಾಕ್ ಮಾಡಿ';
	@override String get watchName => 'ಹೆಸರು';
	@override String alertThresholdTitle({required Object percent}) => 'ಎಚ್ಚರಿಕೆ ಮಿತಿ: ${percent}% ದೃಶ್ಯ ಬದಲಾವಣೆ';
	@override String alertThresholdSubtitle({required Object percent}) => 'ಕನಿಷ್ಠ ${percent}% ಪ್ರದೇಶ ಬದಲಾದಾಗ ತಿಳಿಸಿ.';
	@override String get thresholdLabel => 'ದೃಶ್ಯ ಬದಲಾವಣೆ ಮಿತಿ';
	@override String get updateBaseline => 'ಬೇಸ್‌ಲೈನ್ ನವೀಕರಿಸಿ';
	@override String get saveVisualWatch => 'ದೃಶ್ಯ ವೀಕ್ಷಣೆ ಉಳಿಸಿ';
	@override String get recaptureArea => 'ಪುಟ / ಪ್ರದೇಶ ಮರು-ಸೆರೆಹಿಡಿಯಿರಿ';
	@override String get recaptureShort => 'ಮರು-ಸೆರೆಹಿಡಿ';
	@override String get baseline => 'ಬೇಸ್‌ಲೈನ್';
	@override String changedStatus({required Object percent}) => 'ಬದಲಾಗಿದೆ · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'ಬದಲಾವಣೆ ಇಲ್ಲ · ${percent}%';
	@override String get modeLabel => 'ಮೋಡ್';
	@override String get lastDiffLabel => 'ಕೊನೆಯ ವ್ಯತ್ಯಾಸ';
	@override String get thresholdMetric => 'ಮಿತಿ';
	@override String get statusLabel => 'ಸ್ಥಿತಿ';
	@override String get statusChanged => 'ಬದಲಾಗಿದೆ';
	@override String get statusUnchanged => 'ಬದಲಾಗಿಲ್ಲ';
	@override String get diffTab => 'ದೃಶ್ಯ ವ್ಯತ್ಯಾಸ';
	@override String get comparisonTitle => 'ದೃಶ್ಯ ಹೋಲಿಕೆ';
	@override String get viewOriginal => 'ಮೂಲ';
	@override String get viewLatest => 'ಇತ್ತೀಚಿನ';
	@override String get viewBefore => 'ಮೊದಲು';
	@override String get viewDiff => 'ವ್ಯತ್ಯಾಸ';
	@override String get noScreenshotYet => 'ಇನ್ನೂ ಯಾವುದೇ ಸ್ಕ್ರೀನ್‌ಶಾಟ್ ಇಲ್ಲ.';
	@override String get noVisualChangeYet => 'ಇನ್ನೂ ಯಾವುದೇ ದೃಶ್ಯ ಬದಲಾವಣೆ ದಾಖಲಾಗಿಲ್ಲ.';
	@override String get setAsBaseline => 'ಬೇಸ್‌ಲೈನ್ ಆಗಿ ಹೊಂದಿಸಿ';
	@override String get baselineUpdated => 'ಬೇಸ್‌ಲೈನ್ ಸ್ಕ್ರೀನ್‌ಶಾಟ್ ನವೀಕರಿಸಲಾಗಿದೆ.';
	@override String get logChanged => 'ದೃಶ್ಯ ಬದಲಾವಣೆ ಪತ್ತೆಯಾಗಿದೆ';
	@override String get logNoChangeSingle => 'ದೃಶ್ಯ ಬದಲಾವಣೆ ಇಲ್ಲ';
	@override String logNoChangeMany({required Object count}) => 'ದೃಶ್ಯ ಬದಲಾವಣೆ ಇಲ್ಲ · ${count} ಪರಿಶೀಲನೆ';
	@override String get notifBadge => 'ದೃಶ್ಯ';
	@override String notifDetail({required Object percent}) => 'ದೃಶ್ಯ ಬದಲಾವಣೆ (+${percent}%)';
}

/// The flat map containing all translations for locale <kn>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsKn {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'ರದ್ದುಮಾಡಿ',
			'common.save' => 'ಉಳಿಸಿ',
			'common.continueLabel' => 'ಮುಂದುವರಿಸಿ',
			'common.close' => 'ಮುಚ್ಚಿ',
			'common.search' => 'ಹುಡುಕಿ',
			'common.clear' => 'ತೆರವುಗೊಳಿಸಿ',
			'common.done' => 'ಮುಗಿದಿದೆ',
			'common.reset' => 'ಮರುಹೊಂದಿಸಿ',
			'common.paste' => 'ಅಂಟಿಸಿ',
			'languagePicker.title' => 'ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ',
			'languagePicker.searchHint' => 'ಭಾಷೆ ಅಥವಾ ಪ್ರದೇಶವನ್ನು ಹುಡುಕಿ...',
			'languagePicker.defaultBadge' => 'ಡೀಫಾಲ್ಟ್',
			'onboarding.skip' => 'ಬಿಟ್ಟುಬಿಡಿ',
			'onboarding.next' => 'ಮುಂದೆ',
			'onboarding.getStarted' => 'ಪ್ರಾರಂಭಿಸಿ',
			'onboarding.languageTitle' => 'ನಿಮ್ಮ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ',
			'onboarding.languageBody' => 'TrackUp ಗಾಗಿ ನಿಮ್ಮ ಆದ್ಯತೆಯ ಭಾಷೆಯನ್ನು ಆಯ್ಕೆಮಾಡಿ. ಇಂಗ್ಲಿಷ್ ಡೀಫಾಲ್ಟ್ ಆಗಿದ್ದು, ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಬದಲಾಯಿಸಬಹುದು.',
			'onboarding.chooseLanguage' => 'ಭಾಷೆ ಬದಲಾಯಿಸಿ',
			'onboarding.privateTitle' => 'ವಿನ್ಯಾಸದಿಂದಲೇ ಗೌಪ್ಯತೆ',
			'onboarding.privateBody' => 'ಎಲ್ಲಾ ಬೆಲೆ ಸಂಗ್ರಹಣೆ, ಅಸಹಜ ಬದಲಾವಣೆ ಪತ್ತೆ ಮತ್ತು ಬೆಲೆ ಇತಿಹಾಸ ನಿಮ್ಮ ಸಾಧನದಲ್ಲೇ ಉಳಿಯುತ್ತದೆ — ಯಾವುದೇ ಖಾತೆ ಅಥವಾ ಸರ್ವರ್ ಇಲ್ಲ.',
			'onboarding.pickerTitle' => 'ಯಾವುದೇ ಅಂಗಡಿಯಲ್ಲಿ ಬೆಲೆಯನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ',
			'onboarding.pickerBody' => 'ನೇರವಾಗಿ TrackUp ನಲ್ಲಿ ಬ್ರೌಸ್ ಮಾಡಿ, ಕುಕೀ ಪಾಪ್‌ಅಪ್‌ಗಳನ್ನು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಮುಚ್ಚಿ ಮತ್ತು ಟ್ರ್ಯಾಕ್ ಮಾಡಲು ಬೆಲೆಯನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ.',
			'onboarding.chartsTitle' => 'ಸ್ಮಾರ್ಟ್ ಚಾರ್ಟ್‌ಗಳು ಮತ್ತು ರಕ್ಷಣೆ',
			'onboarding.chartsBody' => '365 ದಿನಗಳ ಬೆಲೆ ಪ್ರವೃತ್ತಿಗಳು ಮತ್ತು ಗುರಿ ಬೆಲೆಗಳನ್ನು ವೀಕ್ಷಿಸಿ; ಅನುಮಾನಾಸ್ಪದ ಇಳಿಕೆಗಳನ್ನು ಎಚ್ಚರಿಸುವ ಮೊದಲು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಪರಿಶೀಲಿಸಲಾಗುತ್ತದೆ.',
			'onboarding.alertsTitle' => 'ತಕ್ಷಣದ ಎಚ್ಚರಿಕೆಗಳು ಮತ್ತು ಶಾಂತ ಸಮಯ',
			'onboarding.alertsBody' => 'ಬೆಲೆ ಇಳಿದಾಗ, ಗುರಿ ತಲುಪಿದಾಗ ಅಥವಾ ಸ್ಟಾಕ್‌ಗೆ ಮರಳಿದಾಗ ತಕ್ಷಣ ಸೂಚನೆ ಪಡೆಯಿರಿ — ಶಾಂತ ಸಮಯದೊಂದಿಗೆ.',
			'onboarding.openSourceTitle' => '100% ಓಪನ್ ಸೋರ್ಸ್ ಮತ್ತು ಅಪರಿಮಿತ',
			'onboarding.openSourceBody' => 'ಚಂದಾದಾರಿಕೆ ಇಲ್ಲ, ಪೇವಾಲ್ ಇಲ್ಲ, ಜಾಹೀರಾತುಗಳಿಲ್ಲ ಮತ್ತು ಐಟಂ ಮಿತಿಯಿಲ್ಲ. TrackUp ನ ಪ್ರತಿಯೊಂದು ವೈಶಿಷ್ಟ್ಯವೂ ಉಚಿತವಾಗಿದೆ.',
			'onboarding.notificationsTitle' => 'ಬೆಲೆ ಇಳಿಕೆ ಎಚ್ಚರಿಕೆಗಳನ್ನು ಅನುಮತಿಸಿ',
			'onboarding.notificationsBody' => 'ಬೆಲೆ ಇಳಿದಾಗ ಅಥವಾ ಗುರಿ ತಲುಪಿದಾಗ TrackUp ತಕ್ಷಣ ನಿಮಗೆ ತಿಳಿಸಲು ಅಧಿಸೂಚನೆಗಳನ್ನು ಆನ್ ಮಾಡಿ.',
			'onboarding.allowNotifications' => 'ಅಧಿಸೂಚನೆಗಳನ್ನು ಅನುಮತಿಸಿ',
			'onboarding.notificationsEnabled' => 'ಅಧಿಸೂಚನೆಗಳು ಸಕ್ರಿಯವಾಗಿವೆ',
			'onboarding.batteryTitle' => 'ನಿರ್ಬಂಧವಿಲ್ಲದ ಹಿನ್ನೆಲೆ ಪರಿಶೀಲನೆಗಳು',
			'onboarding.batteryBody' => 'ನಿಗದಿತ ಬೆಲೆ ಪರಿಶೀಲನೆಗಳು ವಿಶ್ವಾಸಾರ್ಹವಾಗಿ ನಡೆಯಲು Android ಬ್ಯಾಟರಿ ಆಪ್ಟಿಮೈಸೇಶನ್‌ನಲ್ಲಿ TrackUp ಅನ್ನು Unrestricted ಗೆ ಹೊಂದಿಸಿ.',
			'onboarding.openBatterySettings' => 'ಬ್ಯಾಟರಿ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ',
			'onboarding.batteryUnrestricted' => 'ಬ್ಯಾಟರಿ Unrestricted ಆಗಿದೆ',
			'home.title' => 'TrackUp',
			'home.folderView' => 'ಫೋಲ್ಡರ್ ವೀಕ್ಷಣೆ',
			'home.listView' => 'ಪಟ್ಟಿ ವೀಕ್ಷಣೆ',
			'home.sortWatchlist' => 'ಪಟ್ಟಿ ವಿಂಗಡಿಸಿ',
			'home.notifications' => 'ಅಧಿಸೂಚನೆಗಳು',
			'home.settings' => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು',
			'home.search' => 'ಹುಡುಕಿ',
			'home.clearSelection' => 'ಆಯ್ಕೆ ತೆರವುಗೊಳಿಸಿ',
			'home.backToFolders' => 'ಫೋಲ್ಡರ್‌ಗಳಿಗೆ ಹಿಂತಿರುಗಿ',
			'home.selectAll' => 'ಎಲ್ಲವನ್ನೂ ಆಯ್ಕೆಮಾಡಿ',
			'home.pauseSelected' => 'ಆಯ್ಕೆ ಮಾಡಿದ್ದನ್ನು ವಿರಾಮಗೊಳಿಸಿ',
			'home.resumeSelected' => 'ಆಯ್ಕೆ ಮಾಡಿದ್ದನ್ನು ಪುನರಾರಂಭಿಸಿ',
			'home.deleteSelected' => 'ಆಯ್ಕೆ ಮಾಡಿದ್ದನ್ನು ಅಳಿಸಿ',
			'home.totalSaved' => 'ಒಟ್ಟು ಉಳಿತಾಯ',
			'home.checkAll' => 'ಎಲ್ಲವನ್ನೂ ಪರಿಶೀಲಿಸಿ',
			'home.tracked' => 'ಟ್ರ್ಯಾಕ್ ಮಾಡಲಾಗಿದೆ',
			'home.priceDrops' => 'ಬೆಲೆ ಇಳಿಕೆ',
			'home.lastCheck' => 'ಕೊನೆಯ ಪರಿಶೀಲನೆ',
			'home.filterAll' => 'ಎಲ್ಲಾ',
			'home.filterActive' => 'ಸಕ್ರಿಯ',
			'home.filterPriceDropped' => 'ಬೆಲೆ ಇಳಿದಿದೆ',
			'home.filterTargetHit' => 'ಗುರಿ ತಲುಪಿದೆ',
			'home.filterErrors' => 'ದೋಷಗಳು',
			'home.filterPaused' => 'ವಿರಾಮಗೊಂಡಿದೆ',
			'home.trackProduct' => 'ಉತ್ಪನ್ನ ಟ್ರ್ಯಾಕ್ ಮಾಡಿ',
			'home.trackFirstProduct' => 'ಮೊದಲ ಉತ್ಪನ್ನ ಟ್ರ್ಯಾಕ್ ಮಾಡಿ',
			'home.resetFilters' => 'ಫಿಲ್ಟರ್‌ಗಳನ್ನು ಮರುಹೊಂದಿಸಿ',
			'home.emptyTitle' => 'ನಿಮ್ಮ ವಾಚ್‌ಲಿಸ್ಟ್ ಸಿದ್ಧವಾಗಿದೆ',
			'home.emptyBody' => 'ಯಾವುದೇ ಅಂಗಡಿ ಲಿಂಕ್ ಸೇರಿಸಿ ಮತ್ತು ನಿಮ್ಮ ಸಾಧನದಲ್ಲಿ ಖಾಸಗಿ ಬೆಲೆ ಮೇಲ್ವಿಚಾರಣೆ ಪ್ರಾರಂಭಿಸಲು ಪುಟದಲ್ಲಿನ ಬೆಲೆಯನ್ನು ಟ್ಯಾಪ್ ಮಾಡಿ.',
			'home.noMatchTitle' => 'ಹೊಂದಾಣಿಕೆಯಾಗುವ ಐಟಂಗಳು ಇಲ್ಲ',
			'home.noMatchBody' => 'ಫಿಲ್ಟರ್ ಬದಲಾಯಿಸಿ ಅಥವಾ ನಿಮ್ಮ ಆಯ್ಕೆಯನ್ನು ತೆರವುಗೊಳಿಸಿ.',
			'home.checking' => 'ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ...',
			'trackSheet.title' => 'ಉತ್ಪನ್ನ ಟ್ರ್ಯಾಕ್ ಮಾಡಿ',
			'trackSheet.subtitle' => 'ಪುಟವನ್ನು ಲೋಡ್ ಮಾಡಲು ಮತ್ತು ಬೆಲೆಯನ್ನು ಆಯ್ಕೆಮಾಡಲು ಯಾವುದೇ ಸ್ಟೋರ್ ಉತ್ಪನ್ನ ಲಿಂಕ್ ನಮೂದಿಸಿ ಅಥವಾ ಅಂಟಿಸಿ.',
			'trackSheet.urlLabel' => 'ಉತ್ಪನ್ನ URL',
			'trackSheet.pasteFromClipboard' => 'ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ನಿಂದ ಅಂಟಿಸಿ',
			'trackSheet.continueLabel' => 'ಮುಂದುವರಿಸಿ',
			'trackSheet.clearUrl' => 'URL ತೆರವುಗೊಳಿಸಿ',
			'trackSheet.invalidUrl' => 'ಮಾನ್ಯ http:// ಅಥವಾ https:// ಉತ್ಪನ್ನ URL ನಮೂದಿಸಿ',
			'trackSheet.emptyClipboard' => 'ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ನಲ್ಲಿ ಯಾವುದೇ ಲಿಂಕ್ ಇಲ್ಲ.',
			'settings.title' => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು',
			'settings.appearance' => 'ನೋಟ',
			'settings.theme' => 'ಥೀಮ್',
			'settings.themeSystem' => 'ಸಿಸ್ಟಮ್',
			'settings.themeLight' => 'ಬೆಳಕು',
			'settings.themeDark' => 'ಗಾಢ',
			'settings.dynamicColors' => 'ಡೈನಾಮಿಕ್ ಬಣ್ಣಗಳು',
			'settings.dynamicColorsSubtitle' => 'ಬೆಂಬಲಿತವಾದಾಗ ವಾಲ್‌ಪೇಪರ್ ಬಣ್ಣಕ್ಕೆ ಹೊಂದಿಸಿ',
			'settings.accentTone' => 'ಆಕ್ಸೆಂಟ್ ಬಣ್ಣ',
			'settings.language' => 'ಭಾಷೆ',
			'settings.displaySize' => 'ಡಿಸ್‌ಪ್ಲೇ ಗಾತ್ರ (DPI)',
			'settings.displaySizeSubtitle' => 'ಸಂಪೂರ್ಣ ಅಪ್ಲಿಕೇಶನ್ ಇಂಟರ್ಫೇಸ್ ಗಾತ್ರ ಬದಲಿಸಿ',
			'settings.trackingNotifications' => 'ಟ್ರ್ಯಾಕಿಂಗ್ ಮತ್ತು ಅಧಿಸೂಚನೆಗಳು',
			'settings.checkInterval' => 'ಪರಿಶೀಲನಾ ಮಧ್ಯಂತರ',
			'settings.defaultCurrency' => 'ಡೀಫಾಲ್ಟ್ ಕರೆನ್ಸಿ',
			'settings.lastBackgroundSweep' => 'ಕೊನೆಯ ಹಿನ್ನೆಲೆ ಪರಿಶೀಲನೆ',
			'settings.noSweepYet' => 'ಇನ್ನೂ ಯಾವುದೇ ಹಿನ್ನೆಲೆ ಪರಿಶೀಲನೆ ದಾಖಲಾಗಿಲ್ಲ',
			'settings.headsUpPriceRises' => 'ಬೆಲೆ ಏರಿಕೆಗೆ ಹೆಡ್ಸ್-ಅಪ್ ಎಚ್ಚರಿಕೆ',
			'settings.headsUpSubtitle' => 'ಆದ್ಯತೆಯ ಪಾಪ್-ಅಪ್ ಬ್ಯಾನರ್‌ಗಳನ್ನು ತೋರಿಸಿ',
			'settings.desktopWebView' => 'ಡೀಫಾಲ್ಟ್ ಡೆಸ್ಕ್‌ಟಾಪ್ WebView',
			'settings.desktopWebViewSubtitle' => 'ಡೆಸ್ಕ್‌ಟಾಪ್ Chrome ಯೂಸರ್-ಏಜೆಂಟ್ ಬಳಸಿ',
			'settings.adBlocker' => 'ಆಡ್ ಬ್ಲಾಕರ್',
			'settings.quietHours' => 'ಶಾಂತ ಗಂಟೆಗಳು',
			'settings.organizationApp' => 'ವ್ಯವಸ್ಥೆ ಮತ್ತು ಅಪ್ಲಿಕೇಶನ್',
			'settings.manageTags' => 'ಟ್ಯಾಗ್‌ಗಳನ್ನು ನಿರ್ವಹಿಸಿ',
			'settings.backupRestore' => 'ಬ್ಯಾಕಪ್ ಮತ್ತು ಮರುಸ್ಥಾಪನೆ',
			'settings.recentlyDeleted' => 'ಇತ್ತೀಚೆಗೆ ಅಳಿಸಲಾದವು',
			'settings.permissions' => 'ಅನುಮತಿಗಳು',
			'settings.aboutTrackUp' => 'TrackUp ಬಗ್ಗೆ',
			'settings.autoCheckUpdates' => 'ಸ್ವಯಂ-ಅಪ್‌ಡೇಟ್ ಪರಿಶೀಲನೆ',
			'settings.autoCheckUpdatesSubtitle' => 'ಆ್ಯಪ್ ತೆರೆದಾಗ GitHub Releases ಪರಿಶೀಲಿಸಿ',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start} ರಿಂದ ${end} ವರೆಗೆ ಎಲ್ಲಾ ಎಚ್ಚರಿಕೆಗಳನ್ನು ಮೌನಗೊಳಿಸಿ',
			'settings.quietHoursSheetDesc' => 'ಈ ಅವಧಿಯಲ್ಲಿ ಎಲ್ಲಾ ಅಧಿಸೂಚನೆಗಳು ಮತ್ತು ಹೆಚ್ಚಿನ ಆದ್ಯತೆಯ ಅಲಾರಂಗಳನ್ನು ಮೌನಗೊಳಿಸಿ.',
			'settings.quietHoursStart' => 'ಪ್ರಾರಂಭ ಸಮಯ',
			'settings.quietHoursEnd' => 'ಅಂತ್ಯ ಸಮಯ',
			'settings.saveQuietHours' => 'ಶಾಂತ ಸಮಯವನ್ನು ಉಳಿಸಿ',
			'settings.quietHoursAllowAlarms' => 'ಹೆಚ್ಚಿನ ಆದ್ಯತೆಯ ಅಲಾರಂಗಳನ್ನು ಅನುಮತಿಸಿ',
			'settings.quietHoursAllowAlarmsSubtitle' => 'ಶಾಂತ ಸಮಯದಲ್ಲೂ ಫುಲ್-ಸ್ಕ್ರೀನ್ ಅಲಾರಂಗಳನ್ನು ಮೊಳಗಿಸಿ',
			'permissions.title' => 'ಅನುಮತಿಗಳು',
			'permissions.refreshStatus' => 'ಸ್ಥಿತಿಯನ್ನು ರಿಫ್ರೆಶ್ ಮಾಡಿ',
			'permissions.priceDropNotifications' => 'ಬೆಲೆ ಇಳಿಕೆ ಅಧಿಸೂಚನೆಗಳು',
			'permissions.priceDropNotificationsDesc' => 'ಬೆಲೆ ಇಳಿದಾಗ ಅಥವಾ ಗುರಿ ತಲುಪಿದಾಗ ಪಾಪ್-ಅಪ್ ಬ್ಯಾನರ್‌ಗಳನ್ನು ತೋರಿಸಲು TrackUp ಗೆ ಅನುಮತಿಸುತ್ತದೆ.',
			'permissions.enableNotifications' => 'ಅಧಿಸೂಚನೆಗಳನ್ನು ಸಕ್ರಿಯಗೊಳಿಸಿ',
			'permissions.granted' => 'ಅನುಮತಿಸಲಾಗಿದೆ',
			'permissions.unrestrictedBackgroundChecks' => 'ನಿರ್ಬಂಧವಿಲ್ಲದ ಹಿನ್ನೆಲೆ ಪರಿಶೀಲನೆಗಳು',
			'permissions.unrestrictedBackgroundChecksDesc' => 'TrackUp ಅನ್ನು Unrestricted ಗೆ ಹೊಂದಿಸಲು Android ಬ್ಯಾಟರಿ ಆಪ್ಟಿಮೈಸೇಶನ್ ತೆರೆಯುತ್ತದೆ.',
			'permissions.openBatterySettings' => 'ಬ್ಯಾಟರಿ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'ಕೊನೆಯ ಹಿನ್ನೆಲೆ ಪರಿಶೀಲನೆ',
			'permissions.openSystemSettings' => 'ಸಿಸ್ಟಮ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ',
			'permissions.alarmsReminders' => 'ಅಲಾರಂಗಳು ಮತ್ತು ಜ್ಞಾಪನೆಗಳು',
			'permissions.alarmsRemindersDesc' => 'ಹೆಚ್ಚಿನ ಆದ್ಯತೆಯ ಐಟಂಗಳಿಗೆ ತಕ್ಷಣ ಅಲಾರಂ ಎಚ್ಚರಿಕೆ ನೀಡಲು ಅನುಮತಿಸುತ್ತದೆ (ಶಾಂತ ಸಮಯವನ್ನು ಪಾಲಿಸುತ್ತದೆ).',
			'permissions.allowed' => 'ಅನುಮತಿಸಲಾಗಿದೆ',
			'permissions.openAlarmSettings' => 'ಅಲಾರಂ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ',
			'permissions.fullScreenAlarms' => 'ಫುಲ್-ಸ್ಕ್ರೀನ್ ಅಲಾರ್ಮ್‌ಗಳು',
			'permissions.fullScreenAlarmsDesc' => 'ಲಾಕ್ ಸ್ಕ್ರೀನ್‌ನಲ್ಲಿ ಮತ್ತು ಇತರ ಅಪ್ಲಿಕೇಶನ್‌ಗಳ ಮೇಲೆ ಹೆಚ್ಚು ಆದ್ಯತೆಯ ಅಲಾರ್ಮ್‌ಗಳನ್ನು ಪೂರ್ಣ ಪರದೆಯಲ್ಲಿ ತೋರಿಸಲು ಅನುಮತಿಸುತ್ತದೆ.',
			'permissions.openFullScreenAlarmSettings' => 'ಫುಲ್-ಸ್ಕ್ರೀನ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ',
			'about.title' => 'TrackUp ಬಗ್ಗೆ',
			'about.appName' => 'TrackUp',
			'about.description' => 'ನಿಮ್ಮ ಸಾಧನದಲ್ಲೇ 100% ಕಾರ್ಯನಿರ್ವಹಿಸುವ ಸಂಪೂರ್ಣ ಓಪನ್-ಸೋರ್ಸ್, ಖಾಸಗಿ ಬೆಲೆ ಟ್ರ್ಯಾಕರ್. ಖಾತೆ ಇಲ್ಲ, ಜಾಹೀರಾತಿಲ್ಲ, ಡೇಟಾ ಸಂಗ್ರಹವಿಲ್ಲ.',
			'about.builtBy' => 'ನಿರ್ಮಾತೃ: ಬುರ್ಹಾನುದ್ದೀನ್ ಬೋಹ್ರಾ',
			'about.version' => 'ಆವೃತ್ತಿ',
			'about.diagnosticsDebug' => 'ರೋಗನಿರ್ಣಯ ಮತ್ತು ಡೀಬಗ್ ಸಾಧನಗಳು',
			'about.sourceCode' => 'ಮೂಲ ಕೋಡ್',
			'about.releasesUpdates' => 'ಬಿಡುಗಡೆಗಳು ಮತ್ತು ನವೀಕರಣಗಳು',
			'about.releasesSubtitle' => 'ಹೊಸ APK ಗಳಿಗಾಗಿ GitHub Releases ಪರಿಶೀಲಿಸಿ',
			'about.reportBug' => 'ದೋಷ ವರದಿ ಮಾಡಿ ಅಥವಾ ವೈಶಿಷ್ಟ್ಯ ಕೇಳಿ',
			'about.reportBugSubtitle' => 'GitHub ನಲ್ಲಿ ಇಶ್ಯೂ ತೆರೆಯಿರಿ',
			'about.license' => 'ಪರವಾನಗಿ',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'ಓಪನ್-ಸೋರ್ಸ್ ಪರವಾನಗಿಗಳು',
			'about.openSourceLicensesSubtitle' => 'ಮೂರನೇ ವ್ಯಕ್ತಿಯ ಪ್ಯಾಕೇಜ್ ಸೂಚನೆಗಳನ್ನು ನೋಡಿ',
			'about.openLinkError' => 'ಬ್ರೌಸರ್‌ನಲ್ಲಿ ಲಿಂಕ್ ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.',
			'about.checkForUpdates' => 'ಅಪ್‌ಡೇಟ್‌ಗಳನ್ನು ಪರಿಶೀಲಿಸಿ',
			'about.checkingForUpdates' => 'GitHub Releases ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ...',
			'about.upToDate' => 'ನೀವು ಈಗಾಗಲೇ ಇತ್ತೀಚಿನ ಆವೃತ್ತಿಯನ್ನು ಬಳಸುತ್ತಿದ್ದೀರಿ.',
			'about.updateCheckFailed' => 'ಈಗ ಅಪ್‌ಡೇಟ್‌ಗಳನ್ನು ಪರಿಶೀಲಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.',
			'productDetails.current' => 'ಪ್ರಸ್ತುತ',
			'productDetails.target' => 'ಗುರಿ',
			'productDetails.notSet' => 'ಹೊಂದಿಸಿಲ್ಲ',
			'productDetails.lowest' => ({required Object range}) => 'ಕನಿಷ್ಠ (${range})',
			'productDetails.highest' => ({required Object range}) => 'ಗರಿಷ್ಠ (${range})',
			'productDetails.priceHistory' => 'ಬೆಲೆ ಇತಿಹಾಸ',
			'productDetails.watchLog' => 'ವೀಕ್ಷಣಾ ಲಾಗ್',
			'productDetails.checkNow' => 'ಈಗ ಪರಿಶೀಲಿಸಿ',
			'productDetails.clearLog' => 'ಲಾಗ್ ತೆರವುಗೊಳಿಸಿ',
			'productDetails.watchLogCleared' => 'ವೀಕ್ಷಣಾ ಲಾಗ್ ತೆರವುಗೊಳಿಸಲಾಗಿದೆ.',
			'update.title' => 'ಅಪ್‌ಡೇಟ್ ಲಭ್ಯವಿದೆ',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'ಹೊಸದೇನಿದೆ',
			'update.noReleaseNotes' => 'ದೋಷ ಪರಿಹಾರಗಳು ಮತ್ತು ಕಾರ್ಯಕ್ಷಮತೆ ಸುಧಾರಣೆಗಳು.',
			'update.updateNow' => 'ಈಗ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ',
			'update.downloadApk' => 'APK ಡೌನ್‌ಲೋಡ್ ಮಾಡಿ',
			'update.downloading' => ({required Object percent}) => 'APK ಡೌನ್‌ಲೋಡ್ ಆಗುತ್ತಿದೆ... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 ಚೆಕ್‌ಸಮ್ ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ...',
			'update.startingInstaller' => 'Android ಇನ್‌ಸ್ಟಾಲರ್ ತೆರೆಯಲಾಗುತ್ತಿದೆ...',
			'update.savedToDownloads' => ({required Object path}) => '${path} ನಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ',
			'update.installPermissionNeeded' => 'Android ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ TrackUp ಗೆ ಅಪ್‌ಡೇಟ್‌ಗಳನ್ನು ಇನ್‌ಸ್ಟಾಲ್ ಮಾಡಲು ಅನುಮತಿಸಿ, ನಂತರ ಮತ್ತೆ ಈಗ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ ಟ್ಯಾಪ್ ಮಾಡಿ.',
			'update.openSettings' => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳನ್ನು ತೆರೆಯಿರಿ',
			'update.skipVersion' => 'ಈ ಆವೃತ್ತಿಯನ್ನು ಬಿಟ್ಟುಬಿಡಿ',
			'update.viewOnGithub' => 'GitHub ನಲ್ಲಿ ವೀಕ್ಷಿಸಿ',
			'update.cancelDownload' => 'ರದ್ದುಮಾಡಿ',
			'update.downloadFailed' => ({required Object error}) => 'ಅಪ್‌ಡೇಟ್ ವಿಫಲವಾಗಿದೆ: ${error}',
			'alarm.title' => 'ಹೆಚ್ಚಿನ ಆದ್ಯತೆಯ ಅಲಾರಂ',
			'alarm.subtitleDefault' => 'ಅಲಾರಂ ಎಚ್ಚರಿಕೆ ನೀಡಿ (ಶಾಂತ ಸಮಯವನ್ನು ಪಾಲಿಸುತ್ತದೆ)',
			'alarm.subtitlePrice' => 'ಬೆಲೆ ಬದಲಾದಾಗ ಅಲಾರಂ (ಶಾಂತ ಸಮಯವನ್ನು ಪಾಲಿಸುತ್ತದೆ)',
			'alarm.subtitleVisual' => 'ದೊಡ್ಡ ದೃಶ್ಯ ಬದಲಾವಣೆಯಲ್ಲಿ ಅಲಾರಂ (ಶಾಂತ ಸಮಯವನ್ನು ಪಾಲಿಸುತ್ತದೆ)',
			'alarm.badge' => 'ಅಲಾರಂ',
			'alarm.permissionSnackBar' => 'TrackUp ಅಲಾರಂಗಳು ಸರಿಯಾಗಿ ಬಾರಿಸಲು "Alarms and reminders" ಅನುಮತಿ ನೀಡಿ.',
			'visual.pickPrice' => 'ಬೆಲೆ ಆಯ್ಕೆ',
			'visual.trackVisual' => 'ದೃಶ್ಯ ಟ್ರ್ಯಾಕ್',
			'visual.badge' => 'ದೃಶ್ಯ',
			'visual.visualWatch' => 'ದೃಶ್ಯ ವೀಕ್ಷಣೆ',
			'visual.fullView' => 'ಪೂರ್ಣ ನೋಟ',
			'visual.cropRegion' => 'ಪ್ರದೇಶ ಕತ್ತರಿಸಿ',
			'visual.cropHint' => 'ನೋಡಬೇಕಾದ ಭಾಗವನ್ನು ಆಯ್ಕೆ ಮಾಡಲು ಬಾಕ್ಸ್ ಅಥವಾ ಮೂಲೆಗಳನ್ನು ಎಳೆಯಿರಿ.',
			'visual.scrollHint' => 'ಗಮನಿಸಬೇಕಾದ ಭಾಗಕ್ಕೆ ಸ್ಕ್ರಾಲ್ ಮಾಡಿ ಸೆರೆಹಿಡಿಯಿರಿ.',
			'visual.capturing' => 'ಸೆರೆಹಿಡಿಯಲಾಗುತ್ತಿದೆ...',
			'visual.captureAndTrack' => 'ಸೆರೆಹಿಡಿದು ಟ್ರ್ಯಾಕ್ ಮಾಡಿ',
			'visual.captureFailed' => 'ಸ್ಕ್ರೀನ್‌ಶಾಟ್ ತೆಗೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.',
			'visual.confirmTitle' => 'ದೃಶ್ಯ ಬದಲಾವಣೆಗಳನ್ನು ಟ್ರ್ಯಾಕ್ ಮಾಡಿ',
			'visual.watchName' => 'ಹೆಸರು',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'ಎಚ್ಚರಿಕೆ ಮಿತಿ: ${percent}% ದೃಶ್ಯ ಬದಲಾವಣೆ',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'ಕನಿಷ್ಠ ${percent}% ಪ್ರದೇಶ ಬದಲಾದಾಗ ತಿಳಿಸಿ.',
			'visual.thresholdLabel' => 'ದೃಶ್ಯ ಬದಲಾವಣೆ ಮಿತಿ',
			'visual.updateBaseline' => 'ಬೇಸ್‌ಲೈನ್ ನವೀಕರಿಸಿ',
			'visual.saveVisualWatch' => 'ದೃಶ್ಯ ವೀಕ್ಷಣೆ ಉಳಿಸಿ',
			'visual.recaptureArea' => 'ಪುಟ / ಪ್ರದೇಶ ಮರು-ಸೆರೆಹಿಡಿಯಿರಿ',
			'visual.recaptureShort' => 'ಮರು-ಸೆರೆಹಿಡಿ',
			'visual.baseline' => 'ಬೇಸ್‌ಲೈನ್',
			'visual.changedStatus' => ({required Object percent}) => 'ಬದಲಾಗಿದೆ · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'ಬದಲಾವಣೆ ಇಲ್ಲ · ${percent}%',
			'visual.modeLabel' => 'ಮೋಡ್',
			'visual.lastDiffLabel' => 'ಕೊನೆಯ ವ್ಯತ್ಯಾಸ',
			'visual.thresholdMetric' => 'ಮಿತಿ',
			'visual.statusLabel' => 'ಸ್ಥಿತಿ',
			'visual.statusChanged' => 'ಬದಲಾಗಿದೆ',
			'visual.statusUnchanged' => 'ಬದಲಾಗಿಲ್ಲ',
			'visual.diffTab' => 'ದೃಶ್ಯ ವ್ಯತ್ಯಾಸ',
			'visual.comparisonTitle' => 'ದೃಶ್ಯ ಹೋಲಿಕೆ',
			'visual.viewOriginal' => 'ಮೂಲ',
			'visual.viewLatest' => 'ಇತ್ತೀಚಿನ',
			'visual.viewBefore' => 'ಮೊದಲು',
			'visual.viewDiff' => 'ವ್ಯತ್ಯಾಸ',
			'visual.noScreenshotYet' => 'ಇನ್ನೂ ಯಾವುದೇ ಸ್ಕ್ರೀನ್‌ಶಾಟ್ ಇಲ್ಲ.',
			'visual.noVisualChangeYet' => 'ಇನ್ನೂ ಯಾವುದೇ ದೃಶ್ಯ ಬದಲಾವಣೆ ದಾಖಲಾಗಿಲ್ಲ.',
			'visual.setAsBaseline' => 'ಬೇಸ್‌ಲೈನ್ ಆಗಿ ಹೊಂದಿಸಿ',
			'visual.baselineUpdated' => 'ಬೇಸ್‌ಲೈನ್ ಸ್ಕ್ರೀನ್‌ಶಾಟ್ ನವೀಕರಿಸಲಾಗಿದೆ.',
			'visual.logChanged' => 'ದೃಶ್ಯ ಬದಲಾವಣೆ ಪತ್ತೆಯಾಗಿದೆ',
			'visual.logNoChangeSingle' => 'ದೃಶ್ಯ ಬದಲಾವಣೆ ಇಲ್ಲ',
			'visual.logNoChangeMany' => ({required Object count}) => 'ದೃಶ್ಯ ಬದಲಾವಣೆ ಇಲ್ಲ · ${count} ಪರಿಶೀಲನೆ',
			'visual.notifBadge' => 'ದೃಶ್ಯ',
			'visual.notifDetail' => ({required Object percent}) => 'ದೃಶ್ಯ ಬದಲಾವಣೆ (+${percent}%)',
			_ => null,
		};
	}
}
