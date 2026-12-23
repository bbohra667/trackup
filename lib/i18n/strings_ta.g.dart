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
class TranslationsTa extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ta,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ta>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsTa _root = this; // ignore: unused_field

	@override 
	TranslationsTa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ta common = _Translations$common$ta._(_root);
	@override late final _Translations$languagePicker$ta languagePicker = _Translations$languagePicker$ta._(_root);
	@override late final _Translations$onboarding$ta onboarding = _Translations$onboarding$ta._(_root);
	@override late final _Translations$home$ta home = _Translations$home$ta._(_root);
	@override late final _Translations$trackSheet$ta trackSheet = _Translations$trackSheet$ta._(_root);
	@override late final _Translations$settings$ta settings = _Translations$settings$ta._(_root);
	@override late final _Translations$permissions$ta permissions = _Translations$permissions$ta._(_root);
	@override late final _Translations$about$ta about = _Translations$about$ta._(_root);
	@override late final _Translations$productDetails$ta productDetails = _Translations$productDetails$ta._(_root);
	@override late final _Translations$update$ta update = _Translations$update$ta._(_root);
	@override late final _Translations$alarm$ta alarm = _Translations$alarm$ta._(_root);
	@override late final _Translations$visual$ta visual = _Translations$visual$ta._(_root);
}

// Path: common
class _Translations$common$ta extends Translations$common$en {
	_Translations$common$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'ரத்துசெய்';
	@override String get save => 'சேமி';
	@override String get continueLabel => 'தொடர்க';
	@override String get close => 'மூடு';
	@override String get search => 'தேடு';
	@override String get clear => 'அழி';
	@override String get done => 'முடிந்தது';
	@override String get reset => 'மீட்டமை';
	@override String get paste => 'ஒட்டு';
}

// Path: languagePicker
class _Translations$languagePicker$ta extends Translations$languagePicker$en {
	_Translations$languagePicker$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'மொழியைத் தேர்ந்தெடுக்கவும்';
	@override String get searchHint => 'மொழி அல்லது நாட்டைத் தேடு...';
	@override String get defaultBadge => 'இயல்புநிலை';
}

// Path: onboarding
class _Translations$onboarding$ta extends Translations$onboarding$en {
	_Translations$onboarding$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get skip => 'தவிர்';
	@override String get next => 'அடுத்து';
	@override String get getStarted => 'தொடங்கு';
	@override String get languageTitle => 'உங்கள் மொழியைத் தேர்ந்தெடுக்கவும்';
	@override String get languageBody => 'TrackUp-க்கு விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும். ஆங்கிலம் இயல்புநிலையாக உள்ளது; அமைப்புகளில் எப்போது வேண்டுமானாலும் மாற்றலாம்.';
	@override String get chooseLanguage => 'மொழியை மாற்று';
	@override String get privateTitle => 'தனியுரிமையுடன் வடிவமைக்கப்பட்டது';
	@override String get privateBody => 'விலை கண்காணிப்பு, தவறான மாற்றம் கண்டறிதல் மற்றும் விலை வரலாறு அனைத்தும் உங்கள் சாதனத்தில் மட்டுமே இருக்கும் — கணக்குகள் அல்லது சர்வர்கள் இல்லை.';
	@override String get pickerTitle => 'எந்தக் கடையிலும் விலையைத் தட்டவும்';
	@override String get pickerBody => 'நேரடியாக TrackUp-க்குள் உலாவவும், குக்கீ பாப்-அப்களைத் தானாக மூடி, கண்காணிக்க விலையைத் தட்டவும்.';
	@override String get chartsTitle => 'ஸ்மார்ட் வரைபடங்கள் & பாதுகாப்பு';
	@override String get chartsBody => '365 நாள் விலை போக்குகளையும் இலக்குகளையும் பார்க்கவும்; சந்தேகத்திற்கிடமான வீழ்ச்சிகள் அறிவிப்பதற்கு முன் சரிபார்க்கப்படும்.';
	@override String get alertsTitle => 'உடனடி எச்சரிக்கைகள் & அமைதி நேரம்';
	@override String get alertsBody => 'விலை குறையும்போதும் இலக்கை எட்டும்போதும் கையிருப்பு வரும்போதும் உடனடி அறிவிப்பு பெறுங்கள்.';
	@override String get openSourceTitle => '100% ஓப்பன் சோர்ஸ் & வரம்பற்றது';
	@override String get openSourceBody => 'சந்தா இல்லை, கட்டணச் சுவர் இல்லை, விளம்பரம் இல்லை, பொருள் வரம்பு இல்லை. TrackUp-ன் அனைத்து அம்சங்களும் இலவசம்.';
	@override String get notificationsTitle => 'விலை குறைப்பு அறிவிப்புகளை அனுமதிக்கவும்';
	@override String get notificationsBody => 'விலை குறைந்தவுடன் அல்லது இலக்கை எட்டியவுடன் TrackUp உடனடியாக அறிவிக்க அறிவிப்புகளை இயக்கவும்.';
	@override String get allowNotifications => 'அறிவிப்புகளை அனுமதி';
	@override String get notificationsEnabled => 'அறிவிப்புகள் இயக்கப்பட்டன';
	@override String get batteryTitle => 'தடையற்ற பின்னணி சோதனைகள்';
	@override String get batteryBody => 'திட்டமிட்ட விலை சோதனைகள் நம்பகமாக இயங்க Android பேட்டரி மேம்படுத்தலில் TrackUp-ஐ Unrestricted என அமைக்கவும்.';
	@override String get openBatterySettings => 'பேட்டரி அமைப்புகளைத் திற';
	@override String get batteryUnrestricted => 'பேட்டரி Unrestricted';
}

