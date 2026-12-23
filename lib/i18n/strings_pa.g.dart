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
class TranslationsPa extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pa,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pa>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsPa _root = this; // ignore: unused_field

	@override 
	TranslationsPa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$pa common = _Translations$common$pa._(_root);
	@override late final _Translations$languagePicker$pa languagePicker = _Translations$languagePicker$pa._(_root);
	@override late final _Translations$onboarding$pa onboarding = _Translations$onboarding$pa._(_root);
	@override late final _Translations$home$pa home = _Translations$home$pa._(_root);
	@override late final _Translations$trackSheet$pa trackSheet = _Translations$trackSheet$pa._(_root);
	@override late final _Translations$settings$pa settings = _Translations$settings$pa._(_root);
	@override late final _Translations$permissions$pa permissions = _Translations$permissions$pa._(_root);
	@override late final _Translations$about$pa about = _Translations$about$pa._(_root);
	@override late final _Translations$productDetails$pa productDetails = _Translations$productDetails$pa._(_root);
	@override late final _Translations$update$pa update = _Translations$update$pa._(_root);
	@override late final _Translations$alarm$pa alarm = _Translations$alarm$pa._(_root);
	@override late final _Translations$visual$pa visual = _Translations$visual$pa._(_root);
}

// Path: common
class _Translations$common$pa extends Translations$common$en {
	_Translations$common$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'ਰੱਦ ਕਰੋ';
	@override String get save => 'ਸੇਵ ਕਰੋ';
	@override String get continueLabel => 'ਅੱਗੇ ਵਧੋ';
	@override String get close => 'ਬੰਦ ਕਰੋ';
	@override String get search => 'ਖੋਜੋ';
	@override String get clear => 'ਸਾਫ਼ ਕਰੋ';
	@override String get done => 'ਹੋ ਗਿਆ';
	@override String get reset => 'ਰੀਸੈੱਟ';
	@override String get paste => 'ਪੇਸਟ ਕਰੋ';
}

// Path: languagePicker
class _Translations$languagePicker$pa extends Translations$languagePicker$en {
	_Translations$languagePicker$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਭਾਸ਼ਾ ਚੁਣੋ';
	@override String get searchHint => 'ਭਾਸ਼ਾ ਜਾਂ ਖੇਤਰ ਖੋਜੋ...';
	@override String get defaultBadge => 'ਡਿਫਾਲਟ';
}

// Path: onboarding
class _Translations$onboarding$pa extends Translations$onboarding$en {
	_Translations$onboarding$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get skip => 'ਛੱਡੋ';
	@override String get next => 'ਅਗਲਾ';
	@override String get getStarted => 'ਸ਼ੁਰੂ ਕਰੋ';
	@override String get languageTitle => 'ਆਪਣੀ ਭਾਸ਼ਾ ਚੁਣੋ';
	@override String get languageBody => 'TrackUp ਲਈ ਆਪਣੀ ਪਸੰਦੀਦਾ ਭਾਸ਼ਾ ਚੁਣੋ। ਅੰਗਰੇਜ਼ੀ ਡਿਫਾਲਟ ਹੈ ਅਤੇ ਤੁਸੀਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਕਦੇ ਵੀ ਬਦਲ ਸਕਦੇ ਹੋ।';
	@override String get chooseLanguage => 'ਭਾਸ਼ਾ ਬਦਲੋ';
	@override String get privateTitle => 'ਗੋਪਨੀਯਤਾ ਸਭ ਤੋਂ ਪਹਿਲਾਂ';
	@override String get privateBody => 'ਸਾਰੀ ਕੀਮਤ ਜਾਂਚ, ਅਸਧਾਰਨ ਤਬਦੀਲੀ ਪਛਾਣ ਅਤੇ ਇਤਿਹਾਸ ਤੁਹਾਡੇ ਡਿਵਾਈਸ ਤੇ ਹੀ ਰਹਿੰਦੇ ਹਨ — ਕੋਈ ਖਾਤਾ ਜਾਂ ਸਰਵਰ ਨਹੀਂ।';
	@override String get pickerTitle => 'ਕਿਸੇ ਵੀ ਸਟੋਰ ਤੇ ਕੀਮਤ ਟੈਪ ਕਰੋ';
	@override String get pickerBody => 'ਸਿੱਧਾ TrackUp ਵਿੱਚ ਬ੍ਰਾਊਜ਼ ਕਰੋ, ਕੁਕੀ ਪੌਪਅੱਪ ਆਪਣੇ ਆਪ ਬੰਦ ਕਰੋ ਅਤੇ ਟਰੈਕ ਕਰਨ ਲਈ ਕੀਮਤ ਤੇ ਟੈਪ ਕਰੋ।';
	@override String get chartsTitle => 'ਸਮਾਰਟ ਚਾਰਟ ਅਤੇ ਸੁਰੱਖਿਆ';
	@override String get chartsBody => '365 ਦਿਨਾਂ ਦੇ ਰੁਝਾਨ ਅਤੇ ਟੀਚੇ ਦੇਖੋ; ਸ਼ੱਕੀ ਗਿਰਾਵਟਾਂ ਨੂੰ ਅਲਰਟ ਤੋਂ ਪਹਿਲਾਂ ਆਪਣੇ ਆਪ ਜਾਂਚਿਆ ਜਾਂਦਾ ਹੈ।';
	@override String get alertsTitle => 'ਤੁਰੰਤ ਅਲਰਟ ਅਤੇ ਸ਼ਾਂਤ ਸਮਾਂ';
	@override String get alertsBody => 'ਕੀਮਤ ਘਟਣ, ਟੀਚਾ ਪੂਰਾ ਹੋਣ ਜਾਂ ਸਟਾਕ ਵਾਪਸ ਆਉਣ ਤੇ ਤੁਰੰਤ ਸੂਚਨਾ ਪਾਓ — ਸ਼ਾਂਤ ਸਮੇਂ ਦੇ ਨਾਲ।';
	@override String get openSourceTitle => '100% ਓਪਨ ਸੋਰਸ ਅਤੇ ਅਸੀਮਿਤ';
	@override String get openSourceBody => 'ਕੋਈ ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਨਹੀਂ, ਕੋਈ ਪੇਵਾਲ ਨਹੀਂ, ਕੋਈ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ ਅਤੇ ਕੋਈ ਸੀਮਾ ਨਹੀਂ। TrackUp ਦੀਆਂ ਸਾਰੀਆਂ ਸਹੂਲਤਾਂ ਮੁਫ਼ਤ ਹਨ।';
	@override String get notificationsTitle => 'ਕੀਮਤ ਘਟਣ ਦੇ ਅਲਰਟ ਮਨਜ਼ੂਰ ਕਰੋ';
	@override String get notificationsBody => 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਚਾਲੂ ਕਰੋ ਤਾਂ ਜੋ ਕੀਮਤ ਘਟਣ ਜਾਂ ਟੀਚੇ ਤੇ ਪਹੁੰਚਣ ਵੇਲੇ TrackUp ਤੁਹਾਨੂੰ ਤੁਰੰਤ ਦੱਸ ਸਕੇ।';
	@override String get allowNotifications => 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਮਨਜ਼ੂਰ ਕਰੋ';
	@override String get notificationsEnabled => 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਚਾਲੂ ਹਨ';
	@override String get batteryTitle => 'ਬਿਨਾਂ ਰੁਕਾਵਟ ਬੈਕਗ੍ਰਾਊਂਡ ਜਾਂਚ';
	@override String get batteryBody => 'Android ਬੈਟਰੀ ਓਪਟੀਮਾਈਜ਼ੇਸ਼ਨ ਵਿੱਚ TrackUp ਨੂੰ Unrestricted ਤੇ ਸੈੱਟ ਕਰੋ ਤਾਂ ਜੋ ਨਿਰਧਾਰਤ ਜਾਂਚਾਂ ਭਰੋਸੇਯੋਗ ਚੱਲਦੀਆਂ ਰਹਿਣ।';
	@override String get openBatterySettings => 'ਬੈਟਰੀ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ';
	@override String get batteryUnrestricted => 'ਬੈਟਰੀ Unrestricted ਹੈ';
}

