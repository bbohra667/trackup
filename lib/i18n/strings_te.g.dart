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
class TranslationsTe extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTe({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.te,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <te>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsTe _root = this; // ignore: unused_field

	@override 
	TranslationsTe $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTe(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$te common = _Translations$common$te._(_root);
	@override late final _Translations$languagePicker$te languagePicker = _Translations$languagePicker$te._(_root);
	@override late final _Translations$onboarding$te onboarding = _Translations$onboarding$te._(_root);
	@override late final _Translations$home$te home = _Translations$home$te._(_root);
	@override late final _Translations$trackSheet$te trackSheet = _Translations$trackSheet$te._(_root);
	@override late final _Translations$settings$te settings = _Translations$settings$te._(_root);
	@override late final _Translations$permissions$te permissions = _Translations$permissions$te._(_root);
	@override late final _Translations$about$te about = _Translations$about$te._(_root);
	@override late final _Translations$productDetails$te productDetails = _Translations$productDetails$te._(_root);
	@override late final _Translations$update$te update = _Translations$update$te._(_root);
	@override late final _Translations$alarm$te alarm = _Translations$alarm$te._(_root);
	@override late final _Translations$visual$te visual = _Translations$visual$te._(_root);
}

// Path: common
class _Translations$common$te extends Translations$common$en {
	_Translations$common$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'రద్దు';
	@override String get save => 'సేవ్ చేయండి';
	@override String get continueLabel => 'కొనసాగించు';
	@override String get close => 'మూసివేయి';
	@override String get search => 'వెతకండి';
	@override String get clear => 'క్లియర్';
	@override String get done => 'పూర్తయింది';
	@override String get reset => 'రీసెట్';
	@override String get paste => 'పేస్ట్';
}

// Path: languagePicker
class _Translations$languagePicker$te extends Translations$languagePicker$en {
	_Translations$languagePicker$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get title => 'భాషను ఎంచుకోండి';
	@override String get searchHint => 'భాష లేదా ప్రాంతాన్ని వెతకండి...';
	@override String get defaultBadge => 'డిఫాల్ట్';
}

// Path: onboarding
class _Translations$onboarding$te extends Translations$onboarding$en {
	_Translations$onboarding$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get skip => 'దాటవేయి';
	@override String get next => 'తరువాత';
	@override String get getStarted => 'ప్రారంభించండి';
	@override String get languageTitle => 'మీ భాషను ఎంచుకోండి';
	@override String get languageBody => 'TrackUp కోసం మీకు నచ్చిన భాషను ఎంచుకోండి. ఇంగ్లీష్ డిఫాల్ట్‌గా ఉంటుంది మరియు మీరు సెట్టింగ్‌లలో ఎప్పుడైనా మార్చవచ్చు.';
	@override String get chooseLanguage => 'భాష మార్చండి';
	@override String get privateTitle => 'గోప్యతతో రూపొందించబడింది';
	@override String get privateBody => 'ధరల సేకరణ, అసాధారణ మార్పుల గుర్తింపు మరియు ధరల చరిత్ర పూర్తిగా మీ పరికరంలోనే ఉంటాయి — ఖాతాలు లేదా సర్వర్లు లేవు.';
	@override String get pickerTitle => 'ఏ స్టోర్‌లోనైనా ధరపై ట్యాప్ చేయండి';
	@override String get pickerBody => 'నేరుగా TrackUp లోనే బ్రౌజ్ చేసి, కుకీ పాప్-అప్‌లను ఆటోమేటిక్‌గా మూసివేసి, ట్రాక్ చేయడానికి ధరపై ట్యాప్ చేయండి.';
	@override String get chartsTitle => 'స్మార్ట్ చార్ట్‌లు & రక్షణ';
	@override String get chartsBody => '365 రోజుల ధరల పోకడలు మరియు లక్ష్యాలను చూడండి; అనుమానాస్పద తగ్గుదలలు అలర్ట్‌కు ముందే ఆటోమేటిక్‌గా ధృవీకరించబడతాయి.';
	@override String get alertsTitle => 'తక్షణ అలర్ట్‌లు & నిశ్శబ్ద సమయం';
	@override String get alertsBody => 'ధర తగ్గినా, లక్ష్యాన్ని చేరినా లేదా మళ్లీ స్టాక్‌లోకి వచ్చినా వెంటనే నోటిఫికేషన్ పొందండి.';
	@override String get openSourceTitle => '100% ఓపెన్ సోర్స్ & అపరిమితం';
	@override String get openSourceBody => 'సబ్‌స్క్రిప్షన్లు లేవు, పేవాల్స్ లేవు, ప్రకటనలు లేవు మరియు పరిమితులు లేవు. TrackUp లోని ప్రతి ఫీచర్ పూర్తిగా ఉచితం.';
	@override String get notificationsTitle => 'ధర తగ్గుదల అలర్ట్‌లను అనుమతించండి';
	@override String get notificationsBody => 'ధర తగ్గినా లేదా లక్ష్యాన్ని చేరినా TrackUp మిమ్మల్ని వెంటనే అప్రమత్తం చేయడానికి నోటిఫికేషన్‌లను ఆన్ చేయండి.';
	@override String get allowNotifications => 'నోటిఫికేషన్‌లను అనుమతించండి';
	@override String get notificationsEnabled => 'నోటిఫికేషన్‌లు ఆన్‌లో ఉన్నాయి';
	@override String get batteryTitle => 'నియంత్రణ లేని బ్యాక్‌గ్రౌండ్ తనిఖీలు';
	@override String get batteryBody => 'షెడ్యూల్ చేసిన ధర తనిఖీలు నమ్మకంగా జరిగేందుకు Android బ్యాటరీ ఆప్టిమైజేషన్‌లో TrackUp ని Unrestricted గా సెట్ చేయండి.';
	@override String get openBatterySettings => 'బ్యాటరీ సెట్టింగ్‌లు తెరవండి';
	@override String get batteryUnrestricted => 'బ్యాటరీ Unrestricted';
}

// Path: home
class _Translations$home$te extends Translations$home$en {
	_Translations$home$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'ఫోల్డర్ వీక్షణ';
	@override String get listView => 'జాబితా వీక్షణ';
	@override String get sortWatchlist => 'జాబితా క్రమం';
	@override String get notifications => 'నోటిఫికేషన్లు';
	@override String get settings => 'సెట్టింగ్‌లు';
	@override String get search => 'వెతకండి';
	@override String get clearSelection => 'ఎంపికను క్లియర్ చేయండి';
	@override String get backToFolders => 'ఫోల్డర్లకు తిరిగి';
	@override String get selectAll => 'అన్నీ ఎంచుకోండి';
	@override String get pauseSelected => 'ఎంచుకున్నవి ఆపు';
	@override String get resumeSelected => 'ఎంచుకున్నవి కొనసాగించు';
	@override String get deleteSelected => 'ఎంచుకున్నవి తొలగించు';
	@override String get totalSaved => 'మొత్తం ఆదా';
	@override String get checkAll => 'అన్నీ తనిఖీ చేయండి';
	@override String get tracked => 'ట్రాక్ చేసినవి';
	@override String get priceDrops => 'ధర తగ్గినవి';
	@override String get lastCheck => 'చివరి తనిఖీ';
	@override String get filterAll => 'అన్నీ';
	@override String get filterActive => 'సక్రియం';
	@override String get filterPriceDropped => 'ధర తగ్గింది';
	@override String get filterTargetHit => 'లక్ష్యం చేరింది';
	@override String get filterErrors => 'లోపాలు';
	@override String get filterPaused => 'ఆపబడినవి';
	@override String get trackProduct => 'ఉత్పత్తిని ట్రాక్ చేయండి';
	@override String get trackFirstProduct => 'మొదటి ఉత్పత్తిని ట్రాక్ చేయండి';
	@override String get resetFilters => 'ఫిల్టర్లను రీసెట్ చేయండి';
	@override String get emptyTitle => 'మీ వాచ్‌లిస్ట్ సిద్ధంగా ఉంది';
	@override String get emptyBody => 'ఏదైనా స్టోర్ లింక్‌ను జోడించి, మీ పరికరంలో ప్రైవేట్‌గా ధరలను ట్రాక్ చేయడానికి పేజీలోని ధరపై ట్యాప్ చేయండి.';
	@override String get noMatchTitle => 'సరిపోలే అంశాలు లేవు';
	@override String get noMatchBody => 'ఫిల్టర్లను మార్చి చూడండి లేదా మీ ఎంపికను క్లియర్ చేయండి.';
	@override String get checking => 'తనిఖీ చేస్తోంది...';
}

// Path: trackSheet
class _Translations$trackSheet$te extends Translations$trackSheet$en {
	_Translations$trackSheet$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get title => 'ఉత్పత్తిని ట్రాక్ చేయండి';
	@override String get subtitle => 'పేజీని లోడ్ చేసి ధరను ఎంచుకోవడానికి ఏదైనా స్టోర్ ఉత్పత్తి లింక్‌ను నమోదు లేదా పేస్ట్ చేయండి.';
	@override String get urlLabel => 'ఉత్పత్తి URL';
	@override String get pasteFromClipboard => 'క్లిప్‌బోర్డ్ నుండి పేస్ట్';
	@override String get continueLabel => 'కొనసాగించు';
	@override String get clearUrl => 'URL క్లియర్';
	@override String get invalidUrl => 'సరైన http:// లేదా https:// ఉత్పత్తి URL నమోదు చేయండి';
	@override String get emptyClipboard => 'క్లిప్‌బోర్డ్‌లో లింక్ లేదు.';
}

// Path: settings
class _Translations$settings$te extends Translations$settings$en {
	_Translations$settings$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get title => 'సెట్టింగ్‌లు';
	@override String get appearance => 'రూపం';
	@override String get theme => 'థీమ్';
	@override String get themeSystem => 'సిస్టమ్';
	@override String get themeLight => 'లైట్';
	@override String get themeDark => 'డార్క్';
	@override String get dynamicColors => 'డైనమిక్ రంగులు';
	@override String get dynamicColorsSubtitle => 'మద్దతు ఉన్నప్పుడు వాల్‌పేపర్ రంగులతో సరిపోల్చండి';
	@override String get accentTone => 'యాక్సెంట్ రంగు';
	@override String get language => 'భాష';
	@override String get displaySize => 'డిస్‌ప్లే పరిమాణం (DPI)';
	@override String get displaySizeSubtitle => 'మొత్తం యాప్ ఇంటర్‌ఫేస్ పరిమాణాన్ని మార్చండి';
	@override String get trackingNotifications => 'ట్రాకింగ్ & నోటిఫికేషన్లు';
	@override String get checkInterval => 'తనిఖీ వ్యవధి';
	@override String get defaultCurrency => 'డిఫాల్ట్ కరెన్సీ';
	@override String get lastBackgroundSweep => 'చివరి బ్యాక్‌గ్రౌండ్ తనిఖీ';
	@override String get noSweepYet => 'ఇంకా బ్యాక్‌గ్రౌండ్ తనిఖీ నమోదు కాలేదు';
	@override String get headsUpPriceRises => 'ధర పెరిగినప్పుడు హెడ్స్-అప్ అలర్ట్';
	@override String get headsUpSubtitle => 'ప్రాధాన్యత పాప్-అప్ బ్యానర్లు చూపించు';
	@override String get desktopWebView => 'డిఫాల్ట్ డెస్క్‌టాప్ WebView';
	@override String get desktopWebViewSubtitle => 'డెస్క్‌టాప్ Chrome user-agent వాడండి';
	@override String get adBlocker => 'యాడ్ బ్లాకర్';
	@override String get quietHours => 'నిశ్శబ్ద గంటలు';
	@override String get organizationApp => 'నిర్వహణ & యాప్';
	@override String get manageTags => 'ట్యాగ్‌లను నిర్వహించండి';
	@override String get backupRestore => 'బ్యాకప్ & రీస్టోర్';
	@override String get recentlyDeleted => 'ఇటీవల తొలగించినవి';
	@override String get permissions => 'అనుమతులు';
	@override String get aboutTrackUp => 'TrackUp గురించి';
	@override String get autoCheckUpdates => 'అప్‌డేట్‌లను ఆటోమేటిక్‌గా తనిఖీ చేయి';
	@override String get autoCheckUpdatesSubtitle => 'యాప్ తెరిచినప్పుడు GitHub Releases తనిఖీ చేస్తుంది';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start} నుండి ${end} వరకు అన్ని హెచ్చరికలను నిశ్శబ్దం చేయి';
	@override String get quietHoursSheetDesc => 'ఈ సమయంలో అన్ని నోటిఫికేషన్లు మరియు అధిక-ప్రాధాన్యత అలారాలను మ్యూట్ చేయి.';
	@override String get quietHoursStart => 'ప్రారంభ సమయం';
	@override String get quietHoursEnd => 'ముగింపు సమయం';
	@override String get saveQuietHours => 'నిశ్శబ్ద సమయాన్ని సేవ్ చేయి';
	@override String get quietHoursAllowAlarms => 'అధిక-ప్రాధాన్యత అలారాలను అనుమతించు';
	@override String get quietHoursAllowAlarmsSubtitle => 'నిశ్శబ్ద సమయంలో కూడా ఫుల్-స్క్రీన్ అలారాలను మోగించు';
}

// Path: permissions
class _Translations$permissions$te extends Translations$permissions$en {
	_Translations$permissions$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get title => 'అనుమతులు';
	@override String get refreshStatus => 'స్థితిని రిఫ్రెష్ చేయండి';
	@override String get priceDropNotifications => 'ధర తగ్గుదల నోటిఫికేషన్లు';
	@override String get priceDropNotificationsDesc => 'ధర తగ్గినా లేదా లక్ష్యానికి చేరినా బ్యానర్లు చూపించడానికి TrackUp కి అనుమతినిస్తుంది.';
	@override String get enableNotifications => 'నోటిఫికేషన్లను ప్రారంభించండి';
	@override String get granted => 'అనుమతించబడింది';
	@override String get unrestrictedBackgroundChecks => 'నియంత్రణ లేని బ్యాక్‌గ్రౌండ్ తనిఖీలు';
	@override String get unrestrictedBackgroundChecksDesc => 'TrackUp ని Unrestricted గా సెట్ చేయడానికి Android బ్యాటరీ ఆప్టిమైజేషన్‌ను తెరుస్తుంది.';
	@override String get openBatterySettings => 'బ్యాటరీ సెట్టింగ్‌లు తెరవండి';
	@override String get unrestricted => 'Unrestricted';
	@override String get lastBackgroundSweep => 'చివరి బ్యాక్‌గ్రౌండ్ తనిఖీ';
	@override String get openSystemSettings => 'సిస్టమ్ సెట్టింగ్‌లు తెరవండి';
	@override String get alarmsReminders => 'అలారాలు & రిమైండర్లు';
	@override String get alarmsRemindersDesc => 'అధిక-ప్రాధాన్యత వస్తువులకు వెంటనే అలారం మోగించడానికి అనుమతిస్తుంది (నిశ్శబ్ద సమయాన్ని పాటిస్తుంది).';
	@override String get allowed => 'అనుమతించబడింది';
	@override String get openAlarmSettings => 'అలారం సెట్టింగ్‌లు తెరువు';
	@override String get fullScreenAlarms => 'ఫుల్-స్క్రీన్ అలారాలు';
	@override String get fullScreenAlarmsDesc => 'లాక్ స్క్రీన్‌పై మరియు ఇతర యాప్‌ల పైన అధిక ప్రాధాన్యత అలారాలను ఫుల్-స్క్రీన్‌లో చూపడానికి అనుమతిస్తుంది.';
	@override String get openFullScreenAlarmSettings => 'ఫుల్-స్క్రీన్ సెట్టింగ్‌లను తెరవండి';
}

// Path: about
class _Translations$about$te extends Translations$about$en {
	_Translations$about$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp గురించి';
	@override String get appName => 'TrackUp';
	@override String get description => 'మీ పరికరంలోనే 100% పనిచేసే పూర్తిగా ఓపెన్-సోర్స్, ప్రైవేట్ ధర ట్రాకర్. ఖాతా లేదు, ప్రకటనలు లేవు, డేటా సేకరణ లేదు.';
	@override String get builtBy => 'రూపొందించినవారు: బుర్హానుద్దీన్ బోహ్రా';
	@override String get version => 'వెర్షన్';
	@override String get diagnosticsDebug => 'డయాగ్నోస్టిక్స్ & డీబగ్ టూల్స్';
	@override String get sourceCode => 'సోర్స్ కోడ్';
	@override String get releasesUpdates => 'విడుదలలు & అప్‌డేట్‌లు';
	@override String get releasesSubtitle => 'కొత్త APK ల కోసం GitHub Releases చూడండి';
	@override String get reportBug => 'బగ్ నివేదించండి లేదా ఫీచర్ అడగండి';
	@override String get reportBugSubtitle => 'GitHub లో ఇష్యూ తెరవండి';
	@override String get license => 'లైసెన్స్';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'ఓపెన్-సోర్స్ లైసెన్సులు';
	@override String get openSourceLicensesSubtitle => 'మూడవ పక్ష ప్యాకేజీ నోటీసులను చూడండి';
	@override String get openLinkError => 'బ్రౌజర్‌లో లింక్‌ను తెరవలేకపోయాము.';
	@override String get checkForUpdates => 'అప్‌డేట్‌ల కోసం తనిఖీ చేయి';
	@override String get checkingForUpdates => 'GitHub Releases తనిఖీ చేస్తోంది...';
	@override String get upToDate => 'మీరు ఇప్పటికే తాజా వెర్షన్‌ను ఉపయోగిస్తున్నారు.';
	@override String get updateCheckFailed => 'ఇప్పుడు అప్‌డేట్‌లను తనిఖీ చేయడం సాధ్యం కాలేదు.';
}

// Path: productDetails
class _Translations$productDetails$te extends Translations$productDetails$en {
	_Translations$productDetails$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get current => 'ప్రస్తుతం';
	@override String get target => 'లక్ష్యం';
	@override String get notSet => 'సెట్ చేయలేదు';
	@override String lowest({required Object range}) => 'తక్కువ (${range})';
	@override String highest({required Object range}) => 'ఎక్కువ (${range})';
	@override String get priceHistory => 'ధర చరిత్ర';
	@override String get watchLog => 'వాచ్ లాగ్';
	@override String get checkNow => 'ఇప్పుడే తనిఖీ చేయి';
	@override String get clearLog => 'లాగ్ క్లియర్ చేయి';
	@override String get watchLogCleared => 'వాచ్ లాగ్ క్లియర్ చేయబడింది.';
}

// Path: update
class _Translations$update$te extends Translations$update$en {
	_Translations$update$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get title => 'అప్‌డేట్ అందుబాటులో ఉంది';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'కొత్తవి ఏమున్నాయి';
	@override String get noReleaseNotes => 'బగ్ పరిష్కారాలు మరియు పనితీరు మెరుగుదలలు.';
	@override String get updateNow => 'ఇప్పుడే అప్‌డేట్ చేయి';
	@override String get downloadApk => 'APK డౌన్‌లోడ్ చేయి';
	@override String downloading({required Object percent}) => 'APK డౌన్‌లోడ్ అవుతోంది... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 చెక్‌సమ్‌ను ధృవీకరిస్తోంది...';
	@override String get startingInstaller => 'Android ఇన్‌స్టాలర్ తెరుస్తోంది...';
	@override String savedToDownloads({required Object path}) => '${path} లో సేవ్ చేయబడింది';
	@override String get installPermissionNeeded => 'Android సెట్టింగ్‌లలో TrackUp అప్‌డేట్‌లను ఇన్‌స్టాల్ చేయడానికి అనుమతి ఇచ్చి, ఆపై మళ్లీ ఇప్పుడే అప్‌డేట్ చేయి నొక్కండి.';
	@override String get openSettings => 'సెట్టింగ్‌లు తెరువు';
	@override String get skipVersion => 'ఈ వెర్షన్‌ను దాటవేయి';
	@override String get viewOnGithub => 'GitHub లో చూడు';
	@override String get cancelDownload => 'రద్దు చేయి';
	@override String downloadFailed({required Object error}) => 'అప్‌డేట్ విఫలమైంది: ${error}';
}

// Path: alarm
class _Translations$alarm$te extends Translations$alarm$en {
	_Translations$alarm$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get title => 'అధిక ప్రాధాన్యత అలారం';
	@override String get subtitleDefault => 'అలారం హెచ్చరికను మోగించు (నిశ్శబ్ద సమయాన్ని పాటిస్తుంది)';
	@override String get subtitlePrice => 'ధర మారినప్పుడు అలారం (నిశ్శబ్ద సమయాన్ని పాటిస్తుంది)';
	@override String get subtitleVisual => 'పెద్ద దృశ్య మార్పులో అలారం (నిశ్శబ్ద సమయాన్ని పాటిస్తుంది)';
	@override String get badge => 'అలారం';
	@override String get permissionSnackBar => 'అలారాలు సరిగ్గా మోగడానికి TrackUp కోసం "Alarms and reminders" అనుమతించండి.';
}

// Path: visual
class _Translations$visual$te extends Translations$visual$en {
	_Translations$visual$te._(TranslationsTe root) : this._root = root, super.internal(root);

	final TranslationsTe _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'ధర ఎంచుకోండి';
	@override String get trackVisual => 'దృశ్య ట్రాకింగ్';
	@override String get badge => 'దృశ్య';
	@override String get visualWatch => 'దృశ్య వాచ్';
	@override String get fullView => 'పూర్తి వీక్షణ';
	@override String get cropRegion => 'ప్రాంతం క్రాప్ చేయి';
	@override String get cropHint => 'గమనించాల్సిన ప్రాంతాన్ని ఎంచుకోవడానికి బాక్స్ లేదా మూలలను లాగండి.';
	@override String get scrollHint => 'గమనించాల్సిన విభాగానికి స్క్రోల్ చేసి క్యాప్చర్ చేయండి.';
	@override String get capturing => 'క్యాప్చర్ చేస్తోంది...';
	@override String get captureAndTrack => 'క్యాప్చర్ & ట్రాక్';
	@override String get captureFailed => 'స్క్రీన్‌షాట్ తీయడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించండి.';
	@override String get confirmTitle => 'దృశ్య మార్పులను ట్రాక్ చేయండి';
	@override String get watchName => 'పేరు';
	@override String alertThresholdTitle({required Object percent}) => 'అలర్ట్ పరిమితి: ${percent}% మార్పు';
	@override String alertThresholdSubtitle({required Object percent}) => 'కనీసం ${percent}% ప్రాంతం మారినప్పుడు తెలియజేస్తుంది.';
	@override String get thresholdLabel => 'దృశ్య మార్పు పరిమితి';
	@override String get updateBaseline => 'బేస్‌లైన్ అప్‌డేట్ చేయి';
	@override String get saveVisualWatch => 'దృశ్య వాచ్ సేవ్ చేయి';
	@override String get recaptureArea => 'పేజీ / ప్రాంతం మళ్లీ క్యాప్చర్ చేయి';
	@override String get recaptureShort => 'మళ్లీ క్యాప్చర్';
	@override String get baseline => 'బేస్‌లైన్';
	@override String changedStatus({required Object percent}) => 'మారింది · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'మార్పు లేదు · ${percent}%';
	@override String get modeLabel => 'మోడ్';
	@override String get lastDiffLabel => 'చివరి తేడా';
	@override String get thresholdMetric => 'పరిమితి';
	@override String get statusLabel => 'స్థితి';
	@override String get statusChanged => 'మారింది';
	@override String get statusUnchanged => 'మారలేదు';
	@override String get diffTab => 'దృశ్య తేడా';
	@override String get comparisonTitle => 'దృశ్య పోలిక';
	@override String get viewOriginal => 'అసలు';
	@override String get viewLatest => 'తాజా';
	@override String get viewBefore => 'ముందు';
	@override String get viewDiff => 'తేడా';
	@override String get noScreenshotYet => 'ఇంకా స్క్రీన్‌షాట్ తీయబడలేదు.';
	@override String get noVisualChangeYet => 'ఇంకా దృశ్య మార్పు నమోదు కాలేదు.';
	@override String get setAsBaseline => 'బేస్‌లైన్‌గా సెట్ చేయి';
	@override String get baselineUpdated => 'బేస్‌లైన్ స్క్రీన్‌షాట్ అప్‌డేట్ చేయబడింది.';
	@override String get logChanged => 'దృశ్య మార్పు గుర్తించబడింది';
	@override String get logNoChangeSingle => 'దృశ్య మార్పు లేదు';
	@override String logNoChangeMany({required Object count}) => 'దృశ్య మార్పు లేదు · ${count} తనిఖీలు';
	@override String get notifBadge => 'దృశ్య';
	@override String notifDetail({required Object percent}) => 'దృశ్య మార్పు (+${percent}%)';
}

/// The flat map containing all translations for locale <te>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTe {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'రద్దు',
			'common.save' => 'సేవ్ చేయండి',
			'common.continueLabel' => 'కొనసాగించు',
			'common.close' => 'మూసివేయి',
			'common.search' => 'వెతకండి',
			'common.clear' => 'క్లియర్',
			'common.done' => 'పూర్తయింది',
			'common.reset' => 'రీసెట్',
			'common.paste' => 'పేస్ట్',
			'languagePicker.title' => 'భాషను ఎంచుకోండి',
			'languagePicker.searchHint' => 'భాష లేదా ప్రాంతాన్ని వెతకండి...',
			'languagePicker.defaultBadge' => 'డిఫాల్ట్',
			'onboarding.skip' => 'దాటవేయి',
			'onboarding.next' => 'తరువాత',
			'onboarding.getStarted' => 'ప్రారంభించండి',
			'onboarding.languageTitle' => 'మీ భాషను ఎంచుకోండి',
			'onboarding.languageBody' => 'TrackUp కోసం మీకు నచ్చిన భాషను ఎంచుకోండి. ఇంగ్లీష్ డిఫాల్ట్‌గా ఉంటుంది మరియు మీరు సెట్టింగ్‌లలో ఎప్పుడైనా మార్చవచ్చు.',
			'onboarding.chooseLanguage' => 'భాష మార్చండి',
			'onboarding.privateTitle' => 'గోప్యతతో రూపొందించబడింది',
			'onboarding.privateBody' => 'ధరల సేకరణ, అసాధారణ మార్పుల గుర్తింపు మరియు ధరల చరిత్ర పూర్తిగా మీ పరికరంలోనే ఉంటాయి — ఖాతాలు లేదా సర్వర్లు లేవు.',
			'onboarding.pickerTitle' => 'ఏ స్టోర్‌లోనైనా ధరపై ట్యాప్ చేయండి',
			'onboarding.pickerBody' => 'నేరుగా TrackUp లోనే బ్రౌజ్ చేసి, కుకీ పాప్-అప్‌లను ఆటోమేటిక్‌గా మూసివేసి, ట్రాక్ చేయడానికి ధరపై ట్యాప్ చేయండి.',
			'onboarding.chartsTitle' => 'స్మార్ట్ చార్ట్‌లు & రక్షణ',
			'onboarding.chartsBody' => '365 రోజుల ధరల పోకడలు మరియు లక్ష్యాలను చూడండి; అనుమానాస్పద తగ్గుదలలు అలర్ట్‌కు ముందే ఆటోమేటిక్‌గా ధృవీకరించబడతాయి.',
			'onboarding.alertsTitle' => 'తక్షణ అలర్ట్‌లు & నిశ్శబ్ద సమయం',
			'onboarding.alertsBody' => 'ధర తగ్గినా, లక్ష్యాన్ని చేరినా లేదా మళ్లీ స్టాక్‌లోకి వచ్చినా వెంటనే నోటిఫికేషన్ పొందండి.',
			'onboarding.openSourceTitle' => '100% ఓపెన్ సోర్స్ & అపరిమితం',
			'onboarding.openSourceBody' => 'సబ్‌స్క్రిప్షన్లు లేవు, పేవాల్స్ లేవు, ప్రకటనలు లేవు మరియు పరిమితులు లేవు. TrackUp లోని ప్రతి ఫీచర్ పూర్తిగా ఉచితం.',
			'onboarding.notificationsTitle' => 'ధర తగ్గుదల అలర్ట్‌లను అనుమతించండి',
			'onboarding.notificationsBody' => 'ధర తగ్గినా లేదా లక్ష్యాన్ని చేరినా TrackUp మిమ్మల్ని వెంటనే అప్రమత్తం చేయడానికి నోటిఫికేషన్‌లను ఆన్ చేయండి.',
			'onboarding.allowNotifications' => 'నోటిఫికేషన్‌లను అనుమతించండి',
			'onboarding.notificationsEnabled' => 'నోటిఫికేషన్‌లు ఆన్‌లో ఉన్నాయి',
			'onboarding.batteryTitle' => 'నియంత్రణ లేని బ్యాక్‌గ్రౌండ్ తనిఖీలు',
			'onboarding.batteryBody' => 'షెడ్యూల్ చేసిన ధర తనిఖీలు నమ్మకంగా జరిగేందుకు Android బ్యాటరీ ఆప్టిమైజేషన్‌లో TrackUp ని Unrestricted గా సెట్ చేయండి.',
			'onboarding.openBatterySettings' => 'బ్యాటరీ సెట్టింగ్‌లు తెరవండి',
			'onboarding.batteryUnrestricted' => 'బ్యాటరీ Unrestricted',
			'home.title' => 'TrackUp',
			'home.folderView' => 'ఫోల్డర్ వీక్షణ',
			'home.listView' => 'జాబితా వీక్షణ',
			'home.sortWatchlist' => 'జాబితా క్రమం',
			'home.notifications' => 'నోటిఫికేషన్లు',
			'home.settings' => 'సెట్టింగ్‌లు',
			'home.search' => 'వెతకండి',
			'home.clearSelection' => 'ఎంపికను క్లియర్ చేయండి',
			'home.backToFolders' => 'ఫోల్డర్లకు తిరిగి',
			'home.selectAll' => 'అన్నీ ఎంచుకోండి',
			'home.pauseSelected' => 'ఎంచుకున్నవి ఆపు',
			'home.resumeSelected' => 'ఎంచుకున్నవి కొనసాగించు',
			'home.deleteSelected' => 'ఎంచుకున్నవి తొలగించు',
			'home.totalSaved' => 'మొత్తం ఆదా',
			'home.checkAll' => 'అన్నీ తనిఖీ చేయండి',
			'home.tracked' => 'ట్రాక్ చేసినవి',
			'home.priceDrops' => 'ధర తగ్గినవి',
			'home.lastCheck' => 'చివరి తనిఖీ',
			'home.filterAll' => 'అన్నీ',
			'home.filterActive' => 'సక్రియం',
			'home.filterPriceDropped' => 'ధర తగ్గింది',
			'home.filterTargetHit' => 'లక్ష్యం చేరింది',
			'home.filterErrors' => 'లోపాలు',
			'home.filterPaused' => 'ఆపబడినవి',
			'home.trackProduct' => 'ఉత్పత్తిని ట్రాక్ చేయండి',
			'home.trackFirstProduct' => 'మొదటి ఉత్పత్తిని ట్రాక్ చేయండి',
			'home.resetFilters' => 'ఫిల్టర్లను రీసెట్ చేయండి',
			'home.emptyTitle' => 'మీ వాచ్‌లిస్ట్ సిద్ధంగా ఉంది',
			'home.emptyBody' => 'ఏదైనా స్టోర్ లింక్‌ను జోడించి, మీ పరికరంలో ప్రైవేట్‌గా ధరలను ట్రాక్ చేయడానికి పేజీలోని ధరపై ట్యాప్ చేయండి.',
			'home.noMatchTitle' => 'సరిపోలే అంశాలు లేవు',
			'home.noMatchBody' => 'ఫిల్టర్లను మార్చి చూడండి లేదా మీ ఎంపికను క్లియర్ చేయండి.',
			'home.checking' => 'తనిఖీ చేస్తోంది...',
			'trackSheet.title' => 'ఉత్పత్తిని ట్రాక్ చేయండి',
			'trackSheet.subtitle' => 'పేజీని లోడ్ చేసి ధరను ఎంచుకోవడానికి ఏదైనా స్టోర్ ఉత్పత్తి లింక్‌ను నమోదు లేదా పేస్ట్ చేయండి.',
			'trackSheet.urlLabel' => 'ఉత్పత్తి URL',
			'trackSheet.pasteFromClipboard' => 'క్లిప్‌బోర్డ్ నుండి పేస్ట్',
			'trackSheet.continueLabel' => 'కొనసాగించు',
			'trackSheet.clearUrl' => 'URL క్లియర్',
			'trackSheet.invalidUrl' => 'సరైన http:// లేదా https:// ఉత్పత్తి URL నమోదు చేయండి',
			'trackSheet.emptyClipboard' => 'క్లిప్‌బోర్డ్‌లో లింక్ లేదు.',
			'settings.title' => 'సెట్టింగ్‌లు',
			'settings.appearance' => 'రూపం',
			'settings.theme' => 'థీమ్',
			'settings.themeSystem' => 'సిస్టమ్',
			'settings.themeLight' => 'లైట్',
			'settings.themeDark' => 'డార్క్',
			'settings.dynamicColors' => 'డైనమిక్ రంగులు',
			'settings.dynamicColorsSubtitle' => 'మద్దతు ఉన్నప్పుడు వాల్‌పేపర్ రంగులతో సరిపోల్చండి',
			'settings.accentTone' => 'యాక్సెంట్ రంగు',
			'settings.language' => 'భాష',
			'settings.displaySize' => 'డిస్‌ప్లే పరిమాణం (DPI)',
			'settings.displaySizeSubtitle' => 'మొత్తం యాప్ ఇంటర్‌ఫేస్ పరిమాణాన్ని మార్చండి',
			'settings.trackingNotifications' => 'ట్రాకింగ్ & నోటిఫికేషన్లు',
			'settings.checkInterval' => 'తనిఖీ వ్యవధి',
			'settings.defaultCurrency' => 'డిఫాల్ట్ కరెన్సీ',
			'settings.lastBackgroundSweep' => 'చివరి బ్యాక్‌గ్రౌండ్ తనిఖీ',
			'settings.noSweepYet' => 'ఇంకా బ్యాక్‌గ్రౌండ్ తనిఖీ నమోదు కాలేదు',
			'settings.headsUpPriceRises' => 'ధర పెరిగినప్పుడు హెడ్స్-అప్ అలర్ట్',
			'settings.headsUpSubtitle' => 'ప్రాధాన్యత పాప్-అప్ బ్యానర్లు చూపించు',
			'settings.desktopWebView' => 'డిఫాల్ట్ డెస్క్‌టాప్ WebView',
			'settings.desktopWebViewSubtitle' => 'డెస్క్‌టాప్ Chrome user-agent వాడండి',
			'settings.adBlocker' => 'యాడ్ బ్లాకర్',
			'settings.quietHours' => 'నిశ్శబ్ద గంటలు',
			'settings.organizationApp' => 'నిర్వహణ & యాప్',
			'settings.manageTags' => 'ట్యాగ్‌లను నిర్వహించండి',
			'settings.backupRestore' => 'బ్యాకప్ & రీస్టోర్',
			'settings.recentlyDeleted' => 'ఇటీవల తొలగించినవి',
			'settings.permissions' => 'అనుమతులు',
			'settings.aboutTrackUp' => 'TrackUp గురించి',
			'settings.autoCheckUpdates' => 'అప్‌డేట్‌లను ఆటోమేటిక్‌గా తనిఖీ చేయి',
			'settings.autoCheckUpdatesSubtitle' => 'యాప్ తెరిచినప్పుడు GitHub Releases తనిఖీ చేస్తుంది',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start} నుండి ${end} వరకు అన్ని హెచ్చరికలను నిశ్శబ్దం చేయి',
			'settings.quietHoursSheetDesc' => 'ఈ సమయంలో అన్ని నోటిఫికేషన్లు మరియు అధిక-ప్రాధాన్యత అలారాలను మ్యూట్ చేయి.',
			'settings.quietHoursStart' => 'ప్రారంభ సమయం',
			'settings.quietHoursEnd' => 'ముగింపు సమయం',
			'settings.saveQuietHours' => 'నిశ్శబ్ద సమయాన్ని సేవ్ చేయి',
			'settings.quietHoursAllowAlarms' => 'అధిక-ప్రాధాన్యత అలారాలను అనుమతించు',
			'settings.quietHoursAllowAlarmsSubtitle' => 'నిశ్శబ్ద సమయంలో కూడా ఫుల్-స్క్రీన్ అలారాలను మోగించు',
			'permissions.title' => 'అనుమతులు',
			'permissions.refreshStatus' => 'స్థితిని రిఫ్రెష్ చేయండి',
			'permissions.priceDropNotifications' => 'ధర తగ్గుదల నోటిఫికేషన్లు',
			'permissions.priceDropNotificationsDesc' => 'ధర తగ్గినా లేదా లక్ష్యానికి చేరినా బ్యానర్లు చూపించడానికి TrackUp కి అనుమతినిస్తుంది.',
			'permissions.enableNotifications' => 'నోటిఫికేషన్లను ప్రారంభించండి',
			'permissions.granted' => 'అనుమతించబడింది',
			'permissions.unrestrictedBackgroundChecks' => 'నియంత్రణ లేని బ్యాక్‌గ్రౌండ్ తనిఖీలు',
			'permissions.unrestrictedBackgroundChecksDesc' => 'TrackUp ని Unrestricted గా సెట్ చేయడానికి Android బ్యాటరీ ఆప్టిమైజేషన్‌ను తెరుస్తుంది.',
			'permissions.openBatterySettings' => 'బ్యాటరీ సెట్టింగ్‌లు తెరవండి',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'చివరి బ్యాక్‌గ్రౌండ్ తనిఖీ',
			'permissions.openSystemSettings' => 'సిస్టమ్ సెట్టింగ్‌లు తెరవండి',
			'permissions.alarmsReminders' => 'అలారాలు & రిమైండర్లు',
			'permissions.alarmsRemindersDesc' => 'అధిక-ప్రాధాన్యత వస్తువులకు వెంటనే అలారం మోగించడానికి అనుమతిస్తుంది (నిశ్శబ్ద సమయాన్ని పాటిస్తుంది).',
			'permissions.allowed' => 'అనుమతించబడింది',
			'permissions.openAlarmSettings' => 'అలారం సెట్టింగ్‌లు తెరువు',
			'permissions.fullScreenAlarms' => 'ఫుల్-స్క్రీన్ అలారాలు',
			'permissions.fullScreenAlarmsDesc' => 'లాక్ స్క్రీన్‌పై మరియు ఇతర యాప్‌ల పైన అధిక ప్రాధాన్యత అలారాలను ఫుల్-స్క్రీన్‌లో చూపడానికి అనుమతిస్తుంది.',
			'permissions.openFullScreenAlarmSettings' => 'ఫుల్-స్క్రీన్ సెట్టింగ్‌లను తెరవండి',
			'about.title' => 'TrackUp గురించి',
			'about.appName' => 'TrackUp',
			'about.description' => 'మీ పరికరంలోనే 100% పనిచేసే పూర్తిగా ఓపెన్-సోర్స్, ప్రైవేట్ ధర ట్రాకర్. ఖాతా లేదు, ప్రకటనలు లేవు, డేటా సేకరణ లేదు.',
			'about.builtBy' => 'రూపొందించినవారు: బుర్హానుద్దీన్ బోహ్రా',
			'about.version' => 'వెర్షన్',
			'about.diagnosticsDebug' => 'డయాగ్నోస్టిక్స్ & డీబగ్ టూల్స్',
			'about.sourceCode' => 'సోర్స్ కోడ్',
			'about.releasesUpdates' => 'విడుదలలు & అప్‌డేట్‌లు',
			'about.releasesSubtitle' => 'కొత్త APK ల కోసం GitHub Releases చూడండి',
			'about.reportBug' => 'బగ్ నివేదించండి లేదా ఫీచర్ అడగండి',
			'about.reportBugSubtitle' => 'GitHub లో ఇష్యూ తెరవండి',
			'about.license' => 'లైసెన్స్',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'ఓపెన్-సోర్స్ లైసెన్సులు',
			'about.openSourceLicensesSubtitle' => 'మూడవ పక్ష ప్యాకేజీ నోటీసులను చూడండి',
			'about.openLinkError' => 'బ్రౌజర్‌లో లింక్‌ను తెరవలేకపోయాము.',
			'about.checkForUpdates' => 'అప్‌డేట్‌ల కోసం తనిఖీ చేయి',
			'about.checkingForUpdates' => 'GitHub Releases తనిఖీ చేస్తోంది...',
			'about.upToDate' => 'మీరు ఇప్పటికే తాజా వెర్షన్‌ను ఉపయోగిస్తున్నారు.',
			'about.updateCheckFailed' => 'ఇప్పుడు అప్‌డేట్‌లను తనిఖీ చేయడం సాధ్యం కాలేదు.',
			'productDetails.current' => 'ప్రస్తుతం',
			'productDetails.target' => 'లక్ష్యం',
			'productDetails.notSet' => 'సెట్ చేయలేదు',
			'productDetails.lowest' => ({required Object range}) => 'తక్కువ (${range})',
			'productDetails.highest' => ({required Object range}) => 'ఎక్కువ (${range})',
			'productDetails.priceHistory' => 'ధర చరిత్ర',
			'productDetails.watchLog' => 'వాచ్ లాగ్',
			'productDetails.checkNow' => 'ఇప్పుడే తనిఖీ చేయి',
			'productDetails.clearLog' => 'లాగ్ క్లియర్ చేయి',
			'productDetails.watchLogCleared' => 'వాచ్ లాగ్ క్లియర్ చేయబడింది.',
			'update.title' => 'అప్‌డేట్ అందుబాటులో ఉంది',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'కొత్తవి ఏమున్నాయి',
			'update.noReleaseNotes' => 'బగ్ పరిష్కారాలు మరియు పనితీరు మెరుగుదలలు.',
			'update.updateNow' => 'ఇప్పుడే అప్‌డేట్ చేయి',
			'update.downloadApk' => 'APK డౌన్‌లోడ్ చేయి',
			'update.downloading' => ({required Object percent}) => 'APK డౌన్‌లోడ్ అవుతోంది... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 చెక్‌సమ్‌ను ధృవీకరిస్తోంది...',
			'update.startingInstaller' => 'Android ఇన్‌స్టాలర్ తెరుస్తోంది...',
			'update.savedToDownloads' => ({required Object path}) => '${path} లో సేవ్ చేయబడింది',
			'update.installPermissionNeeded' => 'Android సెట్టింగ్‌లలో TrackUp అప్‌డేట్‌లను ఇన్‌స్టాల్ చేయడానికి అనుమతి ఇచ్చి, ఆపై మళ్లీ ఇప్పుడే అప్‌డేట్ చేయి నొక్కండి.',
			'update.openSettings' => 'సెట్టింగ్‌లు తెరువు',
			'update.skipVersion' => 'ఈ వెర్షన్‌ను దాటవేయి',
			'update.viewOnGithub' => 'GitHub లో చూడు',
			'update.cancelDownload' => 'రద్దు చేయి',
			'update.downloadFailed' => ({required Object error}) => 'అప్‌డేట్ విఫలమైంది: ${error}',
			'alarm.title' => 'అధిక ప్రాధాన్యత అలారం',
			'alarm.subtitleDefault' => 'అలారం హెచ్చరికను మోగించు (నిశ్శబ్ద సమయాన్ని పాటిస్తుంది)',
			'alarm.subtitlePrice' => 'ధర మారినప్పుడు అలారం (నిశ్శబ్ద సమయాన్ని పాటిస్తుంది)',
			'alarm.subtitleVisual' => 'పెద్ద దృశ్య మార్పులో అలారం (నిశ్శబ్ద సమయాన్ని పాటిస్తుంది)',
			'alarm.badge' => 'అలారం',
			'alarm.permissionSnackBar' => 'అలారాలు సరిగ్గా మోగడానికి TrackUp కోసం "Alarms and reminders" అనుమతించండి.',
			'visual.pickPrice' => 'ధర ఎంచుకోండి',
			'visual.trackVisual' => 'దృశ్య ట్రాకింగ్',
			'visual.badge' => 'దృశ్య',
			'visual.visualWatch' => 'దృశ్య వాచ్',
			'visual.fullView' => 'పూర్తి వీక్షణ',
			'visual.cropRegion' => 'ప్రాంతం క్రాప్ చేయి',
			'visual.cropHint' => 'గమనించాల్సిన ప్రాంతాన్ని ఎంచుకోవడానికి బాక్స్ లేదా మూలలను లాగండి.',
			'visual.scrollHint' => 'గమనించాల్సిన విభాగానికి స్క్రోల్ చేసి క్యాప్చర్ చేయండి.',
			'visual.capturing' => 'క్యాప్చర్ చేస్తోంది...',
			'visual.captureAndTrack' => 'క్యాప్చర్ & ట్రాక్',
			'visual.captureFailed' => 'స్క్రీన్‌షాట్ తీయడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించండి.',
			'visual.confirmTitle' => 'దృశ్య మార్పులను ట్రాక్ చేయండి',
			'visual.watchName' => 'పేరు',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'అలర్ట్ పరిమితి: ${percent}% మార్పు',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'కనీసం ${percent}% ప్రాంతం మారినప్పుడు తెలియజేస్తుంది.',
			'visual.thresholdLabel' => 'దృశ్య మార్పు పరిమితి',
			'visual.updateBaseline' => 'బేస్‌లైన్ అప్‌డేట్ చేయి',
			'visual.saveVisualWatch' => 'దృశ్య వాచ్ సేవ్ చేయి',
			'visual.recaptureArea' => 'పేజీ / ప్రాంతం మళ్లీ క్యాప్చర్ చేయి',
			'visual.recaptureShort' => 'మళ్లీ క్యాప్చర్',
			'visual.baseline' => 'బేస్‌లైన్',
			'visual.changedStatus' => ({required Object percent}) => 'మారింది · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'మార్పు లేదు · ${percent}%',
			'visual.modeLabel' => 'మోడ్',
			'visual.lastDiffLabel' => 'చివరి తేడా',
			'visual.thresholdMetric' => 'పరిమితి',
			'visual.statusLabel' => 'స్థితి',
			'visual.statusChanged' => 'మారింది',
			'visual.statusUnchanged' => 'మారలేదు',
			'visual.diffTab' => 'దృశ్య తేడా',
			'visual.comparisonTitle' => 'దృశ్య పోలిక',
			'visual.viewOriginal' => 'అసలు',
			'visual.viewLatest' => 'తాజా',
			'visual.viewBefore' => 'ముందు',
			'visual.viewDiff' => 'తేడా',
			'visual.noScreenshotYet' => 'ఇంకా స్క్రీన్‌షాట్ తీయబడలేదు.',
			'visual.noVisualChangeYet' => 'ఇంకా దృశ్య మార్పు నమోదు కాలేదు.',
			'visual.setAsBaseline' => 'బేస్‌లైన్‌గా సెట్ చేయి',
			'visual.baselineUpdated' => 'బేస్‌లైన్ స్క్రీన్‌షాట్ అప్‌డేట్ చేయబడింది.',
			'visual.logChanged' => 'దృశ్య మార్పు గుర్తించబడింది',
			'visual.logNoChangeSingle' => 'దృశ్య మార్పు లేదు',
			'visual.logNoChangeMany' => ({required Object count}) => 'దృశ్య మార్పు లేదు · ${count} తనిఖీలు',
			'visual.notifBadge' => 'దృశ్య',
			'visual.notifDetail' => ({required Object percent}) => 'దృశ్య మార్పు (+${percent}%)',
			_ => null,
		};
	}
}