// Path: home
class _Translations$home$ta extends Translations$home$en {
	_Translations$home$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'கோப்புறை காட்சி';
	@override String get listView => 'பட்டியல் காட்சி';
	@override String get sortWatchlist => 'பட்டியலை வரிசைப்படுத்து';
	@override String get notifications => 'அறிவிப்புகள்';
	@override String get settings => 'அமைப்புகள்';
	@override String get search => 'தேடு';
	@override String get clearSelection => 'தேர்வை நீக்கு';
	@override String get backToFolders => 'கோப்புறைகளுக்குத் திரும்பு';
	@override String get selectAll => 'அனைத்தையும் தேர்ந்தெடு';
	@override String get pauseSelected => 'தேர்ந்தெடுத்ததை இடைநிறுத்து';
	@override String get resumeSelected => 'தேர்ந்தெடுத்ததைத் தொடர்';
	@override String get deleteSelected => 'தேர்ந்தெடுத்ததை நீக்கு';
	@override String get totalSaved => 'மொத்த சேமிப்பு';
	@override String get checkAll => 'அனைத்தையும் சரிபார்';
	@override String get tracked => 'கண்காணிக்கப்படும்';
	@override String get priceDrops => 'விலை குறைவு';
	@override String get lastCheck => 'கடைசி சோதனை';
	@override String get filterAll => 'அனைத்தும்';
	@override String get filterActive => 'செயலில்';
	@override String get filterPriceDropped => 'விலை குறைந்தது';
	@override String get filterTargetHit => 'இலக்கு எட்டியது';
	@override String get filterErrors => 'பிழைகள்';
	@override String get filterPaused => 'இடைநிறுத்தப்பட்டது';
	@override String get trackProduct => 'பொருளைக் கண்காணி';
	@override String get trackFirstProduct => 'முதல் பொருளைக் கண்காணி';
	@override String get resetFilters => 'வடிகட்டிகளை மீட்டமை';
	@override String get emptyTitle => 'உங்கள் கண்காணிப்பு பட்டியல் தயார்';
	@override String get emptyBody => 'கடை இணைப்பைச் சேர்த்து, உங்கள் சாதனத்தில் தனிப்பட்ட விலை கண்காணிப்பைத் தொடங்க பக்கத்தில் உள்ள விலையைத் தட்டவும்.';
	@override String get noMatchTitle => 'பொருந்தும் உருப்படிகள் இல்லை';
	@override String get noMatchBody => 'வடிகட்டிகளை மாற்றவும் அல்லது தேர்வை அழிக்கவும்.';
	@override String get checking => 'சரிபார்க்கிறது...';
}

// Path: trackSheet
class _Translations$trackSheet$ta extends Translations$trackSheet$en {
	_Translations$trackSheet$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'பொருளைக் கண்காணி';
	@override String get subtitle => 'பக்கத்தைத் திறந்து விலையைத் தேர்ந்தெடுக்க எந்தக் கடையின் பொருள் இணைப்பையும் உள்ளிடவும் அல்லது ஒட்டவும்.';
	@override String get urlLabel => 'பொருள் URL';
	@override String get pasteFromClipboard => 'கிளிப்போர்டிலிருந்து ஒட்டு';
	@override String get continueLabel => 'தொடர்க';
	@override String get clearUrl => 'URL-ஐ அழி';
	@override String get invalidUrl => 'சரியான http:// அல்லது https:// பொருள் URL-ஐ உள்ளிடவும்';
	@override String get emptyClipboard => 'கிளிப்போர்டில் இணைப்பு எதுவும் இல்லை.';
}

// Path: settings
class _Translations$settings$ta extends Translations$settings$en {
	_Translations$settings$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'அமைப்புகள்';
	@override String get appearance => 'தோற்றம்';
	@override String get theme => 'தீம்';
	@override String get themeSystem => 'கணினி';
	@override String get themeLight => 'ஒளி';
	@override String get themeDark => 'இருள்';
	@override String get dynamicColors => 'டைனமிக் நிறங்கள்';
	@override String get dynamicColorsSubtitle => 'ஆதரிக்கப்படும்போது வால்பேப்பர் நிறத்துடன் பொருத்து';
	@override String get accentTone => 'சிறப்பு நிறம்';
	@override String get language => 'மொழி';
	@override String get displaySize => 'திரை அளவு (DPI)';
	@override String get displaySizeSubtitle => 'முழு செயலி முகப்பின் அளவை மாற்று';
	@override String get trackingNotifications => 'கண்காணிப்பு & அறிவிப்புகள்';
	@override String get checkInterval => 'சோதனை இடைவெளி';
	@override String get defaultCurrency => 'இயல்புநிலை நாணயம்';
	@override String get lastBackgroundSweep => 'கடைசி பின்னணி சோதனை';
	@override String get noSweepYet => 'இன்னும் பின்னணி சோதனை பதிவு செய்யப்படவில்லை';
	@override String get headsUpPriceRises => 'விலை உயர்வுக்கு உடனடி எச்சரிக்கை';
	@override String get headsUpSubtitle => 'முன்னுரிமை பாப்-அப் பேனர்களைக் காட்டு';
	@override String get desktopWebView => 'இயல்புநிலை டெஸ்க்டாப் WebView';
	@override String get desktopWebViewSubtitle => 'டெஸ்க்டாப் Chrome user-agent பயன்படுத்து';
	@override String get adBlocker => 'விளம்பரத் தடுப்பான்';
	@override String get quietHours => 'அமைதி நேரம்';
	@override String get organizationApp => 'அமைப்பு & செயலி';
	@override String get manageTags => 'குறிச்சொற்களை நிர்வகி';
	@override String get backupRestore => 'காப்புப்பிரதி & மீட்டெடுப்பு';
	@override String get recentlyDeleted => 'சமீபத்தில் நீக்கப்பட்டவை';
	@override String get permissions => 'அனுமதிகள்';
	@override String get aboutTrackUp => 'TrackUp பற்றி';
	@override String get autoCheckUpdates => 'புதுப்பிப்புகளைத் தானாகச் சரிபார்';
	@override String get autoCheckUpdatesSubtitle => 'செயலியைத் திறக்கும்போது GitHub Releases ஐச் சரிபார்க்கவும்';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start} முதல் ${end} வரை அனைத்து எச்சரிக்கைகளையும் அமைதிப்படுத்து';
	@override String get quietHoursSheetDesc => 'இந்த நேரத்தில் அனைத்து அறிவிப்புகளையும் உயர் முன்னுரிமை அலாரங்களையும் அமைதிப்படுத்து.';
	@override String get quietHoursStart => 'தொடக்க நேரம்';
	@override String get quietHoursEnd => 'முடிவு நேரம்';
	@override String get saveQuietHours => 'அமைதி நேரத்தை சேமி';
	@override String get quietHoursAllowAlarms => 'உயர் முன்னுரிமை அலாரங்களை அனுமதி';
	@override String get quietHoursAllowAlarmsSubtitle => 'அமைதி நேரத்திலும் முழுத்திரை அலாரங்களை ஒலிக்கச் செய்';
}