// Path: home
class _Translations$home$pa extends Translations$home$en {
	_Translations$home$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'ਫੋਲਡਰ ਝਲਕ';
	@override String get listView => 'ਲਿਸਟ ਝਲਕ';
	@override String get sortWatchlist => 'ਸੂਚੀ ਤਰਤੀਬ';
	@override String get notifications => 'ਸੂਚਨਾਵਾਂ';
	@override String get settings => 'ਸੈਟਿੰਗਾਂ';
	@override String get search => 'ਖੋਜੋ';
	@override String get clearSelection => 'ਚੋਣ ਸਾਫ਼ ਕਰੋ';
	@override String get backToFolders => 'ਫੋਲਡਰਾਂ ਤੇ ਵਾਪਸ';
	@override String get selectAll => 'ਸਾਰੇ ਚੁਣੋ';
	@override String get pauseSelected => 'ਚੁਣੇ ਰੋਕੋ';
	@override String get resumeSelected => 'ਚੁਣੇ ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ';
	@override String get deleteSelected => 'ਚੁਣੇ ਮਿਟਾਓ';
	@override String get totalSaved => 'ਕੁੱਲ ਬਚਤ';
	@override String get checkAll => 'ਸਾਰੇ ਜਾਂਚੋ';
	@override String get tracked => 'ਟਰੈਕ ਕੀਤੇ';
	@override String get priceDrops => 'ਕੀਮਤ ਘਟੀ';
	@override String get lastCheck => 'ਆਖ਼ਰੀ ਜਾਂਚ';
	@override String get filterAll => 'ਸਾਰੇ';
	@override String get filterActive => 'ਸਰਗਰਮ';
	@override String get filterPriceDropped => 'ਕੀਮਤ ਘਟੀ';
	@override String get filterTargetHit => 'ਟੀਚਾ ਪੂਰਾ';
	@override String get filterErrors => 'ਗਲਤੀਆਂ';
	@override String get filterPaused => 'ਰੋਕੇ ਹੋਏ';
	@override String get trackProduct => 'ਪ੍ਰੋਡਕਟ ਟਰੈਕ ਕਰੋ';
	@override String get trackFirstProduct => 'ਪਹਿਲਾ ਪ੍ਰੋਡਕਟ ਟਰੈਕ ਕਰੋ';
	@override String get resetFilters => 'ਫਿਲਟਰ ਰੀਸੈੱਟ ਕਰੋ';
	@override String get emptyTitle => 'ਤੁਹਾਡੀ ਵਾਚਲਿਸਟ ਤਿਆਰ ਹੈ';
	@override String get emptyBody => 'ਕਿਸੇ ਵੀ ਸਟੋਰ ਦਾ ਲਿੰਕ ਜੋੜੋ ਅਤੇ ਆਪਣੇ ਡਿਵਾਈਸ ਤੇ ਨਿੱਜੀ ਕੀਮਤ ਨਿਗਰਾਨੀ ਸ਼ੁਰੂ ਕਰਨ ਲਈ ਸਫ਼ੇ ਤੇ ਕੀਮਤ ਟੈਪ ਕਰੋ।';
	@override String get noMatchTitle => 'ਕੋਈ ਮਿਲਦੀ ਵਸਤੂ ਨਹੀਂ';
	@override String get noMatchBody => 'ਫਿਲਟਰ ਬਦਲ ਕੇ ਜਾਂ ਮੌਜੂਦਾ ਚੋਣ ਸਾਫ਼ ਕਰਕੇ ਦੇਖੋ।';
	@override String get checking => 'ਜਾਂਚ ਜਾਰੀ...';
}

// Path: trackSheet
class _Translations$trackSheet$pa extends Translations$trackSheet$en {
	_Translations$trackSheet$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਪ੍ਰੋਡਕਟ ਟਰੈਕ ਕਰੋ';
	@override String get subtitle => 'ਪੇਜ ਲੋਡ ਕਰਨ ਅਤੇ ਕੀਮਤ ਚੁਣਨ ਲਈ ਕਿਸੇ ਵੀ ਸਟੋਰ ਪ੍ਰੋਡਕਟ ਦਾ ਲਿੰਕ ਪਾਓ ਜਾਂ ਪੇਸਟ ਕਰੋ।';
	@override String get urlLabel => 'ਪ੍ਰੋਡਕਟ URL';
	@override String get pasteFromClipboard => 'ਕਲਿੱਪਬੋਰਡ ਤੋਂ ਪੇਸਟ ਕਰੋ';
	@override String get continueLabel => 'ਅੱਗੇ ਵਧੋ';
	@override String get clearUrl => 'URL ਸਾਫ਼ ਕਰੋ';
	@override String get invalidUrl => 'ਸਹੀ http:// ਜਾਂ https:// ਪ੍ਰੋਡਕਟ URL ਦਰਜ ਕਰੋ';
	@override String get emptyClipboard => 'ਕਲਿੱਪਬੋਰਡ ਵਿੱਚ ਕੋਈ ਲਿੰਕ ਨਹੀਂ ਹੈ।';
}

// Path: settings
class _Translations$settings$pa extends Translations$settings$en {
	_Translations$settings$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਸੈਟਿੰਗਾਂ';
	@override String get appearance => 'ਦਿੱਖ';
	@override String get theme => 'ਥੀਮ';
	@override String get themeSystem => 'ਸਿਸਟਮ';
	@override String get themeLight => 'ਹਲਕਾ';
	@override String get themeDark => 'ਗੂੜ੍ਹਾ';
	@override String get dynamicColors => 'ਡਾਇਨਾਮਿਕ ਰੰਗ';
	@override String get dynamicColorsSubtitle => 'ਸਮਰਥਿਤ ਹੋਣ ਤੇ ਵਾਲਪੇਪਰ ਦੇ ਰੰਗਾਂ ਨਾਲ ਮਿਲਾਓ';
	@override String get accentTone => 'ਐਕਸੈਂਟ ਰੰਗ';
	@override String get language => 'ਭਾਸ਼ਾ';
	@override String get displaySize => 'ਡਿਸਪਲੇ ਆਕਾਰ (DPI)';
	@override String get displaySizeSubtitle => 'ਪੂਰੀ ਐਪ ਦਾ ਆਕਾਰ ਬਦਲੋ';
	@override String get trackingNotifications => 'ਟਰੈਕਿੰਗ ਅਤੇ ਸੂਚਨਾਵਾਂ';
	@override String get checkInterval => 'ਜਾਂਚ ਅੰਤਰਾਲ';
	@override String get defaultCurrency => 'ਡਿਫਾਲਟ ਮੁਦਰਾ';
	@override String get lastBackgroundSweep => 'ਆਖ਼ਰੀ ਬੈਕਗ੍ਰਾਊਂਡ ਜਾਂਚ';
	@override String get noSweepYet => 'ਹਾਲੇ ਤੱਕ ਕੋਈ ਬੈਕਗ੍ਰਾਊਂਡ ਜਾਂਚ ਦਰਜ ਨਹੀਂ ਹੋਈ';
	@override String get headsUpPriceRises => 'ਕੀਮਤ ਵਧਣ ਤੇ ਪੌਪ-ਅੱਪ ਅਲਰਟ';
	@override String get headsUpSubtitle => 'ਪਹਿਲ ਵਾਲੇ ਪੌਪ-ਅੱਪ ਬੈਨਰ ਦਿਖਾਓ';
	@override String get desktopWebView => 'ਡਿਫਾਲਟ ਡੈਸਕਟਾਪ WebView';
	@override String get desktopWebViewSubtitle => 'ਡੈਸਕਟਾਪ Chrome ਯੂਜ਼ਰ-ਏਜੰਟ ਵਰਤੋ';
	@override String get adBlocker => 'ਐਡ ਬਲੌਕਰ';
	@override String get quietHours => 'ਸ਼ਾਂਤ ਘੰਟੇ';
	@override String get organizationApp => 'ਪ੍ਰਬੰਧ ਅਤੇ ਐਪ';
	@override String get manageTags => 'ਟੈਗ ਪ੍ਰਬੰਧਿਤ ਕਰੋ';
	@override String get backupRestore => 'ਬੈਕਅੱਪ ਅਤੇ ਰੀਸਟੋਰ';
	@override String get recentlyDeleted => 'ਹਾਲ ਹੀ ਵਿੱਚ ਮਿਟਾਏ';
	@override String get permissions => 'ਇਜਾਜ਼ਤਾਂ';
	@override String get aboutTrackUp => 'TrackUp ਬਾਰੇ';
	@override String get autoCheckUpdates => 'ਆਪਣੇ-ਆਪ ਅੱਪਡੇਟ ਜਾਂਚੋ';
	@override String get autoCheckUpdatesSubtitle => 'ਐਪ ਖੋਲ੍ਹਣ \'ਤੇ GitHub Releases ਦੀ ਜਾਂਚ ਕਰੋ';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start} ਤੋਂ ${end} ਤੱਕ ਸਾਰੇ ਅਲਰਟ ਚੁੱਪ ਕਰੋ';
	@override String get quietHoursSheetDesc => 'ਇਸ ਸਮੇਂ ਦੌਰਾਨ ਸਾਰੀਆਂ ਸੂਚਨਾਵਾਂ ਅਤੇ ਉੱਚ-ਪ੍ਰਾਥਮਿਕਤਾ ਅਲਾਰਮ ਚੁੱਪ ਕਰੋ।';
	@override String get quietHoursStart => 'ਸ਼ੁਰੂ ਸਮਾਂ';
	@override String get quietHoursEnd => 'ਅੰਤ ਸਮਾਂ';
	@override String get saveQuietHours => 'ਸ਼ਾਂਤ ਸਮਾਂ ਸੰਭਾਲੋ';
	@override String get quietHoursAllowAlarms => 'ਉੱਚ-ਪ੍ਰਾਥਮਿਕਤਾ ਅਲਾਰਮ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ';
	@override String get quietHoursAllowAlarmsSubtitle => 'ਸ਼ਾਂਤ ਸਮੇਂ ਦੌਰਾਨ ਵੀ ਫੁੱਲ-ਸਕ੍ਰੀਨ ਅਲਾਰਮ ਵਜਾਓ';
}

