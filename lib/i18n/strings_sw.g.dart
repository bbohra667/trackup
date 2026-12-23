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
class TranslationsSw extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsSw({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.sw,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <sw>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsSw _root = this; // ignore: unused_field

	@override 
	TranslationsSw $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSw(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$sw common = _Translations$common$sw._(_root);
	@override late final _Translations$languagePicker$sw languagePicker = _Translations$languagePicker$sw._(_root);
	@override late final _Translations$onboarding$sw onboarding = _Translations$onboarding$sw._(_root);
	@override late final _Translations$home$sw home = _Translations$home$sw._(_root);
	@override late final _Translations$trackSheet$sw trackSheet = _Translations$trackSheet$sw._(_root);
	@override late final _Translations$settings$sw settings = _Translations$settings$sw._(_root);
	@override late final _Translations$permissions$sw permissions = _Translations$permissions$sw._(_root);
	@override late final _Translations$about$sw about = _Translations$about$sw._(_root);
	@override late final _Translations$productDetails$sw productDetails = _Translations$productDetails$sw._(_root);
	@override late final _Translations$update$sw update = _Translations$update$sw._(_root);
	@override late final _Translations$alarm$sw alarm = _Translations$alarm$sw._(_root);
	@override late final _Translations$visual$sw visual = _Translations$visual$sw._(_root);
}

// Path: common
class _Translations$common$sw extends Translations$common$en {
	_Translations$common$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Ghairi';
	@override String get save => 'Hifadhi';
	@override String get continueLabel => 'Endelea';
	@override String get close => 'Funga';
	@override String get search => 'Tafuta';
	@override String get clear => 'Futa';
	@override String get done => 'Tayari';
	@override String get reset => 'Weka upya';
	@override String get paste => 'Bandika';
}

// Path: languagePicker
class _Translations$languagePicker$sw extends Translations$languagePicker$en {
	_Translations$languagePicker$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Chagua Lugha';
	@override String get searchHint => 'Tafuta lugha au eneo...';
	@override String get defaultBadge => 'Chaguo-msingi';
}

// Path: onboarding
class _Translations$onboarding$sw extends Translations$onboarding$en {
	_Translations$onboarding$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Ruka';
	@override String get next => 'Ifuatayo';
	@override String get getStarted => 'Anza';
	@override String get languageTitle => 'Chagua Lugha Yako';
	@override String get languageBody => 'Chagua lugha unayopendelea kwa TrackUp. Kiingereza ni chaguo-msingi na unaweza kubadilisha wakati wowote kwenye Mipangilio.';
	@override String get chooseLanguage => 'Badilisha Lugha';
	@override String get privateTitle => 'Faragha Kwanza';
	@override String get privateBody => 'Uchukuaji wa bei, utambuzi wa mabadiliko yasiyo ya kawaida na historia hubaki kwenye kifaa chako pekee — bila akaunti au seva za nje.';
	@override String get pickerTitle => 'Gusa Bei Yoyote Dukani';
	@override String get pickerBody => 'Vinjari ndani ya TrackUp, funga arifa za kuki kiotomatiki, na uguse bei ili kuanza kuifuatilia.';
	@override String get chartsTitle => 'Chati Mahiri na Ulinzi';
	@override String get chartsBody => 'Angalia mwenendo wa bei wa siku 365 na malengo huku punguzo zisizo za kawaida zikihakikiwa kabla ya kukuonya.';
	@override String get alertsTitle => 'Arifa za Papo Hapo na Saa za Utulivu';
	@override String get alertsBody => 'Pata arifa bei inaposhuka, kufikia lengo, au bidhaa ikirudi dukani — pamoja na saa za utulivu.';
	@override String get openSourceTitle => '100% Open Source na Bila Kikomo';
	@override String get openSourceBody => 'Hakuna usajili wa kulipia, hakuna matangazo, na hakuna kikomo cha bidhaa. Kila huduma ya TrackUp ni bure.';
	@override String get notificationsTitle => 'Ruhusu Arifa za Kushuka kwa Bei';
	@override String get notificationsBody => 'Washa arifa ili TrackUp ikujulishe mara moja bei inaposhuka au kufikia lengo lako.';
	@override String get allowNotifications => 'Ruhusu Arifa';
	@override String get notificationsEnabled => 'Arifa Zimewashwa';
	@override String get batteryTitle => 'Ukaguzi wa Chinichini Bila Kikomo';
	@override String get batteryBody => 'Weka TrackUp kuwa Unrestricted kwenye Uboreshaji wa Betri wa Android ili ukaguzi wa bei uendelee vizuri.';
	@override String get openBatterySettings => 'Fungua Mipangilio ya Betri';
	@override String get batteryUnrestricted => 'Betri Haina Kikomo';
}

// Path: home
class _Translations$home$sw extends Translations$home$en {
	_Translations$home$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Mwonekano wa Folda';
	@override String get listView => 'Mwonekano wa Orodha';
	@override String get sortWatchlist => 'Panga Orodha';
	@override String get notifications => 'Arifa';
	@override String get settings => 'Mipangilio';
	@override String get search => 'Tafuta';
	@override String get clearSelection => 'Ondoa Uteuzi';
	@override String get backToFolders => 'Rudi kwenye Folda';
	@override String get selectAll => 'Chagua Zote';
	@override String get pauseSelected => 'Sitisha Zilizochaguliwa';
	@override String get resumeSelected => 'Endeleza Zilizochaguliwa';
	@override String get deleteSelected => 'Futa Zilizochaguliwa';
	@override String get totalSaved => 'Jumla ya Akiba';
	@override String get checkAll => 'Kagua Zote';
	@override String get tracked => 'Zinazofuatiliwa';
	@override String get priceDrops => 'Bei Zilizoshuka';
	@override String get lastCheck => 'Ukaguzi wa Mwisho';
	@override String get filterAll => 'Zote';
	@override String get filterActive => 'Amilifu';
	@override String get filterPriceDropped => 'Bei Imeshuka';
	@override String get filterTargetHit => 'Lengo Limefikiwa';
	@override String get filterErrors => 'Hitilafu';
	@override String get filterPaused => 'Zimesitishwa';
	@override String get trackProduct => 'Fuatilia Bidhaa';
	@override String get trackFirstProduct => 'Fuatilia Bidhaa ya Kwanza';
	@override String get resetFilters => 'Weka Upya Vichujio';
	@override String get emptyTitle => 'Orodha yako iko tayari';
	@override String get emptyBody => 'Ongeza kiungo cha duka lolote na uguse bei kwenye ukurasa kuanza ufuatiliaji wa faragha kwenye kifaa.';
	@override String get noMatchTitle => 'Hakuna bidhaa zinazolingana';
	@override String get noMatchBody => 'Jaribu kubadilisha vichujio au kuondoa uteuzi wako.';
	@override String get checking => 'Inakagua...';
}

// Path: trackSheet
class _Translations$trackSheet$sw extends Translations$trackSheet$en {
	_Translations$trackSheet$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Fuatilia Bidhaa';
	@override String get subtitle => 'Weka au bandika kiungo cha bidhaa ya duka ili kufungua ukurasa na kuchagua bei.';
	@override String get urlLabel => 'URL ya Bidhaa';
	@override String get pasteFromClipboard => 'Bandika kutoka Ubao wa Kunakili';
	@override String get continueLabel => 'Endelea';
	@override String get clearUrl => 'Futa URL';
	@override String get invalidUrl => 'Weka URL halali ya http:// au https://';
	@override String get emptyClipboard => 'Ubao wa kunakili hauna kiungo.';
}

// Path: settings
class _Translations$settings$sw extends Translations$settings$en {
	_Translations$settings$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mipangilio';
	@override String get appearance => 'Mwonekano';
	@override String get theme => 'Mandhari';
	@override String get themeSystem => 'Mfumo';
	@override String get themeLight => 'Mwanga';
	@override String get themeDark => 'Giza';
	@override String get dynamicColors => 'Rangi Zinazobadilika';
	@override String get dynamicColorsSubtitle => 'Linganisha na rangi za mandhari zinapoungwa mkono';
	@override String get accentTone => 'Rangi Kuu';
	@override String get language => 'Lugha';
	@override String get displaySize => 'Ukubwa wa Onyesho (DPI)';
	@override String get displaySizeSubtitle => 'Badilisha ukubwa wa muonekano wote wa programu';
	@override String get trackingNotifications => 'Ufuatiliaji na Arifa';
	@override String get checkInterval => 'Muda wa Ukaguzi';
	@override String get defaultCurrency => 'Sarafu Chaguo-msingi';
	@override String get lastBackgroundSweep => 'Ukaguzi wa Mwisho wa Chinichini';
	@override String get noSweepYet => 'Hakuna ukaguzi wa chinichini uliorekodiwa bado';
	@override String get headsUpPriceRises => 'Arifa za Kuinuka kwa Bei';
	@override String get headsUpSubtitle => 'Onyesha mabango ya kipaumbele';
	@override String get desktopWebView => 'WebView ya Eneo-kazi Chaguo-msingi';
	@override String get desktopWebViewSubtitle => 'Tumia Chrome user-agent ya kompyuta';
	@override String get adBlocker => 'Kizuia Matangazo';
	@override String get quietHours => 'Saa za Utulivu';
	@override String get organizationApp => 'Mpangilio na Programu';
	@override String get manageTags => 'Simamia Lebo';
	@override String get backupRestore => 'Nakili na Rejesha';
	@override String get recentlyDeleted => 'Zilizofutwa Hivi Karibuni';
	@override String get permissions => 'Ruhusa';
	@override String get aboutTrackUp => 'Kuhusu TrackUp';
	@override String get autoCheckUpdates => 'Kagua Masasisho Kiotomatiki';
	@override String get autoCheckUpdatesSubtitle => 'Angalia GitHub Releases unapofungua programu';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Zima arifa zote kuanzia ${start} hadi ${end}';
	@override String get quietHoursSheetDesc => 'Zima arifa zote na kengele za kipaumbele cha juu wakati huu.';
	@override String get quietHoursStart => 'Muda wa Kuanza';
	@override String get quietHoursEnd => 'Muda wa Kumaliza';
	@override String get saveQuietHours => 'Hifadhi Saa za Utulivu';
	@override String get quietHoursAllowAlarms => 'Ruhusu Kengele za Kipaumbele cha Juu';
	@override String get quietHoursAllowAlarmsSubtitle => 'Endelea kupiga kengele za skrini nzima wakati wa Saa za Utulivu';
}

// Path: permissions
class _Translations$permissions$sw extends Translations$permissions$en {
	_Translations$permissions$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ruhusa';
	@override String get refreshStatus => 'Onyesha Upya Hali';
	@override String get priceDropNotifications => 'Arifa za Kushuka kwa Bei';
	@override String get priceDropNotificationsDesc => 'Hurusu TrackUp kuonyesha arifa bei zinaposhuka au kufikia lengo lako.';
	@override String get enableNotifications => 'Washa Arifa';
	@override String get granted => 'Imeruhusiwa';
	@override String get unrestrictedBackgroundChecks => 'Ukaguzi wa Chinichini Bila Kikomo';
	@override String get unrestrictedBackgroundChecksDesc => 'Hufungua mipangilio ya betri ya Android ili kuweka TrackUp kuwa Unrestricted.';
	@override String get openBatterySettings => 'Fungua Mipangilio ya Betri';
	@override String get unrestricted => 'Bila Kikomo';
	@override String get lastBackgroundSweep => 'Ukaguzi wa Mwisho wa Chinichini';
	@override String get openSystemSettings => 'Fungua Mipangilio ya Mfumo';
	@override String get alarmsReminders => 'Kengele na Vikumbusho';
	@override String get alarmsRemindersDesc => 'Huruhusu bidhaa za kipaumbele cha juu kupiga kengele mara moja (huheshimu Saa za Utulivu).';
	@override String get allowed => 'Imeruhusiwa';
	@override String get openAlarmSettings => 'Fungua Mipangilio ya Kengele';
	@override String get fullScreenAlarms => 'Kengele za Skrini Nzima';
	@override String get fullScreenAlarmsDesc => 'Huruhusu kengele za kipaumbele cha juu kuonekana kwenye skrini nzima kwenye skrini iliyofungwa na juu ya programu zingine.';
	@override String get openFullScreenAlarmSettings => 'Fungua Mipangilio ya Skrini Nzima';
}

// Path: about
class _Translations$about$sw extends Translations$about$en {
	_Translations$about$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kuhusu TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Kifuatilia bei cha faragha na open-source kinachofanya kazi 100% kwenye kifaa chako. Hakuna akaunti, matangazo wala ukusanyaji wa data.';
	@override String get builtBy => 'Imetengenezwa na Burhanuddin Bohra';
	@override String get version => 'Toleo';
	@override String get diagnosticsDebug => 'Uchunguzi na Zana za Utatuzi';
	@override String get sourceCode => 'Msimbo Chanzo';
	@override String get releasesUpdates => 'Matoleo na Masasisho';
	@override String get releasesSubtitle => 'Angalia GitHub Releases kwa APK mpya';
	@override String get reportBug => 'Ripoti Hitilafu au Omba Kipengele';
	@override String get reportBugSubtitle => 'Fungua suala kwenye GitHub';
	@override String get license => 'Leseni';
	@override String get licenseSubtitle => 'Leseni ya Apache 2.0';
	@override String get openSourceLicenses => 'Leseni za Open-Source';
	@override String get openSourceLicensesSubtitle => 'Tazama taarifa za vifurushi vya wahusika wengine';
	@override String get openLinkError => 'Imeshindwa kufungua kiungo kwenye kivinjari.';
	@override String get checkForUpdates => 'Tafuta Masasisho';
	@override String get checkingForUpdates => 'Inakagua GitHub Releases...';
	@override String get upToDate => 'Tayari unatumia toleo jipya zaidi.';
	@override String get updateCheckFailed => 'Imeshindikana kukagua masasisho sasa hivi.';
}

// Path: productDetails
class _Translations$productDetails$sw extends Translations$productDetails$en {
	_Translations$productDetails$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get current => 'Sasa';
	@override String get target => 'Lengo';
	@override String get notSet => 'Haijawekwa';
	@override String lowest({required Object range}) => 'Chini Zaidi (${range})';
	@override String highest({required Object range}) => 'Juu Zaidi (${range})';
	@override String get priceHistory => 'Historia ya Bei';
	@override String get watchLog => 'Kumbukumbu ya Ufuatiliaji';
	@override String get checkNow => 'Kagua Sasa';
	@override String get clearLog => 'Futa Kumbukumbu';
	@override String get watchLogCleared => 'Kumbukumbu imefutwa.';
}

// Path: update
class _Translations$update$sw extends Translations$update$en {
	_Translations$update$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sasisho Linapatikana';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Mambo Mapya';
	@override String get noReleaseNotes => 'Marekebisho ya hitilafu na uboreshaji wa utendaji.';
	@override String get updateNow => 'Sasisha Sasa';
	@override String get downloadApk => 'Pakua APK';
	@override String downloading({required Object percent}) => 'Inapakua APK... ${percent}%';
	@override String get verifyingSha256 => 'Inathibitisha SHA-256...';
	@override String get startingInstaller => 'Inafungua kisakinishi cha Android...';
	@override String savedToDownloads({required Object path}) => 'Imehifadhiwa katika ${path}';
	@override String get installPermissionNeeded => 'Ruhusu TrackUp kusakinisha masasisho katika mipangilio ya Android, kisha gusa Sasisha Sasa tena.';
	@override String get openSettings => 'Fungua Mipangilio';
	@override String get skipVersion => 'Ruka toleo hili';
	@override String get viewOnGithub => 'Tazama kwenye GitHub';
	@override String get cancelDownload => 'Ghairi';
	@override String downloadFailed({required Object error}) => 'Usasishaji umeshindwa: ${error}';
}

// Path: alarm
class _Translations$alarm$sw extends Translations$alarm$en {
	_Translations$alarm$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kengele ya Kipaumbele';
	@override String get subtitleDefault => 'Washa arifa ya kengele (huheshimu Saa za Utulivu)';
	@override String get subtitlePrice => 'Kengele bei ikibadilika (huheshimu Saa za Utulivu)';
	@override String get subtitleVisual => 'Kengele kwenye mabadiliko makubwa ya picha (huheshimu Saa za Utulivu)';
	@override String get badge => 'Kengele';
	@override String get permissionSnackBar => 'Ruhusu "Alarms and reminders" kwa TrackUp ili kengele za muhimu zilie kwa uhakika.';
}

// Path: visual
class _Translations$visual$sw extends Translations$visual$en {
	_Translations$visual$sw._(TranslationsSw root) : this._root = root, super.internal(root);

	final TranslationsSw _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Chagua Bei';
	@override String get trackVisual => 'Fuatilia Mwonekano';
	@override String get badge => 'Mwonekano';
	@override String get visualWatch => 'Ufuatiliaji wa picha';
	@override String get fullView => 'Mwonekano Kamili';
	@override String get cropRegion => 'Kata Eneo';
	@override String get cropHint => 'Buruta kisanduku au pembe kuchagua eneo la kufuatilia.';
	@override String get scrollHint => 'Sogeza hadi sehemu unayotaka kisha piga picha.';
	@override String get capturing => 'Inanasa...';
	@override String get captureAndTrack => 'Nasa na Fuatilia';
	@override String get captureFailed => 'Imeshindikana kupiga picha. Jaribu tena.';
	@override String get confirmTitle => 'Fuatilia Mabadiliko ya Mwonekano';
	@override String get watchName => 'Jina';
	@override String alertThresholdTitle({required Object percent}) => 'Kiwango cha Arifa: ${percent}% mabadiliko';
	@override String alertThresholdSubtitle({required Object percent}) => 'Arifu angalau ${percent}% ya eneo ikibadilika.';
	@override String get thresholdLabel => 'Kiwango cha Mabadiliko';
	@override String get updateBaseline => 'Sasisha Msingi';
	@override String get saveVisualWatch => 'Hifadhi Ufuatiliaji';
	@override String get recaptureArea => 'Piga tena picha ya ukurasa / eneo';
	@override String get recaptureShort => 'Piga tena';
	@override String get baseline => 'Msingi';
	@override String changedStatus({required Object percent}) => 'Imebadilika · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Hakuna mabadiliko · ${percent}%';
	@override String get modeLabel => 'Hali';
	@override String get lastDiffLabel => 'Tofauti ya Mwisho';
	@override String get thresholdMetric => 'Kiwango';
	@override String get statusLabel => 'Matokeo';
	@override String get statusChanged => 'Imebadilika';
	@override String get statusUnchanged => 'Haijabadilika';
	@override String get diffTab => 'Tofauti ya Picha';
	@override String get comparisonTitle => 'Ulinganisho wa Picha';
	@override String get viewOriginal => 'Asili';
	@override String get viewLatest => 'Mpya';
	@override String get viewBefore => 'Awali';
	@override String get viewDiff => 'Tofauti';
	@override String get noScreenshotYet => 'Hakuna picha iliyopigwa bado.';
	@override String get noVisualChangeYet => 'Hakuna mabadiliko ya picha bado.';
	@override String get setAsBaseline => 'Weka kama Msingi';
	@override String get baselineUpdated => 'Picha ya msingi imesasishwa.';
	@override String get logChanged => 'Mabadiliko ya mwonekano yameonekana';
	@override String get logNoChangeSingle => 'Hakuna mabadiliko ya mwonekano';
	@override String logNoChangeMany({required Object count}) => 'Hakuna mabadiliko · ukaguzi ${count}';
	@override String get notifBadge => 'PICHA';
	@override String notifDetail({required Object percent}) => 'Mabadiliko ya mwonekano (+${percent}%)';
}

/// The flat map containing all translations for locale <sw>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsSw {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Ghairi',
			'common.save' => 'Hifadhi',
			'common.continueLabel' => 'Endelea',
			'common.close' => 'Funga',
			'common.search' => 'Tafuta',
			'common.clear' => 'Futa',
			'common.done' => 'Tayari',
			'common.reset' => 'Weka upya',
			'common.paste' => 'Bandika',
			'languagePicker.title' => 'Chagua Lugha',
			'languagePicker.searchHint' => 'Tafuta lugha au eneo...',
			'languagePicker.defaultBadge' => 'Chaguo-msingi',
			'onboarding.skip' => 'Ruka',
			'onboarding.next' => 'Ifuatayo',
			'onboarding.getStarted' => 'Anza',
			'onboarding.languageTitle' => 'Chagua Lugha Yako',
			'onboarding.languageBody' => 'Chagua lugha unayopendelea kwa TrackUp. Kiingereza ni chaguo-msingi na unaweza kubadilisha wakati wowote kwenye Mipangilio.',
			'onboarding.chooseLanguage' => 'Badilisha Lugha',
			'onboarding.privateTitle' => 'Faragha Kwanza',
			'onboarding.privateBody' => 'Uchukuaji wa bei, utambuzi wa mabadiliko yasiyo ya kawaida na historia hubaki kwenye kifaa chako pekee — bila akaunti au seva za nje.',
			'onboarding.pickerTitle' => 'Gusa Bei Yoyote Dukani',
			'onboarding.pickerBody' => 'Vinjari ndani ya TrackUp, funga arifa za kuki kiotomatiki, na uguse bei ili kuanza kuifuatilia.',
			'onboarding.chartsTitle' => 'Chati Mahiri na Ulinzi',
			'onboarding.chartsBody' => 'Angalia mwenendo wa bei wa siku 365 na malengo huku punguzo zisizo za kawaida zikihakikiwa kabla ya kukuonya.',
			'onboarding.alertsTitle' => 'Arifa za Papo Hapo na Saa za Utulivu',
			'onboarding.alertsBody' => 'Pata arifa bei inaposhuka, kufikia lengo, au bidhaa ikirudi dukani — pamoja na saa za utulivu.',
			'onboarding.openSourceTitle' => '100% Open Source na Bila Kikomo',
			'onboarding.openSourceBody' => 'Hakuna usajili wa kulipia, hakuna matangazo, na hakuna kikomo cha bidhaa. Kila huduma ya TrackUp ni bure.',
			'onboarding.notificationsTitle' => 'Ruhusu Arifa za Kushuka kwa Bei',
			'onboarding.notificationsBody' => 'Washa arifa ili TrackUp ikujulishe mara moja bei inaposhuka au kufikia lengo lako.',
			'onboarding.allowNotifications' => 'Ruhusu Arifa',
			'onboarding.notificationsEnabled' => 'Arifa Zimewashwa',
			'onboarding.batteryTitle' => 'Ukaguzi wa Chinichini Bila Kikomo',
			'onboarding.batteryBody' => 'Weka TrackUp kuwa Unrestricted kwenye Uboreshaji wa Betri wa Android ili ukaguzi wa bei uendelee vizuri.',
			'onboarding.openBatterySettings' => 'Fungua Mipangilio ya Betri',
			'onboarding.batteryUnrestricted' => 'Betri Haina Kikomo',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Mwonekano wa Folda',
			'home.listView' => 'Mwonekano wa Orodha',
			'home.sortWatchlist' => 'Panga Orodha',
			'home.notifications' => 'Arifa',
			'home.settings' => 'Mipangilio',
			'home.search' => 'Tafuta',
			'home.clearSelection' => 'Ondoa Uteuzi',
			'home.backToFolders' => 'Rudi kwenye Folda',
			'home.selectAll' => 'Chagua Zote',
			'home.pauseSelected' => 'Sitisha Zilizochaguliwa',
			'home.resumeSelected' => 'Endeleza Zilizochaguliwa',
			'home.deleteSelected' => 'Futa Zilizochaguliwa',
			'home.totalSaved' => 'Jumla ya Akiba',
			'home.checkAll' => 'Kagua Zote',
			'home.tracked' => 'Zinazofuatiliwa',
			'home.priceDrops' => 'Bei Zilizoshuka',
			'home.lastCheck' => 'Ukaguzi wa Mwisho',
			'home.filterAll' => 'Zote',
			'home.filterActive' => 'Amilifu',
			'home.filterPriceDropped' => 'Bei Imeshuka',
			'home.filterTargetHit' => 'Lengo Limefikiwa',
			'home.filterErrors' => 'Hitilafu',
			'home.filterPaused' => 'Zimesitishwa',
			'home.trackProduct' => 'Fuatilia Bidhaa',
			'home.trackFirstProduct' => 'Fuatilia Bidhaa ya Kwanza',
			'home.resetFilters' => 'Weka Upya Vichujio',
			'home.emptyTitle' => 'Orodha yako iko tayari',
			'home.emptyBody' => 'Ongeza kiungo cha duka lolote na uguse bei kwenye ukurasa kuanza ufuatiliaji wa faragha kwenye kifaa.',
			'home.noMatchTitle' => 'Hakuna bidhaa zinazolingana',
			'home.noMatchBody' => 'Jaribu kubadilisha vichujio au kuondoa uteuzi wako.',
			'home.checking' => 'Inakagua...',
			'trackSheet.title' => 'Fuatilia Bidhaa',
			'trackSheet.subtitle' => 'Weka au bandika kiungo cha bidhaa ya duka ili kufungua ukurasa na kuchagua bei.',
			'trackSheet.urlLabel' => 'URL ya Bidhaa',
			'trackSheet.pasteFromClipboard' => 'Bandika kutoka Ubao wa Kunakili',
			'trackSheet.continueLabel' => 'Endelea',
			'trackSheet.clearUrl' => 'Futa URL',
			'trackSheet.invalidUrl' => 'Weka URL halali ya http:// au https://',
			'trackSheet.emptyClipboard' => 'Ubao wa kunakili hauna kiungo.',
			'settings.title' => 'Mipangilio',
			'settings.appearance' => 'Mwonekano',
			'settings.theme' => 'Mandhari',
			'settings.themeSystem' => 'Mfumo',
			'settings.themeLight' => 'Mwanga',
			'settings.themeDark' => 'Giza',
			'settings.dynamicColors' => 'Rangi Zinazobadilika',
			'settings.dynamicColorsSubtitle' => 'Linganisha na rangi za mandhari zinapoungwa mkono',
			'settings.accentTone' => 'Rangi Kuu',
			'settings.language' => 'Lugha',
			'settings.displaySize' => 'Ukubwa wa Onyesho (DPI)',
			'settings.displaySizeSubtitle' => 'Badilisha ukubwa wa muonekano wote wa programu',
			'settings.trackingNotifications' => 'Ufuatiliaji na Arifa',
			'settings.checkInterval' => 'Muda wa Ukaguzi',
			'settings.defaultCurrency' => 'Sarafu Chaguo-msingi',
			'settings.lastBackgroundSweep' => 'Ukaguzi wa Mwisho wa Chinichini',
			'settings.noSweepYet' => 'Hakuna ukaguzi wa chinichini uliorekodiwa bado',
			'settings.headsUpPriceRises' => 'Arifa za Kuinuka kwa Bei',
			'settings.headsUpSubtitle' => 'Onyesha mabango ya kipaumbele',
			'settings.desktopWebView' => 'WebView ya Eneo-kazi Chaguo-msingi',
			'settings.desktopWebViewSubtitle' => 'Tumia Chrome user-agent ya kompyuta',
			'settings.adBlocker' => 'Kizuia Matangazo',
			'settings.quietHours' => 'Saa za Utulivu',
			'settings.organizationApp' => 'Mpangilio na Programu',
			'settings.manageTags' => 'Simamia Lebo',
			'settings.backupRestore' => 'Nakili na Rejesha',
			'settings.recentlyDeleted' => 'Zilizofutwa Hivi Karibuni',
			'settings.permissions' => 'Ruhusa',
			'settings.aboutTrackUp' => 'Kuhusu TrackUp',
			'settings.autoCheckUpdates' => 'Kagua Masasisho Kiotomatiki',
			'settings.autoCheckUpdatesSubtitle' => 'Angalia GitHub Releases unapofungua programu',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Zima arifa zote kuanzia ${start} hadi ${end}',
			'settings.quietHoursSheetDesc' => 'Zima arifa zote na kengele za kipaumbele cha juu wakati huu.',
			'settings.quietHoursStart' => 'Muda wa Kuanza',
			'settings.quietHoursEnd' => 'Muda wa Kumaliza',
			'settings.saveQuietHours' => 'Hifadhi Saa za Utulivu',
			'settings.quietHoursAllowAlarms' => 'Ruhusu Kengele za Kipaumbele cha Juu',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Endelea kupiga kengele za skrini nzima wakati wa Saa za Utulivu',
			'permissions.title' => 'Ruhusa',
			'permissions.refreshStatus' => 'Onyesha Upya Hali',
			'permissions.priceDropNotifications' => 'Arifa za Kushuka kwa Bei',
			'permissions.priceDropNotificationsDesc' => 'Hurusu TrackUp kuonyesha arifa bei zinaposhuka au kufikia lengo lako.',
			'permissions.enableNotifications' => 'Washa Arifa',
			'permissions.granted' => 'Imeruhusiwa',
			'permissions.unrestrictedBackgroundChecks' => 'Ukaguzi wa Chinichini Bila Kikomo',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Hufungua mipangilio ya betri ya Android ili kuweka TrackUp kuwa Unrestricted.',
			'permissions.openBatterySettings' => 'Fungua Mipangilio ya Betri',
			'permissions.unrestricted' => 'Bila Kikomo',
			'permissions.lastBackgroundSweep' => 'Ukaguzi wa Mwisho wa Chinichini',
			'permissions.openSystemSettings' => 'Fungua Mipangilio ya Mfumo',
			'permissions.alarmsReminders' => 'Kengele na Vikumbusho',
			'permissions.alarmsRemindersDesc' => 'Huruhusu bidhaa za kipaumbele cha juu kupiga kengele mara moja (huheshimu Saa za Utulivu).',
			'permissions.allowed' => 'Imeruhusiwa',
			'permissions.openAlarmSettings' => 'Fungua Mipangilio ya Kengele',
			'permissions.fullScreenAlarms' => 'Kengele za Skrini Nzima',
			'permissions.fullScreenAlarmsDesc' => 'Huruhusu kengele za kipaumbele cha juu kuonekana kwenye skrini nzima kwenye skrini iliyofungwa na juu ya programu zingine.',
			'permissions.openFullScreenAlarmSettings' => 'Fungua Mipangilio ya Skrini Nzima',
			'about.title' => 'Kuhusu TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Kifuatilia bei cha faragha na open-source kinachofanya kazi 100% kwenye kifaa chako. Hakuna akaunti, matangazo wala ukusanyaji wa data.',
			'about.builtBy' => 'Imetengenezwa na Burhanuddin Bohra',
			'about.version' => 'Toleo',
			'about.diagnosticsDebug' => 'Uchunguzi na Zana za Utatuzi',
			'about.sourceCode' => 'Msimbo Chanzo',
			'about.releasesUpdates' => 'Matoleo na Masasisho',
			'about.releasesSubtitle' => 'Angalia GitHub Releases kwa APK mpya',
			'about.reportBug' => 'Ripoti Hitilafu au Omba Kipengele',
			'about.reportBugSubtitle' => 'Fungua suala kwenye GitHub',
			'about.license' => 'Leseni',
			'about.licenseSubtitle' => 'Leseni ya Apache 2.0',
			'about.openSourceLicenses' => 'Leseni za Open-Source',
			'about.openSourceLicensesSubtitle' => 'Tazama taarifa za vifurushi vya wahusika wengine',
			'about.openLinkError' => 'Imeshindwa kufungua kiungo kwenye kivinjari.',
			'about.checkForUpdates' => 'Tafuta Masasisho',
			'about.checkingForUpdates' => 'Inakagua GitHub Releases...',
			'about.upToDate' => 'Tayari unatumia toleo jipya zaidi.',
			'about.updateCheckFailed' => 'Imeshindikana kukagua masasisho sasa hivi.',
			'productDetails.current' => 'Sasa',
			'productDetails.target' => 'Lengo',
			'productDetails.notSet' => 'Haijawekwa',
			'productDetails.lowest' => ({required Object range}) => 'Chini Zaidi (${range})',
			'productDetails.highest' => ({required Object range}) => 'Juu Zaidi (${range})',
			'productDetails.priceHistory' => 'Historia ya Bei',
			'productDetails.watchLog' => 'Kumbukumbu ya Ufuatiliaji',
			'productDetails.checkNow' => 'Kagua Sasa',
			'productDetails.clearLog' => 'Futa Kumbukumbu',
			'productDetails.watchLogCleared' => 'Kumbukumbu imefutwa.',
			'update.title' => 'Sasisho Linapatikana',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Mambo Mapya',
			'update.noReleaseNotes' => 'Marekebisho ya hitilafu na uboreshaji wa utendaji.',
			'update.updateNow' => 'Sasisha Sasa',
			'update.downloadApk' => 'Pakua APK',
			'update.downloading' => ({required Object percent}) => 'Inapakua APK... ${percent}%',
			'update.verifyingSha256' => 'Inathibitisha SHA-256...',
			'update.startingInstaller' => 'Inafungua kisakinishi cha Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Imehifadhiwa katika ${path}',
			'update.installPermissionNeeded' => 'Ruhusu TrackUp kusakinisha masasisho katika mipangilio ya Android, kisha gusa Sasisha Sasa tena.',
			'update.openSettings' => 'Fungua Mipangilio',
			'update.skipVersion' => 'Ruka toleo hili',
			'update.viewOnGithub' => 'Tazama kwenye GitHub',
			'update.cancelDownload' => 'Ghairi',
			'update.downloadFailed' => ({required Object error}) => 'Usasishaji umeshindwa: ${error}',
			'alarm.title' => 'Kengele ya Kipaumbele',
			'alarm.subtitleDefault' => 'Washa arifa ya kengele (huheshimu Saa za Utulivu)',
			'alarm.subtitlePrice' => 'Kengele bei ikibadilika (huheshimu Saa za Utulivu)',
			'alarm.subtitleVisual' => 'Kengele kwenye mabadiliko makubwa ya picha (huheshimu Saa za Utulivu)',
			'alarm.badge' => 'Kengele',
			'alarm.permissionSnackBar' => 'Ruhusu "Alarms and reminders" kwa TrackUp ili kengele za muhimu zilie kwa uhakika.',
			'visual.pickPrice' => 'Chagua Bei',
			'visual.trackVisual' => 'Fuatilia Mwonekano',
			'visual.badge' => 'Mwonekano',
			'visual.visualWatch' => 'Ufuatiliaji wa picha',
			'visual.fullView' => 'Mwonekano Kamili',
			'visual.cropRegion' => 'Kata Eneo',
			'visual.cropHint' => 'Buruta kisanduku au pembe kuchagua eneo la kufuatilia.',
			'visual.scrollHint' => 'Sogeza hadi sehemu unayotaka kisha piga picha.',
			'visual.capturing' => 'Inanasa...',
			'visual.captureAndTrack' => 'Nasa na Fuatilia',
			'visual.captureFailed' => 'Imeshindikana kupiga picha. Jaribu tena.',
			'visual.confirmTitle' => 'Fuatilia Mabadiliko ya Mwonekano',
			'visual.watchName' => 'Jina',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Kiwango cha Arifa: ${percent}% mabadiliko',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Arifu angalau ${percent}% ya eneo ikibadilika.',
			'visual.thresholdLabel' => 'Kiwango cha Mabadiliko',
			'visual.updateBaseline' => 'Sasisha Msingi',
			'visual.saveVisualWatch' => 'Hifadhi Ufuatiliaji',
			'visual.recaptureArea' => 'Piga tena picha ya ukurasa / eneo',
			'visual.recaptureShort' => 'Piga tena',
			'visual.baseline' => 'Msingi',
			'visual.changedStatus' => ({required Object percent}) => 'Imebadilika · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Hakuna mabadiliko · ${percent}%',
			'visual.modeLabel' => 'Hali',
			'visual.lastDiffLabel' => 'Tofauti ya Mwisho',
			'visual.thresholdMetric' => 'Kiwango',
			'visual.statusLabel' => 'Matokeo',
			'visual.statusChanged' => 'Imebadilika',
			'visual.statusUnchanged' => 'Haijabadilika',
			'visual.diffTab' => 'Tofauti ya Picha',
			'visual.comparisonTitle' => 'Ulinganisho wa Picha',
			'visual.viewOriginal' => 'Asili',
			'visual.viewLatest' => 'Mpya',
			'visual.viewBefore' => 'Awali',
			'visual.viewDiff' => 'Tofauti',
			'visual.noScreenshotYet' => 'Hakuna picha iliyopigwa bado.',
			'visual.noVisualChangeYet' => 'Hakuna mabadiliko ya picha bado.',
			'visual.setAsBaseline' => 'Weka kama Msingi',
			'visual.baselineUpdated' => 'Picha ya msingi imesasishwa.',
			'visual.logChanged' => 'Mabadiliko ya mwonekano yameonekana',
			'visual.logNoChangeSingle' => 'Hakuna mabadiliko ya mwonekano',
			'visual.logNoChangeMany' => ({required Object count}) => 'Hakuna mabadiliko · ukaguzi ${count}',
			'visual.notifBadge' => 'PICHA',
			'visual.notifDetail' => ({required Object percent}) => 'Mabadiliko ya mwonekano (+${percent}%)',
			_ => null,
		};
	}
}