// Path: permissions
class _Translations$permissions$ta extends Translations$permissions$en {
	_Translations$permissions$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'அனுமதிகள்';
	@override String get refreshStatus => 'நிலையைப் புதுப்பி';
	@override String get priceDropNotifications => 'விலை குறைப்பு அறிவிப்புகள்';
	@override String get priceDropNotificationsDesc => 'விலை குறையும்போதும் இலக்கை எட்டும்போதும் பேனர்களைக் காட்ட TrackUp-ஐ அனுமதிக்கிறது.';
	@override String get enableNotifications => 'அறிவிப்புகளை இயக்கு';
	@override String get granted => 'அனுமதிக்கப்பட்டது';
	@override String get unrestrictedBackgroundChecks => 'வரம்பற்ற பின்னணி சோதனைகள்';
	@override String get unrestrictedBackgroundChecksDesc => 'TrackUp-ஐ Unrestricted ஆக அமைக்க Android பேட்டரி அமைப்புகளைத் திறக்கிறது.';
	@override String get openBatterySettings => 'பேட்டரி அமைப்புகளைத் திற';
	@override String get unrestricted => 'Unrestricted';
	@override String get lastBackgroundSweep => 'கடைசி பின்னணி சோதனை';
	@override String get openSystemSettings => 'கணினி அமைப்புகளைத் திற';
	@override String get alarmsReminders => 'அலாரங்கள் & நினைவூட்டல்கள்';
	@override String get alarmsRemindersDesc => 'உயர் முன்னுரிமை பொருட்களுக்கு உடனடி அலாரம் இயக்க அனுமதிக்கிறது (அமைதி நேரத்தை மதிக்கும்).';
	@override String get allowed => 'அனுமதிக்கப்பட்டது';
	@override String get openAlarmSettings => 'அலாரம் அமைப்புகளைத் திற';
	@override String get fullScreenAlarms => 'முழுத் திரை அலாரங்கள்';
	@override String get fullScreenAlarmsDesc => 'பூட்டுத் திரையிலும் பிற செயலிகளுக்கு மேலேயும் அதிக முன்னுரிமை அலாரங்களை முழுத் திரையில் காட்ட அனுமதிக்கிறது.';
	@override String get openFullScreenAlarmSettings => 'முழுத் திரை அமைப்புகளைத் திற';
}

// Path: about
class _Translations$about$ta extends Translations$about$en {
	_Translations$about$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp பற்றி';
	@override String get appName => 'TrackUp';
	@override String get description => 'உங்கள் சாதனத்தில் 100% இயங்கும் முழுமையான ஓப்பன் சோர்ஸ், தனிப்பட்ட விலை கண்காணிப்பி. கணக்கு, விளம்பரம், தரவு சேகரிப்பு எதுவும் இல்லை.';
	@override String get builtBy => 'உருவாக்கியவர்: புர்ஹானுதீன் போஹ்ரா';
	@override String get version => 'பதிப்பு';
	@override String get diagnosticsDebug => 'கண்டறிதல் & பிழைத்திருத்த கருவிகள்';
	@override String get sourceCode => 'மூலக் குறியீடு';
	@override String get releasesUpdates => 'வெளியீடுகள் & புதுப்பிப்புகள்';
	@override String get releasesSubtitle => 'புதிய APK-களுக்கு GitHub Releases பார்க்கவும்';
	@override String get reportBug => 'பிழையைப் புகாரளி அல்லது அம்சம் கேள்';
	@override String get reportBugSubtitle => 'GitHub-இல் இஷ்யூ திற';
	@override String get license => 'உரிமம்';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'ஓப்பன்-சோர்ஸ் உரிமங்கள்';
	@override String get openSourceLicensesSubtitle => 'மூன்றாம் தரப்பு தொகுப்பு அறிவிப்புகளைப் பார்';
	@override String get openLinkError => 'உலாவியில் இணைப்பைத் திறக்க முடியவில்லை.';
	@override String get checkForUpdates => 'புதுப்பிப்புகளைச் சரிபார்க்கவும்';
	@override String get checkingForUpdates => 'GitHub Releases சரிபார்க்கப்படுகிறது...';
	@override String get upToDate => 'நீங்கள் ஏற்கனவே சமீபத்திய பதிப்பைப் பயன்படுத்துகிறீர்கள்.';
	@override String get updateCheckFailed => 'இப்போது புதுப்பிப்புகளைச் சரிபார்க்க முடியவில்லை.';
}