// Path: permissions
class _Translations$permissions$pa extends Translations$permissions$en {
	_Translations$permissions$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਇਜਾਜ਼ਤਾਂ';
	@override String get refreshStatus => 'ਸਥਿਤੀ ਤਾਜ਼ਾ ਕਰੋ';
	@override String get priceDropNotifications => 'ਕੀਮਤ ਘਟਣ ਦੀਆਂ ਸੂਚਨਾਵਾਂ';
	@override String get priceDropNotificationsDesc => 'ਕੀਮਤਾਂ ਘਟਣ ਜਾਂ ਟੀਚੇ ਤੇ ਪਹੁੰਚਣ ਵੇਲੇ TrackUp ਨੂੰ ਬੈਨਰ ਦਿਖਾਉਣ ਦੀ ਇਜਾਜ਼ਤ ਦਿੰਦਾ ਹੈ।';
	@override String get enableNotifications => 'ਸੂਚਨਾਵਾਂ ਚਾਲੂ ਕਰੋ';
	@override String get granted => 'ਮਨਜ਼ੂਰ';
	@override String get unrestrictedBackgroundChecks => 'ਬਿਨਾਂ ਪਾਬੰਦੀ ਬੈਕਗ੍ਰਾਊਂਡ ਜਾਂਚ';
	@override String get unrestrictedBackgroundChecksDesc => 'Android ਬੈਟਰੀ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹਦਾ ਹੈ ਤਾਂ ਜੋ ਤੁਸੀਂ TrackUp ਨੂੰ Unrestricted ਕਰ ਸਕੋ।';
	@override String get openBatterySettings => 'ਬੈਟਰੀ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ';
	@override String get unrestricted => 'Unrestricted';
	@override String get lastBackgroundSweep => 'ਆਖ਼ਰੀ ਬੈਕਗ੍ਰਾਊਂਡ ਜਾਂਚ';
	@override String get openSystemSettings => 'ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ';
	@override String get alarmsReminders => 'ਅਲਾਰਮ ਅਤੇ ਰਿਮਾਈਂਡਰ';
	@override String get alarmsRemindersDesc => 'ਉੱਚ-ਪ੍ਰਾਥਮਿਕਤਾ ਆਈਟਮਾਂ ਲਈ ਤੁਰੰਤ ਅਲਾਰਮ ਚਲਾਉਣ ਦੀ ਇਜਾਜ਼ਤ ਦਿੰਦਾ ਹੈ (ਸ਼ਾਂਤ ਸਮੇਂ ਦੀ ਪਾਲਣਾ ਕਰਦਾ ਹੈ)।';
	@override String get allowed => 'ਮਨਜ਼ੂਰ';
	@override String get openAlarmSettings => 'ਅਲਾਰਮ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ';
	@override String get fullScreenAlarms => 'ਫੁੱਲ-ਸਕ੍ਰੀਨ ਅਲਾਰਮ';
	@override String get fullScreenAlarmsDesc => 'ਲਾਕ ਸਕ੍ਰੀਨ ਅਤੇ ਹੋਰ ਐਪਾਂ ਦੇ ਉੱਪਰ ਉੱਚ-ਤਰਜੀਹੀ ਅਲਾਰਮ ਫੁੱਲ-ਸਕ੍ਰੀਨ ਵਿੱਚ ਦਿਖਾਉਣ ਦੀ ਆਗਿਆ ਦਿੰਦਾ ਹੈ।';
	@override String get openFullScreenAlarmSettings => 'ਫੁੱਲ-ਸਕ੍ਰੀਨ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ';
}

// Path: about
class _Translations$about$pa extends Translations$about$en {
	_Translations$about$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp ਬਾਰੇ';
	@override String get appName => 'TrackUp';
	@override String get description => 'ਤੁਹਾਡੇ ਡਿਵਾਈਸ ਤੇ 100% ਚੱਲਣ ਵਾਲਾ ਪੂਰੀ ਤਰ੍ਹਾਂ ਓਪਨ-ਸੋਰਸ, ਨਿੱਜੀ ਕੀਮਤ ਟਰੈਕਰ। ਕੋਈ ਖਾਤਾ, ਇਸ਼ਤਿਹਾਰ ਜਾਂ ਡਾਟਾ ਇਕੱਠਾ ਕਰਨਾ ਨਹੀਂ।';
	@override String get builtBy => 'ਨਿਰਮਾਤਾ: ਬੁਰਹਾਨੁਦੀਨ ਬੋਹਰਾ';
	@override String get version => 'ਵਰਜਨ';
	@override String get diagnosticsDebug => 'ਡਾਇਗਨੌਸਟਿਕਸ ਅਤੇ ਡੀਬੱਗ ਟੂਲ';
	@override String get sourceCode => 'ਸਰੋਤ ਕੋਡ';
	@override String get releasesUpdates => 'ਰੀਲੀਜ਼ ਅਤੇ ਅੱਪਡੇਟ';
	@override String get releasesSubtitle => 'ਨਵੀਆਂ APK ਫਾਈਲਾਂ ਲਈ GitHub Releases ਦੇਖੋ';
	@override String get reportBug => 'ਬੱਗ ਦੱਸੋ ਜਾਂ ਸੁਝਾਅ ਦਿਓ';
	@override String get reportBugSubtitle => 'GitHub ਤੇ ਇਸ਼ੂ ਖੋਲ੍ਹੋ';
	@override String get license => 'ਲਾਇਸੈਂਸ';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'ਓਪਨ-ਸੋਰਸ ਲਾਇਸੈਂਸ';
	@override String get openSourceLicensesSubtitle => 'ਤੀਜੀ-ਧਿਰ ਪੈਕੇਜ ਸੂਚਨਾਵਾਂ ਦੇਖੋ';
	@override String get openLinkError => 'ਬ੍ਰਾਊਜ਼ਰ ਵਿੱਚ ਲਿੰਕ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ।';
	@override String get checkForUpdates => 'ਅੱਪਡੇਟ ਜਾਂਚੋ';
	@override String get checkingForUpdates => 'GitHub Releases ਜਾਂਚਿਆ ਜਾ ਰਿਹਾ ਹੈ...';
	@override String get upToDate => 'ਤੁਸੀਂ ਪਹਿਲਾਂ ਹੀ ਨਵੀਨਤਮ ਵਰਜ਼ਨ ਵਰਤ ਰਹੇ ਹੋ।';
	@override String get updateCheckFailed => 'ਇਸ ਵੇਲੇ ਅੱਪਡੇਟ ਦੀ ਜਾਂਚ ਨਹੀਂ ਹੋ ਸਕੀ।';
}

// Path: productDetails
class _Translations$productDetails$pa extends Translations$productDetails$en {
	_Translations$productDetails$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get current => 'ਮੌਜੂਦਾ';
	@override String get target => 'ਟੀਚਾ';
	@override String get notSet => 'ਸੈੱਟ ਨਹੀਂ';
	@override String lowest({required Object range}) => 'ਸਭ ਤੋਂ ਘੱਟ (${range})';
	@override String highest({required Object range}) => 'ਸਭ ਤੋਂ ਵੱਧ (${range})';
	@override String get priceHistory => 'ਕੀਮਤ ਇਤਿਹਾਸ';
	@override String get watchLog => 'ਨਿਗਰਾਨੀ ਲੌਗ';
	@override String get checkNow => 'ਹੁਣੇ ਜਾਂਚੋ';
	@override String get clearLog => 'ਲੌਗ ਸਾਫ਼ ਕਰੋ';
	@override String get watchLogCleared => 'ਨਿਗਰਾਨੀ ਲੌਗ ਸਾਫ਼ ਹੋ ਗਿਆ।';
}

