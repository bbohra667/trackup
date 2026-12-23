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
class TranslationsGu extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsGu({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.gu,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <gu>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsGu _root = this; // ignore: unused_field

	@override 
	TranslationsGu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsGu(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$gu common = _Translations$common$gu._(_root);
	@override late final _Translations$languagePicker$gu languagePicker = _Translations$languagePicker$gu._(_root);
	@override late final _Translations$onboarding$gu onboarding = _Translations$onboarding$gu._(_root);
	@override late final _Translations$home$gu home = _Translations$home$gu._(_root);
	@override late final _Translations$trackSheet$gu trackSheet = _Translations$trackSheet$gu._(_root);
	@override late final _Translations$settings$gu settings = _Translations$settings$gu._(_root);
	@override late final _Translations$permissions$gu permissions = _Translations$permissions$gu._(_root);
	@override late final _Translations$about$gu about = _Translations$about$gu._(_root);
	@override late final _Translations$productDetails$gu productDetails = _Translations$productDetails$gu._(_root);
	@override late final _Translations$update$gu update = _Translations$update$gu._(_root);
	@override late final _Translations$alarm$gu alarm = _Translations$alarm$gu._(_root);
	@override late final _Translations$visual$gu visual = _Translations$visual$gu._(_root);
}

// Path: common
class _Translations$common$gu extends Translations$common$en {
	_Translations$common$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'રદ કરો';
	@override String get save => 'સાચવો';
	@override String get continueLabel => 'આગળ વધો';
	@override String get close => 'બંધ કરો';
	@override String get search => 'શોધો';
	@override String get clear => 'સાફ કરો';
	@override String get done => 'પૂર્ણ';
	@override String get reset => 'રીસેટ';
	@override String get paste => 'પેસ્ટ કરો';
}

// Path: languagePicker
class _Translations$languagePicker$gu extends Translations$languagePicker$en {
	_Translations$languagePicker$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get title => 'ભાષા પસંદ કરો';
	@override String get searchHint => 'ભાષા અથવા પ્રદેશ શોધો...';
	@override String get defaultBadge => 'ડિફોલ્ટ';
}

// Path: onboarding
class _Translations$onboarding$gu extends Translations$onboarding$en {
	_Translations$onboarding$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get skip => 'છોડો';
	@override String get next => 'આગળ';
	@override String get getStarted => 'શરૂ કરો';
	@override String get languageTitle => 'તમારી ભાષા પસંદ કરો';
	@override String get languageBody => 'TrackUp માટે તમારી પસંદગીની ભાષા પસંદ કરો. અંગ્રેજી ડિફોલ્ટ છે અને તમે સેટિંગ્સમાં ગમે ત્યારે બદલી શકો છો.';
	@override String get chooseLanguage => 'ભાષા બદલો';
	@override String get privateTitle => 'ગોપનીયતા પ્રથમ';
	@override String get privateBody => 'તમામ ભાવ તપાસ, અસામાન્ય ફેરફાર ઓળખ અને ભાવ ઇતિહાસ તમારા ઉપકરણ પર જ રહે છે — કોઈ એકાઉન્ટ કે સર્વર વિના.';
	@override String get pickerTitle => 'કોઈપણ સ્ટોર પર ભાવ ટેપ કરો';
	@override String get pickerBody => 'સીધા TrackUp માં બ્રાઉઝ કરો, કૂકી પોપઅપ આપોઆપ બંધ કરો અને ટ્રેક કરવા ભાવ પર ટેપ કરો.';
	@override String get chartsTitle => 'સ્માર્ટ ચાર્ટ અને ક્વોરેન્ટાઇન સુરક્ષા';
	@override String get chartsBody => '365 દિવસના ભાવ વલણો અને લક્ષ્ય ભાવ જુઓ; શંકાસ્પદ ઘટાડાની સૂચના પહેલા આપોઆપ ચકાસણી થાય છે.';
	@override String get alertsTitle => 'શાંત કલાકો સાથે તાત્કાલિક એલર્ટ';
	@override String get alertsBody => 'ભાવ ઘટે, લક્ષ્ય સુધી પહોંચે અથવા સ્ટોકમાં પાછો આવે ત્યારે તરત સૂચના મેળવો — શાંત કલાકો અને ડીલ કાર્ડ શેરિંગ સાથે.';
	@override String get openSourceTitle => '100% ઓપન સોર્સ અને અમર્યાદિત';
	@override String get openSourceBody => 'કોઈ સબ્સ્ક્રિપ્શન નહીં, કોઈ પેવોલ નહીં, કોઈ જાહેરાત નહીં અને કોઈ મર્યાદા નહીં. બધી સુવિધાઓ સંપૂર્ણ મફત છે.';
	@override String get notificationsTitle => 'ભાવ ઘટાડા એલર્ટની મંજૂરી આપો';
	@override String get notificationsBody => 'નોટિફિકેશન ચાલુ કરો જેથી ભાવ ઘટે અથવા લક્ષ્ય પૂર્ણ થાય ત્યારે TrackUp તમને તરત જણાવી શકે.';
	@override String get allowNotifications => 'નોટિફિકેશન મંજૂર કરો';
	@override String get notificationsEnabled => 'નોટિફિકેશન ચાલુ છે';
	@override String get batteryTitle => 'બેકગ્રાઉન્ડ તપાસ કોઈ અવરોધ વિના';
	@override String get batteryBody => 'Android બેટરી ઓપ્ટિમાઇઝેશનમાં TrackUp ને Unrestricted પર સેટ કરો જેથી નિર્ધારિત ભાવ તપાસ વિશ્વસનીય રીતે ચાલે.';
	@override String get openBatterySettings => 'બેટરી સેટિંગ્સ ખોલો';
	@override String get batteryUnrestricted => 'બેટરી Unrestricted છે';
}

// Path: home
class _Translations$home$gu extends Translations$home$en {
	_Translations$home$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'ફોલ્ડર વ્યૂ';
	@override String get listView => 'લિસ્ટ વ્યૂ';
	@override String get sortWatchlist => 'વોચલિસ્ટ ગોઠવો';
	@override String get notifications => 'સૂચનાઓ';
	@override String get settings => 'સેટિંગ્સ';
	@override String get search => 'શોધો';
	@override String get clearSelection => 'પસંદગી સાફ કરો';
	@override String get backToFolders => 'ફોલ્ડર પર પાછા';
	@override String get selectAll => 'બધું પસંદ કરો';
	@override String get pauseSelected => 'પસંદ કરેલ રોકો';
	@override String get resumeSelected => 'પસંદ કરેલ ફરી શરૂ કરો';
	@override String get deleteSelected => 'પસંદ કરેલ કાઢો';
	@override String get totalSaved => 'કુલ બચત';
	@override String get checkAll => 'બધું તપાસો';
	@override String get tracked => 'ટ્રેક કરેલ';
	@override String get priceDrops => 'ભાવ ઘટાડા';
	@override String get lastCheck => 'છેલ્લી તપાસ';
	@override String get filterAll => 'બધા';
	@override String get filterActive => 'સક્રિય';
	@override String get filterPriceDropped => 'ભાવ ઘટ્યો';
	@override String get filterTargetHit => 'લક્ષ્ય પૂર્ણ';
	@override String get filterErrors => 'ભૂલો';
	@override String get filterPaused => 'થોભાવેલ';
	@override String get trackProduct => 'પ્રોડક્ટ ટ્રેક કરો';
	@override String get trackFirstProduct => 'પ્રથમ પ્રોડક્ટ ટ્રેક કરો';
	@override String get resetFilters => 'ફિલ્ટર રીસેટ કરો';
	@override String get emptyTitle => 'તમારી વોચલિસ્ટ તૈયાર છે';
	@override String get emptyBody => 'કોઈપણ સ્ટોરની લિંક ઉમેરો અને તમારા ઉપકરણ પર ખાનગી ભાવ નિરીક્ષણ શરૂ કરવા પેજ પરના ભાવ પર ટેપ કરો.';
	@override String get noMatchTitle => 'કોઈ મેળ ખાતી વસ્તુ નથી';
	@override String get noMatchBody => 'ફિલ્ટર બદલો અથવા તમારી પસંદગી સાફ કરો.';
	@override String get checking => 'તપાસ થઈ રહી છે...';
}

// Path: trackSheet
class _Translations$trackSheet$gu extends Translations$trackSheet$en {
	_Translations$trackSheet$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get title => 'પ્રોડક્ટ ટ્રેક કરો';
	@override String get subtitle => 'પેજ લોડ કરવા અને ભાવ પસંદ કરવા માટે કોઈપણ સ્ટોર પ્રોડક્ટની લિંક દાખલ કરો અથવા પેસ્ટ કરો.';
	@override String get urlLabel => 'પ્રોડક્ટ URL';
	@override String get pasteFromClipboard => 'ક્લિપબોર્ડથી પેસ્ટ કરો';
	@override String get continueLabel => 'આગળ વધો';
	@override String get clearUrl => 'URL સાફ કરો';
	@override String get invalidUrl => 'માન્ય http:// અથવા https:// પ્રોડક્ટ URL દાખલ કરો';
	@override String get emptyClipboard => 'ક્લિપબોર્ડમાં કોઈ લિંક નથી.';
}

// Path: settings
class _Translations$settings$gu extends Translations$settings$en {
	_Translations$settings$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get title => 'સેટિંગ્સ';
	@override String get appearance => 'દેખાવ';
	@override String get theme => 'થીમ';
	@override String get themeSystem => 'સિસ્ટમ';
	@override String get themeLight => 'લાઇટ';
	@override String get themeDark => 'ડાર્ક';
	@override String get dynamicColors => 'ડાયનેમિક રંગો';
	@override String get dynamicColorsSubtitle => 'સમર્થિત હોય ત્યારે વોલપેપરના રંગો સાથે મેળવો';
	@override String get accentTone => 'એક્સેન્ટ રંગ';
	@override String get language => 'ભાષા';
	@override String get displaySize => 'ડિસ્પ્લે કદ (DPI)';
	@override String get displaySizeSubtitle => 'સંપૂર્ણ એપ ઇન્ટરફેસનું કદ બદલો';
	@override String get trackingNotifications => 'ટ્રેકિંગ અને સૂચનાઓ';
	@override String get checkInterval => 'તપાસ અંતરાલ';
	@override String get defaultCurrency => 'ડિફોલ્ટ ચલણ';
	@override String get lastBackgroundSweep => 'છેલ્લી બેકગ્રાઉન્ડ તપાસ';
	@override String get noSweepYet => 'હજુ સુધી કોઈ બેકગ્રાઉન્ડ તપાસ નોંધાઈ નથી';
	@override String get headsUpPriceRises => 'ભાવ વધારા માટે હેડ્સ-અપ એલર્ટ';
	@override String get headsUpSubtitle => 'પ્રાથમિકતા પોપ-અપ બેનર બતાવો';
	@override String get desktopWebView => 'ડિફોલ્ટ ડેસ્કટોપ WebView';
	@override String get desktopWebViewSubtitle => 'ડેસ્કટોપ Chrome યુઝર-એજન્ટ વાપરો';
	@override String get adBlocker => 'એડ બ્લોકર';
	@override String get quietHours => 'શાંત કલાકો';
	@override String get organizationApp => 'વ્યવસ્થા અને એપ';
	@override String get manageTags => 'ટેગ્સ મેનેજ કરો';
	@override String get backupRestore => 'બેકઅપ અને રિસ્ટોર';
	@override String get recentlyDeleted => 'તાજેતરમાં કાઢી નાખેલ';
	@override String get permissions => 'પરવાનગીઓ';
	@override String get aboutTrackUp => 'TrackUp વિશે';
	@override String get autoCheckUpdates => 'આપમેળે અપડેટ્સ તપાસો';
	@override String get autoCheckUpdatesSubtitle => 'એપ ખોલતી વખતે GitHub Releases તપાસો';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start} થી ${end} સુધી બધી ચેતવણીઓ શાંત કરો';
	@override String get quietHoursSheetDesc => 'આ સમયગાળા દરમિયાન બધી સૂચનાઓ અને ઉચ્ચ-પ્રાથમિકતા એલાર્મ બંધ કરો.';
	@override String get quietHoursStart => 'શરૂઆતનો સમય';
	@override String get quietHoursEnd => 'અંતનો સમય';
	@override String get saveQuietHours => 'શાંત કલાકો સાચવો';
	@override String get quietHoursAllowAlarms => 'ઉચ્ચ-પ્રાથમિકતા એલાર્મને મંજૂરી આપો';
	@override String get quietHoursAllowAlarmsSubtitle => 'શાંત કલાકો દરમિયાન પણ ફુલ-સ્ક્રીન એલાર્મ વગાડો';
}

// Path: permissions
class _Translations$permissions$gu extends Translations$permissions$en {
	_Translations$permissions$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get title => 'પરવાનગીઓ';
	@override String get refreshStatus => 'સ્થિતિ તાજી કરો';
	@override String get priceDropNotifications => 'ભાવ ઘટાડા સૂચનાઓ';
	@override String get priceDropNotificationsDesc => 'જ્યારે ભાવ ઘટે અથવા લક્ષ્ય સુધી પહોંચે ત્યારે TrackUp ને પોપ-અપ બેનર બતાવવાની મંજૂરી આપે છે.';
	@override String get enableNotifications => 'સૂચનાઓ ચાલુ કરો';
	@override String get granted => 'મંજૂર';
	@override String get unrestrictedBackgroundChecks => 'અનિયંત્રિત બેકગ્રાઉન્ડ તપાસ';
	@override String get unrestrictedBackgroundChecksDesc => 'Android બેટરી ઓપ્ટિમાઇઝેશન સેટિંગ્સ ખોલે છે જેથી તમે TrackUp ને Unrestricted કરી શકો.';
	@override String get openBatterySettings => 'બેટરી સેટિંગ્સ ખોલો';
	@override String get unrestricted => 'Unrestricted';
	@override String get lastBackgroundSweep => 'છેલ્લી બેકગ્રાઉન્ડ તપાસ';
	@override String get openSystemSettings => 'સિસ્ટમ સેટિંગ્સ ખોલો';
	@override String get alarmsReminders => 'અલાર્મ અને રિમાઇન્ડર્સ';
	@override String get alarmsRemindersDesc => 'ઉચ્ચ-પ્રાથમિકતા વસ્તુઓને તરત એલાર્મ ચેતવણી આપવાની મંજૂરી આપે છે (શાંત કલાકોનું પાલન કરે છે).';
	@override String get allowed => 'મંજૂર';
	@override String get openAlarmSettings => 'અલાર્મ સેટિંગ્સ ખોલો';
	@override String get fullScreenAlarms => 'ફુલ-સ્ક્રીન એલાર્મ';
	@override String get fullScreenAlarmsDesc => 'લૉક સ્ક્રીન પર અને અન્ય એપ્સની ઉપર ઉચ્ચ-અગ્રતા એલાર્મ ફુલ-સ્ક્રીનમાં બતાવવાની મંજૂરી આપે છે.';
	@override String get openFullScreenAlarmSettings => 'ફુલ-સ્ક્રીન સેટિંગ્સ ખોલો';
}

// Path: about
class _Translations$about$gu extends Translations$about$en {
	_Translations$about$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp વિશે';
	@override String get appName => 'TrackUp';
	@override String get description => 'સંપૂર્ણપણે ઓપન-સોર્સ, ખાનગી ભાવ ટ્રેકર જે 100% તમારા ઉપકરણ પર ચાલે છે. કોઈ એકાઉન્ટ નહીં, કોઈ જાહેરાત નહીં અને કોઈ ડેટા સંગ્રહ નહીં.';
	@override String get builtBy => 'નિર્માતા: બુરહાનુદ્દીન બોહરા';
	@override String get version => 'સંસ્કરણ';
	@override String get diagnosticsDebug => 'ડાયગ્નોસ્ટિક્સ અને ડિબગ ટૂલ્સ';
	@override String get sourceCode => 'સોર્સ કોડ';
	@override String get releasesUpdates => 'રિલીઝ અને અપડેટ્સ';
	@override String get releasesSubtitle => 'નવી APK માટે GitHub Releases જુઓ';
	@override String get reportBug => 'બગ જાણ કરો અથવા ફીચર સૂચવો';
	@override String get reportBugSubtitle => 'GitHub પર ઇશ્યૂ ખોલો';
	@override String get license => 'લાઇસન્સ';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'ઓપન-સોર્સ લાઇસન્સ';
	@override String get openSourceLicensesSubtitle => 'થર્ડ-પાર્ટી પેકેજ નોટિસ જુઓ';
	@override String get openLinkError => 'બ્રાઉઝરમાં લિંક ખોલી શકાઈ નહીં.';
	@override String get checkForUpdates => 'અપડેટ્સ તપાસો';
	@override String get checkingForUpdates => 'GitHub Releases તપાસી રહ્યું છે...';
	@override String get upToDate => 'તમે પહેલેથી જ નવીનતમ આવૃત્તિ વાપરી રહ્યા છો.';
	@override String get updateCheckFailed => 'હાલમાં અપડેટ્સ તપાસી શકાયા નથી.';
}

// Path: productDetails
class _Translations$productDetails$gu extends Translations$productDetails$en {
	_Translations$productDetails$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get current => 'વર્તમાન';
	@override String get target => 'લક્ષ્ય';
	@override String get notSet => 'સેટ નથી';
	@override String lowest({required Object range}) => 'સૌથી ઓછો (${range})';
	@override String highest({required Object range}) => 'સૌથી વધુ (${range})';
	@override String get priceHistory => 'ભાવ ઇતિહાસ';
	@override String get watchLog => 'વોચ લોગ';
	@override String get checkNow => 'હમણાં તપાસો';
	@override String get clearLog => 'લોગ સાફ કરો';
	@override String get watchLogCleared => 'વોચ લોગ સાફ થઈ ગયો.';
}

// Path: update
class _Translations$update$gu extends Translations$update$en {
	_Translations$update$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get title => 'નવું અપડેટ ઉપલબ્ધ છે';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'નવું શું છે';
	@override String get noReleaseNotes => 'બગ ફિક્સ અને પ્રદર્શનમાં સુધારા.';
	@override String get updateNow => 'હમણાં અપડેટ કરો';
	@override String get downloadApk => 'APK ડાઉનલોડ કરો';
	@override String downloading({required Object percent}) => 'APK ડાઉનલોડ થઈ રહ્યું છે... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 ચેકસમ ચકાસી રહ્યું છે...';
	@override String get startingInstaller => 'Android ઇન્સ્ટોલર ખોલી રહ્યું છે...';
	@override String savedToDownloads({required Object path}) => '${path} માં સાચવેલ છે';
	@override String get installPermissionNeeded => 'Android સેટિંગ્સમાં TrackUp ને અપડેટ્સ ઇન્સ્ટોલ કરવાની મંજૂરી આપો, પછી ફરીથી હમણાં અપડેટ કરો પર ટૅપ કરો.';
	@override String get openSettings => 'સેટિંગ્સ ખોલો';
	@override String get skipVersion => 'આ આવૃત્તિ છોડી દો';
	@override String get viewOnGithub => 'GitHub પર જુઓ';
	@override String get cancelDownload => 'રદ કરો';
	@override String downloadFailed({required Object error}) => 'અપડેટ નિષ્ફળ ગયું: ${error}';
}

// Path: alarm
class _Translations$alarm$gu extends Translations$alarm$en {
	_Translations$alarm$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get title => 'ઉચ્ચ-પ્રાથમિકતા અલાર્મ';
	@override String get subtitleDefault => 'એલાર્મ ચેતવણી ચાલુ કરો (શાંત કલાકોનું પાલન કરે છે)';
	@override String get subtitlePrice => 'કિંમતમાં ફેરફાર પર એલાર્મ (શાંત કલાકોનું પાલન કરે છે)';
	@override String get subtitleVisual => 'મોટા દૃશ્ય ફેરફાર પર એલાર્મ (શાંત કલાકોનું પાલન કરે છે)';
	@override String get badge => 'અલાર્મ';
	@override String get permissionSnackBar => 'ઉચ્ચ-પ્રાથમિકતા અલાર્મ વિશ્વસનીય રીતે વાગે તે માટે TrackUp માટે "Alarms and reminders" મંજૂર કરો.';
}

// Path: visual
class _Translations$visual$gu extends Translations$visual$en {
	_Translations$visual$gu._(TranslationsGu root) : this._root = root, super.internal(root);

	final TranslationsGu _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'ભાવ પસંદ કરો';
	@override String get trackVisual => 'વિઝ્યુઅલ ટ્રેક કરો';
	@override String get badge => 'વિઝ્યુઅલ';
	@override String get visualWatch => 'વિઝ્યુઅલ વોચ';
	@override String get fullView => 'સંપૂર્ણ દૃશ્ય';
	@override String get cropRegion => 'વિસ્તાર પસંદ કરો';
	@override String get cropHint => 'જોવા માટેનો વિસ્તાર નક્કી કરવા બોક્સ અથવા ખૂણા ખેંચો.';
	@override String get scrollHint => 'જે ભાગ મોનિટર કરવો છે ત્યાં સ્ક્રોલ કરી કેપ્ચર કરો.';
	@override String get capturing => 'કેપ્ચર થઈ રહ્યું છે...';
	@override String get captureAndTrack => 'કેપ્ચર અને ટ્રેક';
	@override String get captureFailed => 'સ્ક્રીનશોટ લઈ શકાયો નહીં. ફરી પ્રયાસ કરો.';
	@override String get confirmTitle => 'વિઝ્યુઅલ ફેરફારો ટ્રેક કરો';
	@override String get watchName => 'નામ';
	@override String alertThresholdTitle({required Object percent}) => 'ચેતવણી મર્યાદા: ${percent}% વિઝ્યુઅલ ફેરફાર';
	@override String alertThresholdSubtitle({required Object percent}) => 'ઓછામાં ઓછો ${percent}% વિસ્તાર બદલાય ત્યારે જાણ કરો.';
	@override String get thresholdLabel => 'વિઝ્યુઅલ ફેરફાર મર્યાદા';
	@override String get updateBaseline => 'બેઝલાઇન અપડેટ કરો';
	@override String get saveVisualWatch => 'વિઝ્યુઅલ વોચ સાચવો';
	@override String get recaptureArea => 'પૃષ્ઠ / વિસ્તાર ફરી કેપ્ચર કરો';
	@override String get recaptureShort => 'ફરી કેપ્ચર';
	@override String get baseline => 'બેઝલાઇન';
	@override String changedStatus({required Object percent}) => 'બદલાયેલ · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'ફેરફાર નથી · ${percent}%';
	@override String get modeLabel => 'મોડ';
	@override String get lastDiffLabel => 'છેલ્લો તફાવત';
	@override String get thresholdMetric => 'મર્યાદા';
	@override String get statusLabel => 'સ્થિતિ';
	@override String get statusChanged => 'બદલાયેલ';
	@override String get statusUnchanged => 'યથાવત';
	@override String get diffTab => 'વિઝ્યુઅલ તફાવત';
	@override String get comparisonTitle => 'વિઝ્યુઅલ સરખામણી';
	@override String get viewOriginal => 'મૂળ';
	@override String get viewLatest => 'નવીનતમ';
	@override String get viewBefore => 'પહેલાં';
	@override String get viewDiff => 'તફાવત';
	@override String get noScreenshotYet => 'હજી સુધી કોઈ સ્ક્રીનશોટ લેવાયો નથી.';
	@override String get noVisualChangeYet => 'હજી સુધી કોઈ વિઝ્યુઅલ ફેરફાર નોંધાયો નથી.';
	@override String get setAsBaseline => 'બેઝલાઇન તરીકે સેટ કરો';
	@override String get baselineUpdated => 'બેઝલાઇન સ્ક્રીનશોટ અપડેટ થયો.';
	@override String get logChanged => 'વિઝ્યુઅલ ફેરફાર મળ્યો';
	@override String get logNoChangeSingle => 'કોઈ વિઝ્યુઅલ ફેરફાર નથી';
	@override String logNoChangeMany({required Object count}) => 'કોઈ વિઝ્યુઅલ ફેરફાર નથી · ${count} તપાસ';
	@override String get notifBadge => 'વિઝ્યુઅલ';
	@override String notifDetail({required Object percent}) => 'વિઝ્યુઅલ ફેરફાર (+${percent}%)';
}

/// The flat map containing all translations for locale <gu>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsGu {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'રદ કરો',
			'common.save' => 'સાચવો',
			'common.continueLabel' => 'આગળ વધો',
			'common.close' => 'બંધ કરો',
			'common.search' => 'શોધો',
			'common.clear' => 'સાફ કરો',
			'common.done' => 'પૂર્ણ',
			'common.reset' => 'રીસેટ',
			'common.paste' => 'પેસ્ટ કરો',
			'languagePicker.title' => 'ભાષા પસંદ કરો',
			'languagePicker.searchHint' => 'ભાષા અથવા પ્રદેશ શોધો...',
			'languagePicker.defaultBadge' => 'ડિફોલ્ટ',
			'onboarding.skip' => 'છોડો',
			'onboarding.next' => 'આગળ',
			'onboarding.getStarted' => 'શરૂ કરો',
			'onboarding.languageTitle' => 'તમારી ભાષા પસંદ કરો',
			'onboarding.languageBody' => 'TrackUp માટે તમારી પસંદગીની ભાષા પસંદ કરો. અંગ્રેજી ડિફોલ્ટ છે અને તમે સેટિંગ્સમાં ગમે ત્યારે બદલી શકો છો.',
			'onboarding.chooseLanguage' => 'ભાષા બદલો',
			'onboarding.privateTitle' => 'ગોપનીયતા પ્રથમ',
			'onboarding.privateBody' => 'તમામ ભાવ તપાસ, અસામાન્ય ફેરફાર ઓળખ અને ભાવ ઇતિહાસ તમારા ઉપકરણ પર જ રહે છે — કોઈ એકાઉન્ટ કે સર્વર વિના.',
			'onboarding.pickerTitle' => 'કોઈપણ સ્ટોર પર ભાવ ટેપ કરો',
			'onboarding.pickerBody' => 'સીધા TrackUp માં બ્રાઉઝ કરો, કૂકી પોપઅપ આપોઆપ બંધ કરો અને ટ્રેક કરવા ભાવ પર ટેપ કરો.',
			'onboarding.chartsTitle' => 'સ્માર્ટ ચાર્ટ અને ક્વોરેન્ટાઇન સુરક્ષા',
			'onboarding.chartsBody' => '365 દિવસના ભાવ વલણો અને લક્ષ્ય ભાવ જુઓ; શંકાસ્પદ ઘટાડાની સૂચના પહેલા આપોઆપ ચકાસણી થાય છે.',
			'onboarding.alertsTitle' => 'શાંત કલાકો સાથે તાત્કાલિક એલર્ટ',
			'onboarding.alertsBody' => 'ભાવ ઘટે, લક્ષ્ય સુધી પહોંચે અથવા સ્ટોકમાં પાછો આવે ત્યારે તરત સૂચના મેળવો — શાંત કલાકો અને ડીલ કાર્ડ શેરિંગ સાથે.',
			'onboarding.openSourceTitle' => '100% ઓપન સોર્સ અને અમર્યાદિત',
			'onboarding.openSourceBody' => 'કોઈ સબ્સ્ક્રિપ્શન નહીં, કોઈ પેવોલ નહીં, કોઈ જાહેરાત નહીં અને કોઈ મર્યાદા નહીં. બધી સુવિધાઓ સંપૂર્ણ મફત છે.',
			'onboarding.notificationsTitle' => 'ભાવ ઘટાડા એલર્ટની મંજૂરી આપો',
			'onboarding.notificationsBody' => 'નોટિફિકેશન ચાલુ કરો જેથી ભાવ ઘટે અથવા લક્ષ્ય પૂર્ણ થાય ત્યારે TrackUp તમને તરત જણાવી શકે.',
			'onboarding.allowNotifications' => 'નોટિફિકેશન મંજૂર કરો',
			'onboarding.notificationsEnabled' => 'નોટિફિકેશન ચાલુ છે',
			'onboarding.batteryTitle' => 'બેકગ્રાઉન્ડ તપાસ કોઈ અવરોધ વિના',
			'onboarding.batteryBody' => 'Android બેટરી ઓપ્ટિમાઇઝેશનમાં TrackUp ને Unrestricted પર સેટ કરો જેથી નિર્ધારિત ભાવ તપાસ વિશ્વસનીય રીતે ચાલે.',
			'onboarding.openBatterySettings' => 'બેટરી સેટિંગ્સ ખોલો',
			'onboarding.batteryUnrestricted' => 'બેટરી Unrestricted છે',
			'home.title' => 'TrackUp',
			'home.folderView' => 'ફોલ્ડર વ્યૂ',
			'home.listView' => 'લિસ્ટ વ્યૂ',
			'home.sortWatchlist' => 'વોચલિસ્ટ ગોઠવો',
			'home.notifications' => 'સૂચનાઓ',
			'home.settings' => 'સેટિંગ્સ',
			'home.search' => 'શોધો',
			'home.clearSelection' => 'પસંદગી સાફ કરો',
			'home.backToFolders' => 'ફોલ્ડર પર પાછા',
			'home.selectAll' => 'બધું પસંદ કરો',
			'home.pauseSelected' => 'પસંદ કરેલ રોકો',
			'home.resumeSelected' => 'પસંદ કરેલ ફરી શરૂ કરો',
			'home.deleteSelected' => 'પસંદ કરેલ કાઢો',
			'home.totalSaved' => 'કુલ બચત',
			'home.checkAll' => 'બધું તપાસો',
			'home.tracked' => 'ટ્રેક કરેલ',
			'home.priceDrops' => 'ભાવ ઘટાડા',
			'home.lastCheck' => 'છેલ્લી તપાસ',
			'home.filterAll' => 'બધા',
			'home.filterActive' => 'સક્રિય',
			'home.filterPriceDropped' => 'ભાવ ઘટ્યો',
			'home.filterTargetHit' => 'લક્ષ્ય પૂર્ણ',
			'home.filterErrors' => 'ભૂલો',
			'home.filterPaused' => 'થોભાવેલ',
			'home.trackProduct' => 'પ્રોડક્ટ ટ્રેક કરો',
			'home.trackFirstProduct' => 'પ્રથમ પ્રોડક્ટ ટ્રેક કરો',
			'home.resetFilters' => 'ફિલ્ટર રીસેટ કરો',
			'home.emptyTitle' => 'તમારી વોચલિસ્ટ તૈયાર છે',
			'home.emptyBody' => 'કોઈપણ સ્ટોરની લિંક ઉમેરો અને તમારા ઉપકરણ પર ખાનગી ભાવ નિરીક્ષણ શરૂ કરવા પેજ પરના ભાવ પર ટેપ કરો.',
			'home.noMatchTitle' => 'કોઈ મેળ ખાતી વસ્તુ નથી',
			'home.noMatchBody' => 'ફિલ્ટર બદલો અથવા તમારી પસંદગી સાફ કરો.',
			'home.checking' => 'તપાસ થઈ રહી છે...',
			'trackSheet.title' => 'પ્રોડક્ટ ટ્રેક કરો',
			'trackSheet.subtitle' => 'પેજ લોડ કરવા અને ભાવ પસંદ કરવા માટે કોઈપણ સ્ટોર પ્રોડક્ટની લિંક દાખલ કરો અથવા પેસ્ટ કરો.',
			'trackSheet.urlLabel' => 'પ્રોડક્ટ URL',
			'trackSheet.pasteFromClipboard' => 'ક્લિપબોર્ડથી પેસ્ટ કરો',
			'trackSheet.continueLabel' => 'આગળ વધો',
			'trackSheet.clearUrl' => 'URL સાફ કરો',
			'trackSheet.invalidUrl' => 'માન્ય http:// અથવા https:// પ્રોડક્ટ URL દાખલ કરો',
			'trackSheet.emptyClipboard' => 'ક્લિપબોર્ડમાં કોઈ લિંક નથી.',
			'settings.title' => 'સેટિંગ્સ',
			'settings.appearance' => 'દેખાવ',
			'settings.theme' => 'થીમ',
			'settings.themeSystem' => 'સિસ્ટમ',
			'settings.themeLight' => 'લાઇટ',
			'settings.themeDark' => 'ડાર્ક',
			'settings.dynamicColors' => 'ડાયનેમિક રંગો',
			'settings.dynamicColorsSubtitle' => 'સમર્થિત હોય ત્યારે વોલપેપરના રંગો સાથે મેળવો',
			'settings.accentTone' => 'એક્સેન્ટ રંગ',
			'settings.language' => 'ભાષા',
			'settings.displaySize' => 'ડિસ્પ્લે કદ (DPI)',
			'settings.displaySizeSubtitle' => 'સંપૂર્ણ એપ ઇન્ટરફેસનું કદ બદલો',
			'settings.trackingNotifications' => 'ટ્રેકિંગ અને સૂચનાઓ',
			'settings.checkInterval' => 'તપાસ અંતરાલ',
			'settings.defaultCurrency' => 'ડિફોલ્ટ ચલણ',
			'settings.lastBackgroundSweep' => 'છેલ્લી બેકગ્રાઉન્ડ તપાસ',
			'settings.noSweepYet' => 'હજુ સુધી કોઈ બેકગ્રાઉન્ડ તપાસ નોંધાઈ નથી',
			'settings.headsUpPriceRises' => 'ભાવ વધારા માટે હેડ્સ-અપ એલર્ટ',
			'settings.headsUpSubtitle' => 'પ્રાથમિકતા પોપ-અપ બેનર બતાવો',
			'settings.desktopWebView' => 'ડિફોલ્ટ ડેસ્કટોપ WebView',
			'settings.desktopWebViewSubtitle' => 'ડેસ્કટોપ Chrome યુઝર-એજન્ટ વાપરો',
			'settings.adBlocker' => 'એડ બ્લોકર',
			'settings.quietHours' => 'શાંત કલાકો',
			'settings.organizationApp' => 'વ્યવસ્થા અને એપ',
			'settings.manageTags' => 'ટેગ્સ મેનેજ કરો',
			'settings.backupRestore' => 'બેકઅપ અને રિસ્ટોર',
			'settings.recentlyDeleted' => 'તાજેતરમાં કાઢી નાખેલ',
			'settings.permissions' => 'પરવાનગીઓ',
			'settings.aboutTrackUp' => 'TrackUp વિશે',
			'settings.autoCheckUpdates' => 'આપમેળે અપડેટ્સ તપાસો',
			'settings.autoCheckUpdatesSubtitle' => 'એપ ખોલતી વખતે GitHub Releases તપાસો',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start} થી ${end} સુધી બધી ચેતવણીઓ શાંત કરો',
			'settings.quietHoursSheetDesc' => 'આ સમયગાળા દરમિયાન બધી સૂચનાઓ અને ઉચ્ચ-પ્રાથમિકતા એલાર્મ બંધ કરો.',
			'settings.quietHoursStart' => 'શરૂઆતનો સમય',
			'settings.quietHoursEnd' => 'અંતનો સમય',
			'settings.saveQuietHours' => 'શાંત કલાકો સાચવો',
			'settings.quietHoursAllowAlarms' => 'ઉચ્ચ-પ્રાથમિકતા એલાર્મને મંજૂરી આપો',
			'settings.quietHoursAllowAlarmsSubtitle' => 'શાંત કલાકો દરમિયાન પણ ફુલ-સ્ક્રીન એલાર્મ વગાડો',
			'permissions.title' => 'પરવાનગીઓ',
			'permissions.refreshStatus' => 'સ્થિતિ તાજી કરો',
			'permissions.priceDropNotifications' => 'ભાવ ઘટાડા સૂચનાઓ',
			'permissions.priceDropNotificationsDesc' => 'જ્યારે ભાવ ઘટે અથવા લક્ષ્ય સુધી પહોંચે ત્યારે TrackUp ને પોપ-અપ બેનર બતાવવાની મંજૂરી આપે છે.',
			'permissions.enableNotifications' => 'સૂચનાઓ ચાલુ કરો',
			'permissions.granted' => 'મંજૂર',
			'permissions.unrestrictedBackgroundChecks' => 'અનિયંત્રિત બેકગ્રાઉન્ડ તપાસ',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Android બેટરી ઓપ્ટિમાઇઝેશન સેટિંગ્સ ખોલે છે જેથી તમે TrackUp ને Unrestricted કરી શકો.',
			'permissions.openBatterySettings' => 'બેટરી સેટિંગ્સ ખોલો',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'છેલ્લી બેકગ્રાઉન્ડ તપાસ',
			'permissions.openSystemSettings' => 'સિસ્ટમ સેટિંગ્સ ખોલો',
			'permissions.alarmsReminders' => 'અલાર્મ અને રિમાઇન્ડર્સ',
			'permissions.alarmsRemindersDesc' => 'ઉચ્ચ-પ્રાથમિકતા વસ્તુઓને તરત એલાર્મ ચેતવણી આપવાની મંજૂરી આપે છે (શાંત કલાકોનું પાલન કરે છે).',
			'permissions.allowed' => 'મંજૂર',
			'permissions.openAlarmSettings' => 'અલાર્મ સેટિંગ્સ ખોલો',
			'permissions.fullScreenAlarms' => 'ફુલ-સ્ક્રીન એલાર્મ',
			'permissions.fullScreenAlarmsDesc' => 'લૉક સ્ક્રીન પર અને અન્ય એપ્સની ઉપર ઉચ્ચ-અગ્રતા એલાર્મ ફુલ-સ્ક્રીનમાં બતાવવાની મંજૂરી આપે છે.',
			'permissions.openFullScreenAlarmSettings' => 'ફુલ-સ્ક્રીન સેટિંગ્સ ખોલો',
			'about.title' => 'TrackUp વિશે',
			'about.appName' => 'TrackUp',
			'about.description' => 'સંપૂર્ણપણે ઓપન-સોર્સ, ખાનગી ભાવ ટ્રેકર જે 100% તમારા ઉપકરણ પર ચાલે છે. કોઈ એકાઉન્ટ નહીં, કોઈ જાહેરાત નહીં અને કોઈ ડેટા સંગ્રહ નહીં.',
			'about.builtBy' => 'નિર્માતા: બુરહાનુદ્દીન બોહરા',
			'about.version' => 'સંસ્કરણ',
			'about.diagnosticsDebug' => 'ડાયગ્નોસ્ટિક્સ અને ડિબગ ટૂલ્સ',
			'about.sourceCode' => 'સોર્સ કોડ',
			'about.releasesUpdates' => 'રિલીઝ અને અપડેટ્સ',
			'about.releasesSubtitle' => 'નવી APK માટે GitHub Releases જુઓ',
			'about.reportBug' => 'બગ જાણ કરો અથવા ફીચર સૂચવો',
			'about.reportBugSubtitle' => 'GitHub પર ઇશ્યૂ ખોલો',
			'about.license' => 'લાઇસન્સ',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'ઓપન-સોર્સ લાઇસન્સ',
			'about.openSourceLicensesSubtitle' => 'થર્ડ-પાર્ટી પેકેજ નોટિસ જુઓ',
			'about.openLinkError' => 'બ્રાઉઝરમાં લિંક ખોલી શકાઈ નહીં.',
			'about.checkForUpdates' => 'અપડેટ્સ તપાસો',
			'about.checkingForUpdates' => 'GitHub Releases તપાસી રહ્યું છે...',
			'about.upToDate' => 'તમે પહેલેથી જ નવીનતમ આવૃત્તિ વાપરી રહ્યા છો.',
			'about.updateCheckFailed' => 'હાલમાં અપડેટ્સ તપાસી શકાયા નથી.',
			'productDetails.current' => 'વર્તમાન',
			'productDetails.target' => 'લક્ષ્ય',
			'productDetails.notSet' => 'સેટ નથી',
			'productDetails.lowest' => ({required Object range}) => 'સૌથી ઓછો (${range})',
			'productDetails.highest' => ({required Object range}) => 'સૌથી વધુ (${range})',
			'productDetails.priceHistory' => 'ભાવ ઇતિહાસ',
			'productDetails.watchLog' => 'વોચ લોગ',
			'productDetails.checkNow' => 'હમણાં તપાસો',
			'productDetails.clearLog' => 'લોગ સાફ કરો',
			'productDetails.watchLogCleared' => 'વોચ લોગ સાફ થઈ ગયો.',
			'update.title' => 'નવું અપડેટ ઉપલબ્ધ છે',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'નવું શું છે',
			'update.noReleaseNotes' => 'બગ ફિક્સ અને પ્રદર્શનમાં સુધારા.',
			'update.updateNow' => 'હમણાં અપડેટ કરો',
			'update.downloadApk' => 'APK ડાઉનલોડ કરો',
			'update.downloading' => ({required Object percent}) => 'APK ડાઉનલોડ થઈ રહ્યું છે... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 ચેકસમ ચકાસી રહ્યું છે...',
			'update.startingInstaller' => 'Android ઇન્સ્ટોલર ખોલી રહ્યું છે...',
			'update.savedToDownloads' => ({required Object path}) => '${path} માં સાચવેલ છે',
			'update.installPermissionNeeded' => 'Android સેટિંગ્સમાં TrackUp ને અપડેટ્સ ઇન્સ્ટોલ કરવાની મંજૂરી આપો, પછી ફરીથી હમણાં અપડેટ કરો પર ટૅપ કરો.',
			'update.openSettings' => 'સેટિંગ્સ ખોલો',
			'update.skipVersion' => 'આ આવૃત્તિ છોડી દો',
			'update.viewOnGithub' => 'GitHub પર જુઓ',
			'update.cancelDownload' => 'રદ કરો',
			'update.downloadFailed' => ({required Object error}) => 'અપડેટ નિષ્ફળ ગયું: ${error}',
			'alarm.title' => 'ઉચ્ચ-પ્રાથમિકતા અલાર્મ',
			'alarm.subtitleDefault' => 'એલાર્મ ચેતવણી ચાલુ કરો (શાંત કલાકોનું પાલન કરે છે)',
			'alarm.subtitlePrice' => 'કિંમતમાં ફેરફાર પર એલાર્મ (શાંત કલાકોનું પાલન કરે છે)',
			'alarm.subtitleVisual' => 'મોટા દૃશ્ય ફેરફાર પર એલાર્મ (શાંત કલાકોનું પાલન કરે છે)',
			'alarm.badge' => 'અલાર્મ',
			'alarm.permissionSnackBar' => 'ઉચ્ચ-પ્રાથમિકતા અલાર્મ વિશ્વસનીય રીતે વાગે તે માટે TrackUp માટે "Alarms and reminders" મંજૂર કરો.',
			'visual.pickPrice' => 'ભાવ પસંદ કરો',
			'visual.trackVisual' => 'વિઝ્યુઅલ ટ્રેક કરો',
			'visual.badge' => 'વિઝ્યુઅલ',
			'visual.visualWatch' => 'વિઝ્યુઅલ વોચ',
			'visual.fullView' => 'સંપૂર્ણ દૃશ્ય',
			'visual.cropRegion' => 'વિસ્તાર પસંદ કરો',
			'visual.cropHint' => 'જોવા માટેનો વિસ્તાર નક્કી કરવા બોક્સ અથવા ખૂણા ખેંચો.',
			'visual.scrollHint' => 'જે ભાગ મોનિટર કરવો છે ત્યાં સ્ક્રોલ કરી કેપ્ચર કરો.',
			'visual.capturing' => 'કેપ્ચર થઈ રહ્યું છે...',
			'visual.captureAndTrack' => 'કેપ્ચર અને ટ્રેક',
			'visual.captureFailed' => 'સ્ક્રીનશોટ લઈ શકાયો નહીં. ફરી પ્રયાસ કરો.',
			'visual.confirmTitle' => 'વિઝ્યુઅલ ફેરફારો ટ્રેક કરો',
			'visual.watchName' => 'નામ',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'ચેતવણી મર્યાદા: ${percent}% વિઝ્યુઅલ ફેરફાર',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'ઓછામાં ઓછો ${percent}% વિસ્તાર બદલાય ત્યારે જાણ કરો.',
			'visual.thresholdLabel' => 'વિઝ્યુઅલ ફેરફાર મર્યાદા',
			'visual.updateBaseline' => 'બેઝલાઇન અપડેટ કરો',
			'visual.saveVisualWatch' => 'વિઝ્યુઅલ વોચ સાચવો',
			'visual.recaptureArea' => 'પૃષ્ઠ / વિસ્તાર ફરી કેપ્ચર કરો',
			'visual.recaptureShort' => 'ફરી કેપ્ચર',
			'visual.baseline' => 'બેઝલાઇન',
			'visual.changedStatus' => ({required Object percent}) => 'બદલાયેલ · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'ફેરફાર નથી · ${percent}%',
			'visual.modeLabel' => 'મોડ',
			'visual.lastDiffLabel' => 'છેલ્લો તફાવત',
			'visual.thresholdMetric' => 'મર્યાદા',
			'visual.statusLabel' => 'સ્થિતિ',
			'visual.statusChanged' => 'બદલાયેલ',
			'visual.statusUnchanged' => 'યથાવત',
			'visual.diffTab' => 'વિઝ્યુઅલ તફાવત',
			'visual.comparisonTitle' => 'વિઝ્યુઅલ સરખામણી',
			'visual.viewOriginal' => 'મૂળ',
			'visual.viewLatest' => 'નવીનતમ',
			'visual.viewBefore' => 'પહેલાં',
			'visual.viewDiff' => 'તફાવત',
			'visual.noScreenshotYet' => 'હજી સુધી કોઈ સ્ક્રીનશોટ લેવાયો નથી.',
			'visual.noVisualChangeYet' => 'હજી સુધી કોઈ વિઝ્યુઅલ ફેરફાર નોંધાયો નથી.',
			'visual.setAsBaseline' => 'બેઝલાઇન તરીકે સેટ કરો',
			'visual.baselineUpdated' => 'બેઝલાઇન સ્ક્રીનશોટ અપડેટ થયો.',
			'visual.logChanged' => 'વિઝ્યુઅલ ફેરફાર મળ્યો',
			'visual.logNoChangeSingle' => 'કોઈ વિઝ્યુઅલ ફેરફાર નથી',
			'visual.logNoChangeMany' => ({required Object count}) => 'કોઈ વિઝ્યુઅલ ફેરફાર નથી · ${count} તપાસ',
			'visual.notifBadge' => 'વિઝ્યુઅલ',
			'visual.notifDetail' => ({required Object percent}) => 'વિઝ્યુઅલ ફેરફાર (+${percent}%)',
			_ => null,
		};
	}
}