// Path: productDetails
class _Translations$productDetails$ta extends Translations$productDetails$en {
	_Translations$productDetails$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get current => 'தற்போது';
	@override String get target => 'இலக்கு';
	@override String get notSet => 'அமைக்கவில்லை';
	@override String lowest({required Object range}) => 'குறைந்தது (${range})';
	@override String highest({required Object range}) => 'அதிகம் (${range})';
	@override String get priceHistory => 'விலை வரலாறு';
	@override String get watchLog => 'கண்காணிப்பு பதிவு';
	@override String get checkNow => 'இப்போது சரிபார்';
	@override String get clearLog => 'பதிவை அழி';
	@override String get watchLogCleared => 'கண்காணிப்பு பதிவு அழிக்கப்பட்டது.';
}

// Path: update
class _Translations$update$ta extends Translations$update$en {
	_Translations$update$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'புதுப்பிப்பு கிடைக்கிறது';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'புதியவை';
	@override String get noReleaseNotes => 'பிழை திருத்தங்கள் மற்றும் செயல்திறன் மேம்பாடுகள்.';
	@override String get updateNow => 'இப்போது புதுப்பிக்கவும்';
	@override String get downloadApk => 'APK பதிவிறக்கவும்';
	@override String downloading({required Object percent}) => 'APK பதிவிறக்கப்படுகிறது... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 சரிபார்ப்புத் தொகை உறுதிப்படுத்தப்படுகிறது...';
	@override String get startingInstaller => 'Android நிறுவி திறக்கப்படுகிறது...';
	@override String savedToDownloads({required Object path}) => '${path} இல் சேமிக்கப்பட்டது';
	@override String get installPermissionNeeded => 'Android அமைப்புகளில் TrackUp புதுப்பிப்புகளை நிறுவ அனுமதி அளித்து, பின்னர் மீண்டும் இப்போது புதுப்பிக்கவும் என்பதைத் தட்டவும்.';
	@override String get openSettings => 'அமைப்புகளைத் திற';
	@override String get skipVersion => 'இந்தப் பதிப்பைத் தவிர்';
	@override String get viewOnGithub => 'GitHub இல் காண்க';
	@override String get cancelDownload => 'ரத்து செய்';
	@override String downloadFailed({required Object error}) => 'புதுப்பிப்பு தோல்வியடைந்தது: ${error}';
}

// Path: alarm
class _Translations$alarm$ta extends Translations$alarm$en {
	_Translations$alarm$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get title => 'உயர் முன்னுரிமை அலாரம்';
	@override String get subtitleDefault => 'அலாரம் எச்சரிக்கையை இயக்கு (அமைதி நேரத்தை மதிக்கும்)';
	@override String get subtitlePrice => 'விலை மாற்றத்தில் அலாரம் (அமைதி நேரத்தை மதிக்கும்)';
	@override String get subtitleVisual => 'பெரிய காட்சி மாற்றத்தில் அலாரம் (அமைதி நேரத்தை மதிக்கும்)';
	@override String get badge => 'அலாரம்';
	@override String get permissionSnackBar => 'முக்கிய அலாரங்கள் சரியாக ஒலிக்க TrackUp-க்கு "Alarms and reminders" அனுமதி வழங்கவும்.';
}

// Path: visual
class _Translations$visual$ta extends Translations$visual$en {
	_Translations$visual$ta._(TranslationsTa root) : this._root = root, super.internal(root);

	final TranslationsTa _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'விலையைத் தேர்';
	@override String get trackVisual => 'காட்சி கண்காணிப்பு';
	@override String get badge => 'காட்சி';
	@override String get visualWatch => 'காட்சி கண்காணிப்பு';
	@override String get fullView => 'முழு பார்வை';
	@override String get cropRegion => 'பகுதி வெட்டு';
	@override String get cropHint => 'கண்காணிக்க வேண்டிய பகுதியைத் தேர்ந்தெடுக்க பெட்டி அல்லது மூலைகளை இழுக்கவும்.';
	@override String get scrollHint => 'கண்காணிக்க வேண்டிய பகுதிக்கு உருட்டி பிடிக்கவும்.';
	@override String get capturing => 'படம் எடுக்கிறது...';
	@override String get captureAndTrack => 'பிடித்து கண்காணி';
	@override String get captureFailed => 'திரைப்பிடிப்பு எடுக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';
	@override String get confirmTitle => 'காட்சி மாற்றங்களைக் கண்காணிக்கவும்';
	@override String get watchName => 'பெயர்';
	@override String alertThresholdTitle({required Object percent}) => 'எச்சரிக்கை வரம்பு: ${percent}% மாற்றம்';
	@override String alertThresholdSubtitle({required Object percent}) => 'குறைந்தது ${percent}% பகுதி மாறும்போது தெரிவிக்கவும்.';
	@override String get thresholdLabel => 'காட்சி மாற்ற வரம்பு';
	@override String get updateBaseline => 'அடிப்படை படத்தைப் புதுப்பி';
	@override String get saveVisualWatch => 'காட்சி கண்காணிப்பைச் சேமி';
	@override String get recaptureArea => 'பக்கம் / பகுதியை மீண்டும் பிடி';
	@override String get recaptureShort => 'மீண்டும் பிடி';
	@override String get baseline => 'அடிப்படை';
	@override String changedStatus({required Object percent}) => 'மாறியது · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'மாற்றமில்லை · ${percent}%';
	@override String get modeLabel => 'முறை';
	@override String get lastDiffLabel => 'கடைசி வேறுபாடு';
	@override String get thresholdMetric => 'வரம்பு';
	@override String get statusLabel => 'நிலை';
	@override String get statusChanged => 'மாறியது';
	@override String get statusUnchanged => 'மாறவில்லை';
	@override String get diffTab => 'காட்சி வேறுபாடு';
	@override String get comparisonTitle => 'காட்சி ஒப்பீடு';
	@override String get viewOriginal => 'மூலம்';
	@override String get viewLatest => 'சமீபத்தியது';
	@override String get viewBefore => 'முன்பு';
	@override String get viewDiff => 'வேறுபாடு';
	@override String get noScreenshotYet => 'திரைப்பிடிப்பு இன்னும் இல்லை.';
	@override String get noVisualChangeYet => 'காட்சி மாற்றம் எதுவும் பதிவாகவில்லை.';
	@override String get setAsBaseline => 'அடிப்படையாக அமை';
	@override String get baselineUpdated => 'அடிப்படை திரைப்பிடிப்பு புதுப்பிக்கப்பட்டது.';
	@override String get logChanged => 'காட்சி மாற்றம் கண்டறியப்பட்டது';
	@override String get logNoChangeSingle => 'காட்சி மாற்றமில்லை';
	@override String logNoChangeMany({required Object count}) => 'காட்சி மாற்றமில்லை · ${count} சோதனைகள்';
	@override String get notifBadge => 'காட்சி';
	@override String notifDetail({required Object percent}) => 'காட்சி மாற்றம் (+${percent}%)';
}