// Path: update
class _Translations$update$pa extends Translations$update$en {
	_Translations$update$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਅੱਪਡੇਟ ਉਪਲਬਧ ਹੈ';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'ਨਵਾਂ ਕੀ ਹੈ';
	@override String get noReleaseNotes => 'ਬੱਗ ਠੀਕ ਅਤੇ ਪ੍ਰਦਰਸ਼ਨ ਸੁਧਾਰ।';
	@override String get updateNow => 'ਹੁਣੇ ਅੱਪਡੇਟ ਕਰੋ';
	@override String get downloadApk => 'APK ਡਾਊਨਲੋਡ ਕਰੋ';
	@override String downloading({required Object percent}) => 'APK ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ ਹੈ... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 ਚੈੱਕਸਮ ਦੀ ਪੁਸ਼ਟੀ ਕੀਤੀ ਜਾ ਰਹੀ ਹੈ...';
	@override String get startingInstaller => 'Android ਇੰਸਟਾਲਰ ਖੋਲ੍ਹਿਆ ਜਾ ਰਿਹਾ ਹੈ...';
	@override String savedToDownloads({required Object path}) => '${path} ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਕੀਤਾ ਗਿਆ';
	@override String get installPermissionNeeded => 'Android ਸੈਟਿੰਗਾਂ ਵਿੱਚ TrackUp ਨੂੰ ਅੱਪਡੇਟ ਇੰਸਟਾਲ ਕਰਨ ਦੀ ਆਗਿਆ ਦਿਓ, ਫਿਰ ਦੁਬਾਰਾ ਹੁਣੇ ਅੱਪਡੇਟ ਕਰੋ \'ਤੇ ਟੈਪ ਕਰੋ।';
	@override String get openSettings => 'ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ';
	@override String get skipVersion => 'ਇਹ ਵਰਜ਼ਨ ਛੱਡੋ';
	@override String get viewOnGithub => 'GitHub \'ਤੇ ਵੇਖੋ';
	@override String get cancelDownload => 'ਰੱਦ ਕਰੋ';
	@override String downloadFailed({required Object error}) => 'ਅੱਪਡੇਟ ਅਸਫਲ ਰਿਹਾ: ${error}';
}

// Path: alarm
class _Translations$alarm$pa extends Translations$alarm$en {
	_Translations$alarm$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ਉੱਚ-ਪਹਿਲ ਅਲਾਰਮ';
	@override String get subtitleDefault => 'ਅਲਾਰਮ ਅਲਰਟ ਚਲਾਓ (ਸ਼ਾਂਤ ਸਮੇਂ ਦੀ ਪਾਲਣਾ ਕਰਦਾ ਹੈ)';
	@override String get subtitlePrice => 'ਕੀਮਤ ਬਦਲਣ \'ਤੇ ਅਲਾਰਮ (ਸ਼ਾਂਤ ਸਮੇਂ ਦੀ ਪਾਲਣਾ ਕਰਦਾ ਹੈ)';
	@override String get subtitleVisual => 'ਵੱਡੇ ਦਿੱਖ ਬਦਲਾਅ \'ਤੇ ਅਲਾਰਮ (ਸ਼ਾਂਤ ਸਮੇਂ ਦੀ ਪਾਲਣਾ ਕਰਦਾ ਹੈ)';
	@override String get badge => 'ਅਲਾਰਮ';
	@override String get permissionSnackBar => 'ਭਰੋਸੇਯੋਗ ਅਲਾਰਮ ਲਈ TrackUp ਵਾਸਤੇ "Alarms and reminders" ਦੀ ਆਗਿਆ ਦਿਓ।';
}

// Path: visual
class _Translations$visual$pa extends Translations$visual$en {
	_Translations$visual$pa._(TranslationsPa root) : this._root = root, super.internal(root);

	final TranslationsPa _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'ਕੀਮਤ ਚੁਣੋ';
	@override String get trackVisual => 'ਵਿਜ਼ੂਅਲ ਟ੍ਰੈਕ ਕਰੋ';
	@override String get badge => 'ਵਿਜ਼ੂਅਲ';
	@override String get visualWatch => 'ਵਿਜ਼ੂਅਲ ਵਾਚ';
	@override String get fullView => 'ਪੂਰਾ ਵਿਊ';
	@override String get cropRegion => 'ਖੇਤਰ ਕ੍ਰੌਪ ਕਰੋ';
	@override String get cropHint => 'ਨਿਗਰਾਨੀ ਵਾਲਾ ਹਿੱਸਾ ਚੁਣਨ ਲਈ ਬਾਕਸ ਜਾਂ ਕੋਨੇ ਖਿੱਚੋ।';
	@override String get scrollHint => 'ਲੋੜੀਂਦੇ ਹਿੱਸੇ \'ਤੇ ਸਕ੍ਰੋਲ ਕਰੋ ਅਤੇ ਕੈਪਚਰ ਕਰੋ।';
	@override String get capturing => 'ਕੈਪਚਰ ਹੋ ਰਿਹਾ ਹੈ...';
	@override String get captureAndTrack => 'ਕੈਪਚਰ ਅਤੇ ਟ੍ਰੈਕ';
	@override String get captureFailed => 'ਸਕ੍ਰੀਨਸ਼ਾਟ ਨਹੀਂ ਲਿਆ ਜਾ ਸਕਿਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';
	@override String get confirmTitle => 'ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਟ੍ਰੈਕ ਕਰੋ';
	@override String get watchName => 'ਨਾਮ';
	@override String alertThresholdTitle({required Object percent}) => 'ਅਲਰਟ ਸੀਮਾ: ${percent}% ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ';
	@override String alertThresholdSubtitle({required Object percent}) => 'ਘੱਟੋ-ਘੱਟ ${percent}% ਖੇਤਰ ਬਦਲਣ \'ਤੇ ਸੂਚਿਤ ਕਰੋ।';
	@override String get thresholdLabel => 'ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਸੀਮਾ';
	@override String get updateBaseline => 'ਬੇਸਲਾਈਨ ਅੱਪਡੇਟ ਕਰੋ';
	@override String get saveVisualWatch => 'ਵਿਜ਼ੂਅਲ ਵਾਚ ਸੰਭਾਲੋ';
	@override String get recaptureArea => 'ਪੰਨਾ / ਖੇਤਰ ਦੁਬਾਰਾ ਕੈਪਚਰ ਕਰੋ';
	@override String get recaptureShort => 'ਦੁਬਾਰਾ ਕੈਪਚਰ';
	@override String get baseline => 'ਬੇਸਲਾਈਨ';
	@override String changedStatus({required Object percent}) => 'ਬਦਲਿਆ · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'ਕੋਈ ਬਦਲਾਅ ਨਹੀਂ · ${percent}%';
	@override String get modeLabel => 'ਮੋਡ';
	@override String get lastDiffLabel => 'ਆਖਰੀ ਅੰਤਰ';
	@override String get thresholdMetric => 'ਸੀਮਾ';
	@override String get statusLabel => 'ਸਥਿਤੀ';
	@override String get statusChanged => 'ਬਦਲਿਆ';
	@override String get statusUnchanged => 'ਬਿਨਾਂ ਬਦਲਾਅ';
	@override String get diffTab => 'ਵਿਜ਼ੂਅਲ ਅੰਤਰ';
	@override String get comparisonTitle => 'ਵਿਜ਼ੂਅਲ ਤੁਲਨਾ';
	@override String get viewOriginal => 'ਅਸਲ';
	@override String get viewLatest => 'ਨਵੀਨਤਮ';
	@override String get viewBefore => 'ਪਹਿਲਾਂ';
	@override String get viewDiff => 'ਅੰਤਰ';
	@override String get noScreenshotYet => 'ਹਜੇ ਕੋਈ ਸਕ੍ਰੀਨਸ਼ਾਟ ਨਹੀਂ ਹੈ।';
	@override String get noVisualChangeYet => 'ਹਜੇ ਕੋਈ ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਦਰਜ ਨਹੀਂ ਹੋਇਆ।';
	@override String get setAsBaseline => 'ਬੇਸਲਾਈਨ ਵਜੋਂ ਸੈੱਟ ਕਰੋ';
	@override String get baselineUpdated => 'ਬੇਸਲਾਈਨ ਸਕ੍ਰੀਨਸ਼ਾਟ ਅੱਪਡੇਟ ਹੋਇਆ।';
	@override String get logChanged => 'ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਮਿਲਿਆ';
	@override String get logNoChangeSingle => 'ਕੋਈ ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਨਹੀਂ';
	@override String logNoChangeMany({required Object count}) => 'ਕੋਈ ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਨਹੀਂ · ${count} ਜਾਂਚਾਂ';
	@override String get notifBadge => 'ਵਿਜ਼ੂਅਲ';
	@override String notifDetail({required Object percent}) => 'ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ (+${percent}%)';
}