/// The flat map containing all translations for locale <ta>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'ரத்துசெய்',
			'common.save' => 'சேமி',
			'common.continueLabel' => 'தொடர்க',
			'common.close' => 'மூடு',
			'common.search' => 'தேடு',
			'common.clear' => 'அழி',
			'common.done' => 'முடிந்தது',
			'common.reset' => 'மீட்டமை',
			'common.paste' => 'ஒட்டு',
			'languagePicker.title' => 'மொழியைத் தேர்ந்தெடுக்கவும்',
			'languagePicker.searchHint' => 'மொழி அல்லது நாட்டைத் தேடு...',
			'languagePicker.defaultBadge' => 'இயல்புநிலை',
			'onboarding.skip' => 'தவிர்',
			'onboarding.next' => 'அடுத்து',
			'onboarding.getStarted' => 'தொடங்கு',
			'onboarding.languageTitle' => 'உங்கள் மொழியைத் தேர்ந்தெடுக்கவும்',
			'onboarding.languageBody' => 'TrackUp-க்கு விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும். ஆங்கிலம் இயல்புநிலையாக உள்ளது; அமைப்புகளில் எப்போது வேண்டுமானாலும் மாற்றலாம்.',
			'onboarding.chooseLanguage' => 'மொழியை மாற்று',
			'onboarding.privateTitle' => 'தனியுரிமையுடன் வடிவமைக்கப்பட்டது',
			'onboarding.privateBody' => 'விலை கண்காணிப்பு, தவறான மாற்றம் கண்டறிதல் மற்றும் விலை வரலாறு அனைத்தும் உங்கள் சாதனத்தில் மட்டுமே இருக்கும் — கணக்குகள் அல்லது சர்வர்கள் இல்லை.',
			'onboarding.pickerTitle' => 'எந்தக் கடையிலும் விலையைத் தட்டவும்',
			'onboarding.pickerBody' => 'நேரடியாக TrackUp-க்குள் உலாவவும், குக்கீ பாப்-அப்களைத் தானாக மூடி, கண்காணிக்க விலையைத் தட்டவும்.',
			'onboarding.chartsTitle' => 'ஸ்மார்ட் வரைபடங்கள் & பாதுகாப்பு',
			'onboarding.chartsBody' => '365 நாள் விலை போக்குகளையும் இலக்குகளையும் பார்க்கவும்; சந்தேகத்திற்கிடமான வீழ்ச்சிகள் அறிவிப்பதற்கு முன் சரிபார்க்கப்படும்.',
			'onboarding.alertsTitle' => 'உடனடி எச்சரிக்கைகள் & அமைதி நேரம்',
			'onboarding.alertsBody' => 'விலை குறையும்போதும் இலக்கை எட்டும்போதும் கையிருப்பு வரும்போதும் உடனடி அறிவிப்பு பெறுங்கள்.',
			'onboarding.openSourceTitle' => '100% ஓப்பன் சோர்ஸ் & வரம்பற்றது',
			'onboarding.openSourceBody' => 'சந்தா இல்லை, கட்டணச் சுவர் இல்லை, விளம்பரம் இல்லை, பொருள் வரம்பு இல்லை. TrackUp-ன் அனைத்து அம்சங்களும் இலவசம்.',
			'onboarding.notificationsTitle' => 'விலை குறைப்பு அறிவிப்புகளை அனுமதிக்கவும்',
			'onboarding.notificationsBody' => 'விலை குறைந்தவுடன் அல்லது இலக்கை எட்டியவுடன் TrackUp உடனடியாக அறிவிக்க அறிவிப்புகளை இயக்கவும்.',
			'onboarding.allowNotifications' => 'அறிவிப்புகளை அனுமதி',
			'onboarding.notificationsEnabled' => 'அறிவிப்புகள் இயக்கப்பட்டன',
			'onboarding.batteryTitle' => 'தடையற்ற பின்னணி சோதனைகள்',
			'onboarding.batteryBody' => 'திட்டமிட்ட விலை சோதனைகள் நம்பகமாக இயங்க Android பேட்டரி மேம்படுத்தலில் TrackUp-ஐ Unrestricted என அமைக்கவும்.',
			'onboarding.openBatterySettings' => 'பேட்டரி அமைப்புகளைத் திற',
			'onboarding.batteryUnrestricted' => 'பேட்டரி Unrestricted',
			'home.title' => 'TrackUp',
			'home.folderView' => 'கோப்புறை காட்சி',
			'home.listView' => 'பட்டியல் காட்சி',
			'home.sortWatchlist' => 'பட்டியலை வரிசைப்படுத்து',
			'home.notifications' => 'அறிவிப்புகள்',
			'home.settings' => 'அமைப்புகள்',
			'home.search' => 'தேடு',
			'home.clearSelection' => 'தேர்வை நீக்கு',
			'home.backToFolders' => 'கோப்புறைகளுக்குத் திரும்பு',
			'home.selectAll' => 'அனைத்தையும் தேர்ந்தெடு',
			'home.pauseSelected' => 'தேர்ந்தெடுத்ததை இடைநிறுத்து',
			'home.resumeSelected' => 'தேர்ந்தெடுத்ததைத் தொடர்',
			'home.deleteSelected' => 'தேர்ந்தெடுத்ததை நீக்கு',
			'home.totalSaved' => 'மொத்த சேமிப்பு',
			'home.checkAll' => 'அனைத்தையும் சரிபார்',
			'home.tracked' => 'கண்காணிக்கப்படும்',
			'home.priceDrops' => 'விலை குறைவு',
			'home.lastCheck' => 'கடைசி சோதனை',
			'home.filterAll' => 'அனைத்தும்',
			'home.filterActive' => 'செயலில்',
			'home.filterPriceDropped' => 'விலை குறைந்தது',
			'home.filterTargetHit' => 'இலக்கு எட்டியது',
			'home.filterErrors' => 'பிழைகள்',
			'home.filterPaused' => 'இடைநிறுத்தப்பட்டது',
			'home.trackProduct' => 'பொருளைக் கண்காணி',
			'home.trackFirstProduct' => 'முதல் பொருளைக் கண்காணி',
			'home.resetFilters' => 'வடிகட்டிகளை மீட்டமை',
			'home.emptyTitle' => 'உங்கள் கண்காணிப்பு பட்டியல் தயார்',
			'home.emptyBody' => 'கடை இணைப்பைச் சேர்த்து, உங்கள் சாதனத்தில் தனிப்பட்ட விலை கண்காணிப்பைத் தொடங்க பக்கத்தில் உள்ள விலையைத் தட்டவும்.',
			'home.noMatchTitle' => 'பொருந்தும் உருப்படிகள் இல்லை',
			'home.noMatchBody' => 'வடிகட்டிகளை மாற்றவும் அல்லது தேர்வை அழிக்கவும்.',
			'home.checking' => 'சரிபார்க்கிறது...',
			'trackSheet.title' => 'பொருளைக் கண்காணி',
			'trackSheet.subtitle' => 'பக்கத்தைத் திறந்து விலையைத் தேர்ந்தெடுக்க எந்தக் கடையின் பொருள் இணைப்பையும் உள்ளிடவும் அல்லது ஒட்டவும்.',
			'trackSheet.urlLabel' => 'பொருள் URL',
			'trackSheet.pasteFromClipboard' => 'கிளிப்போர்டிலிருந்து ஒட்டு',
			'trackSheet.continueLabel' => 'தொடர்க',
			'trackSheet.clearUrl' => 'URL-ஐ அழி',
			'trackSheet.invalidUrl' => 'சரியான http:// அல்லது https:// பொருள் URL-ஐ உள்ளிடவும்',
			'trackSheet.emptyClipboard' => 'கிளிப்போர்டில் இணைப்பு எதுவும் இல்லை.',
			'settings.title' => 'அமைப்புகள்',
			'settings.appearance' => 'தோற்றம்',
			'settings.theme' => 'தீம்',
			'settings.themeSystem' => 'கணினி',
			'settings.themeLight' => 'ஒளி',
			'settings.themeDark' => 'இருள்',
			'settings.dynamicColors' => 'டைனமிக் நிறங்கள்',
			'settings.dynamicColorsSubtitle' => 'ஆதரிக்கப்படும்போது வால்பேப்பர் நிறத்துடன் பொருத்து',
			'settings.accentTone' => 'சிறப்பு நிறம்',
			'settings.language' => 'மொழி',
			'settings.displaySize' => 'திரை அளவு (DPI)',
			'settings.displaySizeSubtitle' => 'முழு செயலி முகப்பின் அளவை மாற்று',
			'settings.trackingNotifications' => 'கண்காணிப்பு & அறிவிப்புகள்',
			'settings.checkInterval' => 'சோதனை இடைவெளி',
			'settings.defaultCurrency' => 'இயல்புநிலை நாணயம்',
			'settings.lastBackgroundSweep' => 'கடைசி பின்னணி சோதனை',
			'settings.noSweepYet' => 'இன்னும் பின்னணி சோதனை பதிவு செய்யப்படவில்லை',
			'settings.headsUpPriceRises' => 'விலை உயர்வுக்கு உடனடி எச்சரிக்கை',
			'settings.headsUpSubtitle' => 'முன்னுரிமை பாப்-அப் பேனர்களைக் காட்டு',
			'settings.desktopWebView' => 'இயல்புநிலை டெஸ்க்டாப் WebView',
			'settings.desktopWebViewSubtitle' => 'டெஸ்க்டாப் Chrome user-agent பயன்படுத்து',
			'settings.adBlocker' => 'விளம்பரத் தடுப்பான்',
			'settings.quietHours' => 'அமைதி நேரம்',
			'settings.organizationApp' => 'அமைப்பு & செயலி',
			'settings.manageTags' => 'குறிச்சொற்களை நிர்வகி',
			'settings.backupRestore' => 'காப்புப்பிரதி & மீட்டெடுப்பு',
			'settings.recentlyDeleted' => 'சமீபத்தில் நீக்கப்பட்டவை',
			'settings.permissions' => 'அனுமதிகள்',
			'settings.aboutTrackUp' => 'TrackUp பற்றி',
			'settings.autoCheckUpdates' => 'புதுப்பிப்புகளைத் தானாகச் சரிபார்',
			'settings.autoCheckUpdatesSubtitle' => 'செயலியைத் திறக்கும்போது GitHub Releases ஐச் சரிபார்க்கவும்',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start} முதல் ${end} வரை அனைத்து எச்சரிக்கைகளையும் அமைதிப்படுத்து',
			'settings.quietHoursSheetDesc' => 'இந்த நேரத்தில் அனைத்து அறிவிப்புகளையும் உயர் முன்னுரிமை அலாரங்களையும் அமைதிப்படுத்து.',
			'settings.quietHoursStart' => 'தொடக்க நேரம்',
			'settings.quietHoursEnd' => 'முடிவு நேரம்',
			'settings.saveQuietHours' => 'அமைதி நேரத்தை சேமி',
			'settings.quietHoursAllowAlarms' => 'உயர் முன்னுரிமை அலாரங்களை அனுமதி',
			'settings.quietHoursAllowAlarmsSubtitle' => 'அமைதி நேரத்திலும் முழுத்திரை அலாரங்களை ஒலிக்கச் செய்',
			'permissions.title' => 'அனுமதிகள்',
			'permissions.refreshStatus' => 'நிலையைப் புதுப்பி',
			'permissions.priceDropNotifications' => 'விலை குறைப்பு அறிவிப்புகள்',
			'permissions.priceDropNotificationsDesc' => 'விலை குறையும்போதும் இலக்கை எட்டும்போதும் பேனர்களைக் காட்ட TrackUp-ஐ அனுமதிக்கிறது.',
			'permissions.enableNotifications' => 'அறிவிப்புகளை இயக்கு',
			'permissions.granted' => 'அனுமதிக்கப்பட்டது',
			'permissions.unrestrictedBackgroundChecks' => 'வரம்பற்ற பின்னணி சோதனைகள்',
			'permissions.unrestrictedBackgroundChecksDesc' => 'TrackUp-ஐ Unrestricted ஆக அமைக்க Android பேட்டரி அமைப்புகளைத் திறக்கிறது.',
			'permissions.openBatterySettings' => 'பேட்டரி அமைப்புகளைத் திற',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'கடைசி பின்னணி சோதனை',
			'permissions.openSystemSettings' => 'கணினி அமைப்புகளைத் திற',
			'permissions.alarmsReminders' => 'அலாரங்கள் & நினைவூட்டல்கள்',
			'permissions.alarmsRemindersDesc' => 'உயர் முன்னுரிமை பொருட்களுக்கு உடனடி அலாரம் இயக்க அனுமதிக்கிறது (அமைதி நேரத்தை மதிக்கும்).',
			'permissions.allowed' => 'அனுமதிக்கப்பட்டது',
			'permissions.openAlarmSettings' => 'அலாரம் அமைப்புகளைத் திற',
			'permissions.fullScreenAlarms' => 'முழுத் திரை அலாரங்கள்',
			'permissions.fullScreenAlarmsDesc' => 'பூட்டுத் திரையிலும் பிற செயலிகளுக்கு மேலேயும் அதிக முன்னுரிமை அலாரங்களை முழுத் திரையில் காட்ட அனுமதிக்கிறது.',
			'permissions.openFullScreenAlarmSettings' => 'முழுத் திரை அமைப்புகளைத் திற',
			'about.title' => 'TrackUp பற்றி',
			'about.appName' => 'TrackUp',
			'about.description' => 'உங்கள் சாதனத்தில் 100% இயங்கும் முழுமையான ஓப்பன் சோர்ஸ், தனிப்பட்ட விலை கண்காணிப்பி. கணக்கு, விளம்பரம், தரவு சேகரிப்பு எதுவும் இல்லை.',
			'about.builtBy' => 'உருவாக்கியவர்: புர்ஹானுதீன் போஹ்ரா',
			'about.version' => 'பதிப்பு',
			'about.diagnosticsDebug' => 'கண்டறிதல் & பிழைத்திருத்த கருவிகள்',
			'about.sourceCode' => 'மூலக் குறியீடு',
			'about.releasesUpdates' => 'வெளியீடுகள் & புதுப்பிப்புகள்',
			'about.releasesSubtitle' => 'புதிய APK-களுக்கு GitHub Releases பார்க்கவும்',
			'about.reportBug' => 'பிழையைப் புகாரளி அல்லது அம்சம் கேள்',
			'about.reportBugSubtitle' => 'GitHub-இல் இஷ்யூ திற',
			'about.license' => 'உரிமம்',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'ஓப்பன்-சோர்ஸ் உரிமங்கள்',
			'about.openSourceLicensesSubtitle' => 'மூன்றாம் தரப்பு தொகுப்பு அறிவிப்புகளைப் பார்',
			'about.openLinkError' => 'உலாவியில் இணைப்பைத் திறக்க முடியவில்லை.',
			'about.checkForUpdates' => 'புதுப்பிப்புகளைச் சரிபார்க்கவும்',
			'about.checkingForUpdates' => 'GitHub Releases சரிபார்க்கப்படுகிறது...',
			'about.upToDate' => 'நீங்கள் ஏற்கனவே சமீபத்திய பதிப்பைப் பயன்படுத்துகிறீர்கள்.',
			'about.updateCheckFailed' => 'இப்போது புதுப்பிப்புகளைச் சரிபார்க்க முடியவில்லை.',
			'productDetails.current' => 'தற்போது',
			'productDetails.target' => 'இலக்கு',
			'productDetails.notSet' => 'அமைக்கவில்லை',
			'productDetails.lowest' => ({required Object range}) => 'குறைந்தது (${range})',
			'productDetails.highest' => ({required Object range}) => 'அதிகம் (${range})',
			'productDetails.priceHistory' => 'விலை வரலாறு',
			'productDetails.watchLog' => 'கண்காணிப்பு பதிவு',
			'productDetails.checkNow' => 'இப்போது சரிபார்',
			'productDetails.clearLog' => 'பதிவை அழி',
			'productDetails.watchLogCleared' => 'கண்காணிப்பு பதிவு அழிக்கப்பட்டது.',
			'update.title' => 'புதுப்பிப்பு கிடைக்கிறது',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'புதியவை',
			'update.noReleaseNotes' => 'பிழை திருத்தங்கள் மற்றும் செயல்திறன் மேம்பாடுகள்.',
			'update.updateNow' => 'இப்போது புதுப்பிக்கவும்',
			'update.downloadApk' => 'APK பதிவிறக்கவும்',
			'update.downloading' => ({required Object percent}) => 'APK பதிவிறக்கப்படுகிறது... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 சரிபார்ப்புத் தொகை உறுதிப்படுத்தப்படுகிறது...',
			'update.startingInstaller' => 'Android நிறுவி திறக்கப்படுகிறது...',
			'update.savedToDownloads' => ({required Object path}) => '${path} இல் சேமிக்கப்பட்டது',
			'update.installPermissionNeeded' => 'Android அமைப்புகளில் TrackUp புதுப்பிப்புகளை நிறுவ அனுமதி அளித்து, பின்னர் மீண்டும் இப்போது புதுப்பிக்கவும் என்பதைத் தட்டவும்.',
			'update.openSettings' => 'அமைப்புகளைத் திற',
			'update.skipVersion' => 'இந்தப் பதிப்பைத் தவிர்',
			'update.viewOnGithub' => 'GitHub இல் காண்க',
			'update.cancelDownload' => 'ரத்து செய்',
			'update.downloadFailed' => ({required Object error}) => 'புதுப்பிப்பு தோல்வியடைந்தது: ${error}',
			'alarm.title' => 'உயர் முன்னுரிமை அலாரம்',
			'alarm.subtitleDefault' => 'அலாரம் எச்சரிக்கையை இயக்கு (அமைதி நேரத்தை மதிக்கும்)',
			'alarm.subtitlePrice' => 'விலை மாற்றத்தில் அலாரம் (அமைதி நேரத்தை மதிக்கும்)',
			'alarm.subtitleVisual' => 'பெரிய காட்சி மாற்றத்தில் அலாரம் (அமைதி நேரத்தை மதிக்கும்)',
			'alarm.badge' => 'அலாரம்',
			'alarm.permissionSnackBar' => 'முக்கிய அலாரங்கள் சரியாக ஒலிக்க TrackUp-க்கு "Alarms and reminders" அனுமதி வழங்கவும்.',
			'visual.pickPrice' => 'விலையைத் தேர்',
			'visual.trackVisual' => 'காட்சி கண்காணிப்பு',
			'visual.badge' => 'காட்சி',
			'visual.visualWatch' => 'காட்சி கண்காணிப்பு',
			'visual.fullView' => 'முழு பார்வை',
			'visual.cropRegion' => 'பகுதி வெட்டு',
			'visual.cropHint' => 'கண்காணிக்க வேண்டிய பகுதியைத் தேர்ந்தெடுக்க பெட்டி அல்லது மூலைகளை இழுக்கவும்.',
			'visual.scrollHint' => 'கண்காணிக்க வேண்டிய பகுதிக்கு உருட்டி பிடிக்கவும்.',
			'visual.capturing' => 'படம் எடுக்கிறது...',
			'visual.captureAndTrack' => 'பிடித்து கண்காணி',
			'visual.captureFailed' => 'திரைப்பிடிப்பு எடுக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.',
			'visual.confirmTitle' => 'காட்சி மாற்றங்களைக் கண்காணிக்கவும்',
			'visual.watchName' => 'பெயர்',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'எச்சரிக்கை வரம்பு: ${percent}% மாற்றம்',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'குறைந்தது ${percent}% பகுதி மாறும்போது தெரிவிக்கவும்.',
			'visual.thresholdLabel' => 'காட்சி மாற்ற வரம்பு',
			'visual.updateBaseline' => 'அடிப்படை படத்தைப் புதுப்பி',
			'visual.saveVisualWatch' => 'காட்சி கண்காணிப்பைச் சேமி',
			'visual.recaptureArea' => 'பக்கம் / பகுதியை மீண்டும் பிடி',
			'visual.recaptureShort' => 'மீண்டும் பிடி',
			'visual.baseline' => 'அடிப்படை',
			'visual.changedStatus' => ({required Object percent}) => 'மாறியது · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'மாற்றமில்லை · ${percent}%',
			'visual.modeLabel' => 'முறை',
			'visual.lastDiffLabel' => 'கடைசி வேறுபாடு',
			'visual.thresholdMetric' => 'வரம்பு',
			'visual.statusLabel' => 'நிலை',
			'visual.statusChanged' => 'மாறியது',
			'visual.statusUnchanged' => 'மாறவில்லை',
			'visual.diffTab' => 'காட்சி வேறுபாடு',
			'visual.comparisonTitle' => 'காட்சி ஒப்பீடு',
			'visual.viewOriginal' => 'மூலம்',
			'visual.viewLatest' => 'சமீபத்தியது',
			'visual.viewBefore' => 'முன்பு',
			'visual.viewDiff' => 'வேறுபாடு',
			'visual.noScreenshotYet' => 'திரைப்பிடிப்பு இன்னும் இல்லை.',
			'visual.noVisualChangeYet' => 'காட்சி மாற்றம் எதுவும் பதிவாகவில்லை.',
			'visual.setAsBaseline' => 'அடிப்படையாக அமை',
			'visual.baselineUpdated' => 'அடிப்படை திரைப்பிடிப்பு புதுப்பிக்கப்பட்டது.',
			'visual.logChanged' => 'காட்சி மாற்றம் கண்டறியப்பட்டது',
			'visual.logNoChangeSingle' => 'காட்சி மாற்றமில்லை',
			'visual.logNoChangeMany' => ({required Object count}) => 'காட்சி மாற்றமில்லை · ${count} சோதனைகள்',
			'visual.notifBadge' => 'காட்சி',
			'visual.notifDetail' => ({required Object percent}) => 'காட்சி மாற்றம் (+${percent}%)',
			_ => null,
		};
	}
}