/// The flat map containing all translations for locale <pa>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'ਰੱਦ ਕਰੋ',
			'common.save' => 'ਸੇਵ ਕਰੋ',
			'common.continueLabel' => 'ਅੱਗੇ ਵਧੋ',
			'common.close' => 'ਬੰਦ ਕਰੋ',
			'common.search' => 'ਖੋਜੋ',
			'common.clear' => 'ਸਾਫ਼ ਕਰੋ',
			'common.done' => 'ਹੋ ਗਿਆ',
			'common.reset' => 'ਰੀਸੈੱਟ',
			'common.paste' => 'ਪੇਸਟ ਕਰੋ',
			'languagePicker.title' => 'ਭਾਸ਼ਾ ਚੁਣੋ',
			'languagePicker.searchHint' => 'ਭਾਸ਼ਾ ਜਾਂ ਖੇਤਰ ਖੋਜੋ...',
			'languagePicker.defaultBadge' => 'ਡਿਫਾਲਟ',
			'onboarding.skip' => 'ਛੱਡੋ',
			'onboarding.next' => 'ਅਗਲਾ',
			'onboarding.getStarted' => 'ਸ਼ੁਰੂ ਕਰੋ',
			'onboarding.languageTitle' => 'ਆਪਣੀ ਭਾਸ਼ਾ ਚੁਣੋ',
			'onboarding.languageBody' => 'TrackUp ਲਈ ਆਪਣੀ ਪਸੰਦੀਦਾ ਭਾਸ਼ਾ ਚੁਣੋ। ਅੰਗਰੇਜ਼ੀ ਡਿਫਾਲਟ ਹੈ ਅਤੇ ਤੁਸੀਂ ਸੈਟਿੰਗਾਂ ਵਿੱਚ ਕਦੇ ਵੀ ਬਦਲ ਸਕਦੇ ਹੋ।',
			'onboarding.chooseLanguage' => 'ਭਾਸ਼ਾ ਬਦਲੋ',
			'onboarding.privateTitle' => 'ਗੋਪਨੀਯਤਾ ਸਭ ਤੋਂ ਪਹਿਲਾਂ',
			'onboarding.privateBody' => 'ਸਾਰੀ ਕੀਮਤ ਜਾਂਚ, ਅਸਧਾਰਨ ਤਬਦੀਲੀ ਪਛਾਣ ਅਤੇ ਇਤਿਹਾਸ ਤੁਹਾਡੇ ਡਿਵਾਈਸ ਤੇ ਹੀ ਰਹਿੰਦੇ ਹਨ — ਕੋਈ ਖਾਤਾ ਜਾਂ ਸਰਵਰ ਨਹੀਂ।',
			'onboarding.pickerTitle' => 'ਕਿਸੇ ਵੀ ਸਟੋਰ ਤੇ ਕੀਮਤ ਟੈਪ ਕਰੋ',
			'onboarding.pickerBody' => 'ਸਿੱਧਾ TrackUp ਵਿੱਚ ਬ੍ਰਾਊਜ਼ ਕਰੋ, ਕੁਕੀ ਪੌਪਅੱਪ ਆਪਣੇ ਆਪ ਬੰਦ ਕਰੋ ਅਤੇ ਟਰੈਕ ਕਰਨ ਲਈ ਕੀਮਤ ਤੇ ਟੈਪ ਕਰੋ।',
			'onboarding.chartsTitle' => 'ਸਮਾਰਟ ਚਾਰਟ ਅਤੇ ਸੁਰੱਖਿਆ',
			'onboarding.chartsBody' => '365 ਦਿਨਾਂ ਦੇ ਰੁਝਾਨ ਅਤੇ ਟੀਚੇ ਦੇਖੋ; ਸ਼ੱਕੀ ਗਿਰਾਵਟਾਂ ਨੂੰ ਅਲਰਟ ਤੋਂ ਪਹਿਲਾਂ ਆਪਣੇ ਆਪ ਜਾਂਚਿਆ ਜਾਂਦਾ ਹੈ।',
			'onboarding.alertsTitle' => 'ਤੁਰੰਤ ਅਲਰਟ ਅਤੇ ਸ਼ਾਂਤ ਸਮਾਂ',
			'onboarding.alertsBody' => 'ਕੀਮਤ ਘਟਣ, ਟੀਚਾ ਪੂਰਾ ਹੋਣ ਜਾਂ ਸਟਾਕ ਵਾਪਸ ਆਉਣ ਤੇ ਤੁਰੰਤ ਸੂਚਨਾ ਪਾਓ — ਸ਼ਾਂਤ ਸਮੇਂ ਦੇ ਨਾਲ।',
			'onboarding.openSourceTitle' => '100% ਓਪਨ ਸੋਰਸ ਅਤੇ ਅਸੀਮਿਤ',
			'onboarding.openSourceBody' => 'ਕੋਈ ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਨਹੀਂ, ਕੋਈ ਪੇਵਾਲ ਨਹੀਂ, ਕੋਈ ਇਸ਼ਤਿਹਾਰ ਨਹੀਂ ਅਤੇ ਕੋਈ ਸੀਮਾ ਨਹੀਂ। TrackUp ਦੀਆਂ ਸਾਰੀਆਂ ਸਹੂਲਤਾਂ ਮੁਫ਼ਤ ਹਨ।',
			'onboarding.notificationsTitle' => 'ਕੀਮਤ ਘਟਣ ਦੇ ਅਲਰਟ ਮਨਜ਼ੂਰ ਕਰੋ',
			'onboarding.notificationsBody' => 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਚਾਲੂ ਕਰੋ ਤਾਂ ਜੋ ਕੀਮਤ ਘਟਣ ਜਾਂ ਟੀਚੇ ਤੇ ਪਹੁੰਚਣ ਵੇਲੇ TrackUp ਤੁਹਾਨੂੰ ਤੁਰੰਤ ਦੱਸ ਸਕੇ।',
			'onboarding.allowNotifications' => 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਮਨਜ਼ੂਰ ਕਰੋ',
			'onboarding.notificationsEnabled' => 'ਨੋਟੀਫਿਕੇਸ਼ਨ ਚਾਲੂ ਹਨ',
			'onboarding.batteryTitle' => 'ਬਿਨਾਂ ਰੁਕਾਵਟ ਬੈਕਗ੍ਰਾਊਂਡ ਜਾਂਚ',
			'onboarding.batteryBody' => 'Android ਬੈਟਰੀ ਓਪਟੀਮਾਈਜ਼ੇਸ਼ਨ ਵਿੱਚ TrackUp ਨੂੰ Unrestricted ਤੇ ਸੈੱਟ ਕਰੋ ਤਾਂ ਜੋ ਨਿਰਧਾਰਤ ਜਾਂਚਾਂ ਭਰੋਸੇਯੋਗ ਚੱਲਦੀਆਂ ਰਹਿਣ।',
			'onboarding.openBatterySettings' => 'ਬੈਟਰੀ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ',
			'onboarding.batteryUnrestricted' => 'ਬੈਟਰੀ Unrestricted ਹੈ',
			'home.title' => 'TrackUp',
			'home.folderView' => 'ਫੋਲਡਰ ਝਲਕ',
			'home.listView' => 'ਲਿਸਟ ਝਲਕ',
			'home.sortWatchlist' => 'ਸੂਚੀ ਤਰਤੀਬ',
			'home.notifications' => 'ਸੂਚਨਾਵਾਂ',
			'home.settings' => 'ਸੈਟਿੰਗਾਂ',
			'home.search' => 'ਖੋਜੋ',
			'home.clearSelection' => 'ਚੋਣ ਸਾਫ਼ ਕਰੋ',
			'home.backToFolders' => 'ਫੋਲਡਰਾਂ ਤੇ ਵਾਪਸ',
			'home.selectAll' => 'ਸਾਰੇ ਚੁਣੋ',
			'home.pauseSelected' => 'ਚੁਣੇ ਰੋਕੋ',
			'home.resumeSelected' => 'ਚੁਣੇ ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ',
			'home.deleteSelected' => 'ਚੁਣੇ ਮਿਟਾਓ',
			'home.totalSaved' => 'ਕੁੱਲ ਬਚਤ',
			'home.checkAll' => 'ਸਾਰੇ ਜਾਂਚੋ',
			'home.tracked' => 'ਟਰੈਕ ਕੀਤੇ',
			'home.priceDrops' => 'ਕੀਮਤ ਘਟੀ',
			'home.lastCheck' => 'ਆਖ਼ਰੀ ਜਾਂਚ',
			'home.filterAll' => 'ਸਾਰੇ',
			'home.filterActive' => 'ਸਰਗਰਮ',
			'home.filterPriceDropped' => 'ਕੀਮਤ ਘਟੀ',
			'home.filterTargetHit' => 'ਟੀਚਾ ਪੂਰਾ',
			'home.filterErrors' => 'ਗਲਤੀਆਂ',
			'home.filterPaused' => 'ਰੋਕੇ ਹੋਏ',
			'home.trackProduct' => 'ਪ੍ਰੋਡਕਟ ਟਰੈਕ ਕਰੋ',
			'home.trackFirstProduct' => 'ਪਹਿਲਾ ਪ੍ਰੋਡਕਟ ਟਰੈਕ ਕਰੋ',
			'home.resetFilters' => 'ਫਿਲਟਰ ਰੀਸੈੱਟ ਕਰੋ',
			'home.emptyTitle' => 'ਤੁਹਾਡੀ ਵਾਚਲਿਸਟ ਤਿਆਰ ਹੈ',
			'home.emptyBody' => 'ਕਿਸੇ ਵੀ ਸਟੋਰ ਦਾ ਲਿੰਕ ਜੋੜੋ ਅਤੇ ਆਪਣੇ ਡਿਵਾਈਸ ਤੇ ਨਿੱਜੀ ਕੀਮਤ ਨਿਗਰਾਨੀ ਸ਼ੁਰੂ ਕਰਨ ਲਈ ਸਫ਼ੇ ਤੇ ਕੀਮਤ ਟੈਪ ਕਰੋ।',
			'home.noMatchTitle' => 'ਕੋਈ ਮਿਲਦੀ ਵਸਤੂ ਨਹੀਂ',
			'home.noMatchBody' => 'ਫਿਲਟਰ ਬਦਲ ਕੇ ਜਾਂ ਮੌਜੂਦਾ ਚੋਣ ਸਾਫ਼ ਕਰਕੇ ਦੇਖੋ।',
			'home.checking' => 'ਜਾਂਚ ਜਾਰੀ...',
			'trackSheet.title' => 'ਪ੍ਰੋਡਕਟ ਟਰੈਕ ਕਰੋ',
			'trackSheet.subtitle' => 'ਪੇਜ ਲੋਡ ਕਰਨ ਅਤੇ ਕੀਮਤ ਚੁਣਨ ਲਈ ਕਿਸੇ ਵੀ ਸਟੋਰ ਪ੍ਰੋਡਕਟ ਦਾ ਲਿੰਕ ਪਾਓ ਜਾਂ ਪੇਸਟ ਕਰੋ।',
			'trackSheet.urlLabel' => 'ਪ੍ਰੋਡਕਟ URL',
			'trackSheet.pasteFromClipboard' => 'ਕਲਿੱਪਬੋਰਡ ਤੋਂ ਪੇਸਟ ਕਰੋ',
			'trackSheet.continueLabel' => 'ਅੱਗੇ ਵਧੋ',
			'trackSheet.clearUrl' => 'URL ਸਾਫ਼ ਕਰੋ',
			'trackSheet.invalidUrl' => 'ਸਹੀ http:// ਜਾਂ https:// ਪ੍ਰੋਡਕਟ URL ਦਰਜ ਕਰੋ',
			'trackSheet.emptyClipboard' => 'ਕਲਿੱਪਬੋਰਡ ਵਿੱਚ ਕੋਈ ਲਿੰਕ ਨਹੀਂ ਹੈ।',
			'settings.title' => 'ਸੈਟਿੰਗਾਂ',
			'settings.appearance' => 'ਦਿੱਖ',
			'settings.theme' => 'ਥੀਮ',
			'settings.themeSystem' => 'ਸਿਸਟਮ',
			'settings.themeLight' => 'ਹਲਕਾ',
			'settings.themeDark' => 'ਗੂੜ੍ਹਾ',
			'settings.dynamicColors' => 'ਡਾਇਨਾਮਿਕ ਰੰਗ',
			'settings.dynamicColorsSubtitle' => 'ਸਮਰਥਿਤ ਹੋਣ ਤੇ ਵਾਲਪੇਪਰ ਦੇ ਰੰਗਾਂ ਨਾਲ ਮਿਲਾਓ',
			'settings.accentTone' => 'ਐਕਸੈਂਟ ਰੰਗ',
			'settings.language' => 'ਭਾਸ਼ਾ',
			'settings.displaySize' => 'ਡਿਸਪਲੇ ਆਕਾਰ (DPI)',
			'settings.displaySizeSubtitle' => 'ਪੂਰੀ ਐਪ ਦਾ ਆਕਾਰ ਬਦਲੋ',
			'settings.trackingNotifications' => 'ਟਰੈਕਿੰਗ ਅਤੇ ਸੂਚਨਾਵਾਂ',
			'settings.checkInterval' => 'ਜਾਂਚ ਅੰਤਰਾਲ',
			'settings.defaultCurrency' => 'ਡਿਫਾਲਟ ਮੁਦਰਾ',
			'settings.lastBackgroundSweep' => 'ਆਖ਼ਰੀ ਬੈਕਗ੍ਰਾਊਂਡ ਜਾਂਚ',
			'settings.noSweepYet' => 'ਹਾਲੇ ਤੱਕ ਕੋਈ ਬੈਕਗ੍ਰਾਊਂਡ ਜਾਂਚ ਦਰਜ ਨਹੀਂ ਹੋਈ',
			'settings.headsUpPriceRises' => 'ਕੀਮਤ ਵਧਣ ਤੇ ਪੌਪ-ਅੱਪ ਅਲਰਟ',
			'settings.headsUpSubtitle' => 'ਪਹਿਲ ਵਾਲੇ ਪੌਪ-ਅੱਪ ਬੈਨਰ ਦਿਖਾਓ',
			'settings.desktopWebView' => 'ਡਿਫਾਲਟ ਡੈਸਕਟਾਪ WebView',
			'settings.desktopWebViewSubtitle' => 'ਡੈਸਕਟਾਪ Chrome ਯੂਜ਼ਰ-ਏਜੰਟ ਵਰਤੋ',
			'settings.adBlocker' => 'ਐਡ ਬਲੌਕਰ',
			'settings.quietHours' => 'ਸ਼ਾਂਤ ਘੰਟੇ',
			'settings.organizationApp' => 'ਪ੍ਰਬੰਧ ਅਤੇ ਐਪ',
			'settings.manageTags' => 'ਟੈਗ ਪ੍ਰਬੰਧਿਤ ਕਰੋ',
			'settings.backupRestore' => 'ਬੈਕਅੱਪ ਅਤੇ ਰੀਸਟੋਰ',
			'settings.recentlyDeleted' => 'ਹਾਲ ਹੀ ਵਿੱਚ ਮਿਟਾਏ',
			'settings.permissions' => 'ਇਜਾਜ਼ਤਾਂ',
			'settings.aboutTrackUp' => 'TrackUp ਬਾਰੇ',
			'settings.autoCheckUpdates' => 'ਆਪਣੇ-ਆਪ ਅੱਪਡੇਟ ਜਾਂਚੋ',
			'settings.autoCheckUpdatesSubtitle' => 'ਐਪ ਖੋਲ੍ਹਣ \'ਤੇ GitHub Releases ਦੀ ਜਾਂਚ ਕਰੋ',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start} ਤੋਂ ${end} ਤੱਕ ਸਾਰੇ ਅਲਰਟ ਚੁੱਪ ਕਰੋ',
			'settings.quietHoursSheetDesc' => 'ਇਸ ਸਮੇਂ ਦੌਰਾਨ ਸਾਰੀਆਂ ਸੂਚਨਾਵਾਂ ਅਤੇ ਉੱਚ-ਪ੍ਰਾਥਮਿਕਤਾ ਅਲਾਰਮ ਚੁੱਪ ਕਰੋ।',
			'settings.quietHoursStart' => 'ਸ਼ੁਰੂ ਸਮਾਂ',
			'settings.quietHoursEnd' => 'ਅੰਤ ਸਮਾਂ',
			'settings.saveQuietHours' => 'ਸ਼ਾਂਤ ਸਮਾਂ ਸੰਭਾਲੋ',
			'settings.quietHoursAllowAlarms' => 'ਉੱਚ-ਪ੍ਰਾਥਮਿਕਤਾ ਅਲਾਰਮ ਦੀ ਇਜਾਜ਼ਤ ਦਿਓ',
			'settings.quietHoursAllowAlarmsSubtitle' => 'ਸ਼ਾਂਤ ਸਮੇਂ ਦੌਰਾਨ ਵੀ ਫੁੱਲ-ਸਕ੍ਰੀਨ ਅਲਾਰਮ ਵਜਾਓ',
			'permissions.title' => 'ਇਜਾਜ਼ਤਾਂ',
			'permissions.refreshStatus' => 'ਸਥਿਤੀ ਤਾਜ਼ਾ ਕਰੋ',
			'permissions.priceDropNotifications' => 'ਕੀਮਤ ਘਟਣ ਦੀਆਂ ਸੂਚਨਾਵਾਂ',
			'permissions.priceDropNotificationsDesc' => 'ਕੀਮਤਾਂ ਘਟਣ ਜਾਂ ਟੀਚੇ ਤੇ ਪਹੁੰਚਣ ਵੇਲੇ TrackUp ਨੂੰ ਬੈਨਰ ਦਿਖਾਉਣ ਦੀ ਇਜਾਜ਼ਤ ਦਿੰਦਾ ਹੈ।',
			'permissions.enableNotifications' => 'ਸੂਚਨਾਵਾਂ ਚਾਲੂ ਕਰੋ',
			'permissions.granted' => 'ਮਨਜ਼ੂਰ',
			'permissions.unrestrictedBackgroundChecks' => 'ਬਿਨਾਂ ਪਾਬੰਦੀ ਬੈਕਗ੍ਰਾਊਂਡ ਜਾਂਚ',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Android ਬੈਟਰੀ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹਦਾ ਹੈ ਤਾਂ ਜੋ ਤੁਸੀਂ TrackUp ਨੂੰ Unrestricted ਕਰ ਸਕੋ।',
			'permissions.openBatterySettings' => 'ਬੈਟਰੀ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'ਆਖ਼ਰੀ ਬੈਕਗ੍ਰਾਊਂਡ ਜਾਂਚ',
			'permissions.openSystemSettings' => 'ਸਿਸਟਮ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ',
			'permissions.alarmsReminders' => 'ਅਲਾਰਮ ਅਤੇ ਰਿਮਾਈਂਡਰ',
			'permissions.alarmsRemindersDesc' => 'ਉੱਚ-ਪ੍ਰਾਥਮਿਕਤਾ ਆਈਟਮਾਂ ਲਈ ਤੁਰੰਤ ਅਲਾਰਮ ਚਲਾਉਣ ਦੀ ਇਜਾਜ਼ਤ ਦਿੰਦਾ ਹੈ (ਸ਼ਾਂਤ ਸਮੇਂ ਦੀ ਪਾਲਣਾ ਕਰਦਾ ਹੈ)।',
			'permissions.allowed' => 'ਮਨਜ਼ੂਰ',
			'permissions.openAlarmSettings' => 'ਅਲਾਰਮ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ',
			'permissions.fullScreenAlarms' => 'ਫੁੱਲ-ਸਕ੍ਰੀਨ ਅਲਾਰਮ',
			'permissions.fullScreenAlarmsDesc' => 'ਲਾਕ ਸਕ੍ਰੀਨ ਅਤੇ ਹੋਰ ਐਪਾਂ ਦੇ ਉੱਪਰ ਉੱਚ-ਤਰਜੀਹੀ ਅਲਾਰਮ ਫੁੱਲ-ਸਕ੍ਰੀਨ ਵਿੱਚ ਦਿਖਾਉਣ ਦੀ ਆਗਿਆ ਦਿੰਦਾ ਹੈ।',
			'permissions.openFullScreenAlarmSettings' => 'ਫੁੱਲ-ਸਕ੍ਰੀਨ ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ',
			'about.title' => 'TrackUp ਬਾਰੇ',
			'about.appName' => 'TrackUp',
			'about.description' => 'ਤੁਹਾਡੇ ਡਿਵਾਈਸ ਤੇ 100% ਚੱਲਣ ਵਾਲਾ ਪੂਰੀ ਤਰ੍ਹਾਂ ਓਪਨ-ਸੋਰਸ, ਨਿੱਜੀ ਕੀਮਤ ਟਰੈਕਰ। ਕੋਈ ਖਾਤਾ, ਇਸ਼ਤਿਹਾਰ ਜਾਂ ਡਾਟਾ ਇਕੱਠਾ ਕਰਨਾ ਨਹੀਂ।',
			'about.builtBy' => 'ਨਿਰਮਾਤਾ: ਬੁਰਹਾਨੁਦੀਨ ਬੋਹਰਾ',
			'about.version' => 'ਵਰਜਨ',
			'about.diagnosticsDebug' => 'ਡਾਇਗਨੌਸਟਿਕਸ ਅਤੇ ਡੀਬੱਗ ਟੂਲ',
			'about.sourceCode' => 'ਸਰੋਤ ਕੋਡ',
			'about.releasesUpdates' => 'ਰੀਲੀਜ਼ ਅਤੇ ਅੱਪਡੇਟ',
			'about.releasesSubtitle' => 'ਨਵੀਆਂ APK ਫਾਈਲਾਂ ਲਈ GitHub Releases ਦੇਖੋ',
			'about.reportBug' => 'ਬੱਗ ਦੱਸੋ ਜਾਂ ਸੁਝਾਅ ਦਿਓ',
			'about.reportBugSubtitle' => 'GitHub ਤੇ ਇਸ਼ੂ ਖੋਲ੍ਹੋ',
			'about.license' => 'ਲਾਇਸੈਂਸ',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'ਓਪਨ-ਸੋਰਸ ਲਾਇਸੈਂਸ',
			'about.openSourceLicensesSubtitle' => 'ਤੀਜੀ-ਧਿਰ ਪੈਕੇਜ ਸੂਚਨਾਵਾਂ ਦੇਖੋ',
			'about.openLinkError' => 'ਬ੍ਰਾਊਜ਼ਰ ਵਿੱਚ ਲਿੰਕ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ।',
			'about.checkForUpdates' => 'ਅੱਪਡੇਟ ਜਾਂਚੋ',
			'about.checkingForUpdates' => 'GitHub Releases ਜਾਂਚਿਆ ਜਾ ਰਿਹਾ ਹੈ...',
			'about.upToDate' => 'ਤੁਸੀਂ ਪਹਿਲਾਂ ਹੀ ਨਵੀਨਤਮ ਵਰਜ਼ਨ ਵਰਤ ਰਹੇ ਹੋ।',
			'about.updateCheckFailed' => 'ਇਸ ਵੇਲੇ ਅੱਪਡੇਟ ਦੀ ਜਾਂਚ ਨਹੀਂ ਹੋ ਸਕੀ।',
			'productDetails.current' => 'ਮੌਜੂਦਾ',
			'productDetails.target' => 'ਟੀਚਾ',
			'productDetails.notSet' => 'ਸੈੱਟ ਨਹੀਂ',
			'productDetails.lowest' => ({required Object range}) => 'ਸਭ ਤੋਂ ਘੱਟ (${range})',
			'productDetails.highest' => ({required Object range}) => 'ਸਭ ਤੋਂ ਵੱਧ (${range})',
			'productDetails.priceHistory' => 'ਕੀਮਤ ਇਤਿਹਾਸ',
			'productDetails.watchLog' => 'ਨਿਗਰਾਨੀ ਲੌਗ',
			'productDetails.checkNow' => 'ਹੁਣੇ ਜਾਂਚੋ',
			'productDetails.clearLog' => 'ਲੌਗ ਸਾਫ਼ ਕਰੋ',
			'productDetails.watchLogCleared' => 'ਨਿਗਰਾਨੀ ਲੌਗ ਸਾਫ਼ ਹੋ ਗਿਆ।',
			'update.title' => 'ਅੱਪਡੇਟ ਉਪਲਬਧ ਹੈ',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'ਨਵਾਂ ਕੀ ਹੈ',
			'update.noReleaseNotes' => 'ਬੱਗ ਠੀਕ ਅਤੇ ਪ੍ਰਦਰਸ਼ਨ ਸੁਧਾਰ।',
			'update.updateNow' => 'ਹੁਣੇ ਅੱਪਡੇਟ ਕਰੋ',
			'update.downloadApk' => 'APK ਡਾਊਨਲੋਡ ਕਰੋ',
			'update.downloading' => ({required Object percent}) => 'APK ਡਾਊਨਲੋਡ ਹੋ ਰਿਹਾ ਹੈ... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 ਚੈੱਕਸਮ ਦੀ ਪੁਸ਼ਟੀ ਕੀਤੀ ਜਾ ਰਹੀ ਹੈ...',
			'update.startingInstaller' => 'Android ਇੰਸਟਾਲਰ ਖੋਲ੍ਹਿਆ ਜਾ ਰਿਹਾ ਹੈ...',
			'update.savedToDownloads' => ({required Object path}) => '${path} ਵਿੱਚ ਸੁਰੱਖਿਅਤ ਕੀਤਾ ਗਿਆ',
			'update.installPermissionNeeded' => 'Android ਸੈਟਿੰਗਾਂ ਵਿੱਚ TrackUp ਨੂੰ ਅੱਪਡੇਟ ਇੰਸਟਾਲ ਕਰਨ ਦੀ ਆਗਿਆ ਦਿਓ, ਫਿਰ ਦੁਬਾਰਾ ਹੁਣੇ ਅੱਪਡੇਟ ਕਰੋ \'ਤੇ ਟੈਪ ਕਰੋ।',
			'update.openSettings' => 'ਸੈਟਿੰਗਾਂ ਖੋਲ੍ਹੋ',
			'update.skipVersion' => 'ਇਹ ਵਰਜ਼ਨ ਛੱਡੋ',
			'update.viewOnGithub' => 'GitHub \'ਤੇ ਵੇਖੋ',
			'update.cancelDownload' => 'ਰੱਦ ਕਰੋ',
			'update.downloadFailed' => ({required Object error}) => 'ਅੱਪਡੇਟ ਅਸਫਲ ਰਿਹਾ: ${error}',
			'alarm.title' => 'ਉੱਚ-ਪਹਿਲ ਅਲਾਰਮ',
			'alarm.subtitleDefault' => 'ਅਲਾਰਮ ਅਲਰਟ ਚਲਾਓ (ਸ਼ਾਂਤ ਸਮੇਂ ਦੀ ਪਾਲਣਾ ਕਰਦਾ ਹੈ)',
			'alarm.subtitlePrice' => 'ਕੀਮਤ ਬਦਲਣ \'ਤੇ ਅਲਾਰਮ (ਸ਼ਾਂਤ ਸਮੇਂ ਦੀ ਪਾਲਣਾ ਕਰਦਾ ਹੈ)',
			'alarm.subtitleVisual' => 'ਵੱਡੇ ਦਿੱਖ ਬਦਲਾਅ \'ਤੇ ਅਲਾਰਮ (ਸ਼ਾਂਤ ਸਮੇਂ ਦੀ ਪਾਲਣਾ ਕਰਦਾ ਹੈ)',
			'alarm.badge' => 'ਅਲਾਰਮ',
			'alarm.permissionSnackBar' => 'ਭਰੋਸੇਯੋਗ ਅਲਾਰਮ ਲਈ TrackUp ਵਾਸਤੇ "Alarms and reminders" ਦੀ ਆਗਿਆ ਦਿਓ।',
			'visual.pickPrice' => 'ਕੀਮਤ ਚੁਣੋ',
			'visual.trackVisual' => 'ਵਿਜ਼ੂਅਲ ਟ੍ਰੈਕ ਕਰੋ',
			'visual.badge' => 'ਵਿਜ਼ੂਅਲ',
			'visual.visualWatch' => 'ਵਿਜ਼ੂਅਲ ਵਾਚ',
			'visual.fullView' => 'ਪੂਰਾ ਵਿਊ',
			'visual.cropRegion' => 'ਖੇਤਰ ਕ੍ਰੌਪ ਕਰੋ',
			'visual.cropHint' => 'ਨਿਗਰਾਨੀ ਵਾਲਾ ਹਿੱਸਾ ਚੁਣਨ ਲਈ ਬਾਕਸ ਜਾਂ ਕੋਨੇ ਖਿੱਚੋ।',
			'visual.scrollHint' => 'ਲੋੜੀਂਦੇ ਹਿੱਸੇ \'ਤੇ ਸਕ੍ਰੋਲ ਕਰੋ ਅਤੇ ਕੈਪਚਰ ਕਰੋ।',
			'visual.capturing' => 'ਕੈਪਚਰ ਹੋ ਰਿਹਾ ਹੈ...',
			'visual.captureAndTrack' => 'ਕੈਪਚਰ ਅਤੇ ਟ੍ਰੈਕ',
			'visual.captureFailed' => 'ਸਕ੍ਰੀਨਸ਼ਾਟ ਨਹੀਂ ਲਿਆ ਜਾ ਸਕਿਆ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।',
			'visual.confirmTitle' => 'ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਟ੍ਰੈਕ ਕਰੋ',
			'visual.watchName' => 'ਨਾਮ',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'ਅਲਰਟ ਸੀਮਾ: ${percent}% ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'ਘੱਟੋ-ਘੱਟ ${percent}% ਖੇਤਰ ਬਦਲਣ \'ਤੇ ਸੂਚਿਤ ਕਰੋ।',
			'visual.thresholdLabel' => 'ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਸੀਮਾ',
			'visual.updateBaseline' => 'ਬੇਸਲਾਈਨ ਅੱਪਡੇਟ ਕਰੋ',
			'visual.saveVisualWatch' => 'ਵਿਜ਼ੂਅਲ ਵਾਚ ਸੰਭਾਲੋ',
			'visual.recaptureArea' => 'ਪੰਨਾ / ਖੇਤਰ ਦੁਬਾਰਾ ਕੈਪਚਰ ਕਰੋ',
			'visual.recaptureShort' => 'ਦੁਬਾਰਾ ਕੈਪਚਰ',
			'visual.baseline' => 'ਬੇਸਲਾਈਨ',
			'visual.changedStatus' => ({required Object percent}) => 'ਬਦਲਿਆ · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'ਕੋਈ ਬਦਲਾਅ ਨਹੀਂ · ${percent}%',
			'visual.modeLabel' => 'ਮੋਡ',
			'visual.lastDiffLabel' => 'ਆਖਰੀ ਅੰਤਰ',
			'visual.thresholdMetric' => 'ਸੀਮਾ',
			'visual.statusLabel' => 'ਸਥਿਤੀ',
			'visual.statusChanged' => 'ਬਦਲਿਆ',
			'visual.statusUnchanged' => 'ਬਿਨਾਂ ਬਦਲਾਅ',
			'visual.diffTab' => 'ਵਿਜ਼ੂਅਲ ਅੰਤਰ',
			'visual.comparisonTitle' => 'ਵਿਜ਼ੂਅਲ ਤੁਲਨਾ',
			'visual.viewOriginal' => 'ਅਸਲ',
			'visual.viewLatest' => 'ਨਵੀਨਤਮ',
			'visual.viewBefore' => 'ਪਹਿਲਾਂ',
			'visual.viewDiff' => 'ਅੰਤਰ',
			'visual.noScreenshotYet' => 'ਹਜੇ ਕੋਈ ਸਕ੍ਰੀਨਸ਼ਾਟ ਨਹੀਂ ਹੈ।',
			'visual.noVisualChangeYet' => 'ਹਜੇ ਕੋਈ ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਦਰਜ ਨਹੀਂ ਹੋਇਆ।',
			'visual.setAsBaseline' => 'ਬੇਸਲਾਈਨ ਵਜੋਂ ਸੈੱਟ ਕਰੋ',
			'visual.baselineUpdated' => 'ਬੇਸਲਾਈਨ ਸਕ੍ਰੀਨਸ਼ਾਟ ਅੱਪਡੇਟ ਹੋਇਆ।',
			'visual.logChanged' => 'ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਮਿਲਿਆ',
			'visual.logNoChangeSingle' => 'ਕੋਈ ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਨਹੀਂ',
			'visual.logNoChangeMany' => ({required Object count}) => 'ਕੋਈ ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ ਨਹੀਂ · ${count} ਜਾਂਚਾਂ',
			'visual.notifBadge' => 'ਵਿਜ਼ੂਅਲ',
			'visual.notifDetail' => ({required Object percent}) => 'ਵਿਜ਼ੂਅਲ ਬਦਲਾਅ (+${percent}%)',
			_ => null,
		};
	}
}
