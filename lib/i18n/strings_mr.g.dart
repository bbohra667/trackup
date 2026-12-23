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
class TranslationsMr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsMr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.mr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <mr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsMr _root = this; // ignore: unused_field

	@override 
	TranslationsMr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsMr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$mr common = _Translations$common$mr._(_root);
	@override late final _Translations$languagePicker$mr languagePicker = _Translations$languagePicker$mr._(_root);
	@override late final _Translations$onboarding$mr onboarding = _Translations$onboarding$mr._(_root);
	@override late final _Translations$home$mr home = _Translations$home$mr._(_root);
	@override late final _Translations$trackSheet$mr trackSheet = _Translations$trackSheet$mr._(_root);
	@override late final _Translations$settings$mr settings = _Translations$settings$mr._(_root);
	@override late final _Translations$permissions$mr permissions = _Translations$permissions$mr._(_root);
	@override late final _Translations$about$mr about = _Translations$about$mr._(_root);
	@override late final _Translations$productDetails$mr productDetails = _Translations$productDetails$mr._(_root);
	@override late final _Translations$update$mr update = _Translations$update$mr._(_root);
	@override late final _Translations$alarm$mr alarm = _Translations$alarm$mr._(_root);
	@override late final _Translations$visual$mr visual = _Translations$visual$mr._(_root);
}

// Path: common
class _Translations$common$mr extends Translations$common$en {
	_Translations$common$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'रद्द करा';
	@override String get save => 'जतन करा';
	@override String get continueLabel => 'पुढे जा';
	@override String get close => 'बंद करा';
	@override String get search => 'शोधा';
	@override String get clear => 'साफ करा';
	@override String get done => 'पूर्ण';
	@override String get reset => 'रीसेट करा';
	@override String get paste => 'पेस्ट करा';
}

// Path: languagePicker
class _Translations$languagePicker$mr extends Translations$languagePicker$en {
	_Translations$languagePicker$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'भाषा निवडा';
	@override String get searchHint => 'भाषा किंवा प्रदेश शोधा...';
	@override String get defaultBadge => 'डिफॉल्ट';
}

// Path: onboarding
class _Translations$onboarding$mr extends Translations$onboarding$en {
	_Translations$onboarding$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get skip => 'वगळा';
	@override String get next => 'पुढे';
	@override String get getStarted => 'सुरू करा';
	@override String get languageTitle => 'तुमची भाषा निवडा';
	@override String get languageBody => 'TrackUp साठी तुमची पसंतीची भाषा निवडा. इंग्रजी डिफॉल्ट आहे आणि तुम्ही ती सेटिंग्जमधून कधीही बदलू शकता.';
	@override String get chooseLanguage => 'भाषा बदला';
	@override String get privateTitle => 'डिझाइनपासूनच गोपनीयता';
	@override String get privateBody => 'सर्व किंमत तपासणी, अनियमितता ओळख आणि किमतींचा इतिहास फक्त तुमच्या डिव्हाइसवरच राहतो — कोणतेही खाते किंवा सर्व्हर नाही.';
	@override String get pickerTitle => 'कोणत्याही स्टोअरमधील किंमत टॅप करा';
	@override String get pickerBody => 'थेट TrackUp मध्ये ब्राउझ करा, कुकी पॉपअप आपोआप बंद करा आणि ट्रॅक करण्यासाठी किमतीवर टॅप करा.';
	@override String get chartsTitle => 'स्मार्ट चार्ट आणि सुरक्षा';
	@override String get chartsBody => '365 दिवसांचे किमतीचे कल आणि लक्ष्य पहा; संशयास्पद घट अलर्टपूर्वी आपोआप तपासली जाते.';
	@override String get alertsTitle => 'त्वरित अलर्ट आणि शांत तास';
	@override String get alertsBody => 'किंमत कमी झाल्यावर, लक्ष्य गाठल्यावर किंवा स्टॉकमध्ये आल्यावर त्वरित सूचना मिळवा — शांत तासांसह.';
	@override String get openSourceTitle => '100% ओपन सोर्स आणि अमर्यादित';
	@override String get openSourceBody => 'कोणतेही सबस्क्रिप्शन नाही, पेवॉल नाही, जाहिराती नाहीत आणि उत्पादनांची मर्यादा नाही. प्रत्येक सुविधा पूर्णपणे मोफत आहे.';
	@override String get notificationsTitle => 'किंमत घट अलर्टना परवानगी द्या';
	@override String get notificationsBody => 'किंमत कमी होताच किंवा लक्ष्य गाठताच TrackUp तुम्हाला त्वरित कळवू शकेल म्हणून नोटिफिकेशन्स सुरू करा.';
	@override String get allowNotifications => 'नोटिफिकेशन्सना परवानगी द्या';
	@override String get notificationsEnabled => 'नोटिफिकेशन्स सुरू आहेत';
	@override String get batteryTitle => 'विनाअडथळा पार्श्वभूमी तपासणी';
	@override String get batteryBody => 'नियोजित किंमत तपासण्या विश्वासार्हपणे सुरू राहण्यासाठी Android बॅटरी ऑप्टिमायझेशनमध्ये TrackUp \'Unrestricted\' वर सेट करा.';
	@override String get openBatterySettings => 'बॅटरी सेटिंग्ज उघडा';
	@override String get batteryUnrestricted => 'बॅटरी Unrestricted आहे';
}

// Path: home
class _Translations$home$mr extends Translations$home$en {
	_Translations$home$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'फोल्डर व्ह्यू';
	@override String get listView => 'लिस्ट व्ह्यू';
	@override String get sortWatchlist => 'वॉचलिस्ट क्रमवारी';
	@override String get notifications => 'सूचना';
	@override String get settings => 'सेटिंग्ज';
	@override String get search => 'शोधा';
	@override String get clearSelection => 'निवड साफ करा';
	@override String get backToFolders => 'फोल्डरवर परत';
	@override String get selectAll => 'सर्व निवडा';
	@override String get pauseSelected => 'निवडलेले थांबवा';
	@override String get resumeSelected => 'निवडलेले पुन्हा सुरू करा';
	@override String get deleteSelected => 'निवडलेले हटवा';
	@override String get totalSaved => 'एकूण बचत';
	@override String get checkAll => 'सर्व तपासा';
	@override String get tracked => 'ट्रॅक केलेले';
	@override String get priceDrops => 'किंमत घट';
	@override String get lastCheck => 'शेवटची तपासणी';
	@override String get filterAll => 'सर्व';
	@override String get filterActive => 'सक्रिय';
	@override String get filterPriceDropped => 'किंमत घटली';
	@override String get filterTargetHit => 'लक्ष्य गाठले';
	@override String get filterErrors => 'त्रुटी';
	@override String get filterPaused => 'थांबवलेले';
	@override String get trackProduct => 'प्रॉडक्ट ट्रॅक करा';
	@override String get trackFirstProduct => 'पहिले प्रॉडक्ट ट्रॅक करा';
	@override String get resetFilters => 'फिल्टर रीसेट करा';
	@override String get emptyTitle => 'तुमची वॉचलिस्ट तयार आहे';
	@override String get emptyBody => 'कोणतीही स्टोअर लिंक जोडा आणि डिव्हाइसवर खाजगी किंमत निरीक्षण सुरू करण्यासाठी पेजवरील किमतीवर टॅप करा.';
	@override String get noMatchTitle => 'जुळणाऱ्या वस्तू नाहीत';
	@override String get noMatchBody => 'फिल्टर बदलून पहा किंवा तुमची निवड साफ करा.';
	@override String get checking => 'तपासत आहे...';
}

// Path: trackSheet
class _Translations$trackSheet$mr extends Translations$trackSheet$en {
	_Translations$trackSheet$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रॉडक्ट ट्रॅक करा';
	@override String get subtitle => 'पेज लोड करण्यासाठी आणि किंमत निवडण्यासाठी कोणत्याही स्टोअर प्रॉडक्टची लिंक टाका किंवा पेस्ट करा.';
	@override String get urlLabel => 'प्रॉडक्ट URL';
	@override String get pasteFromClipboard => 'क्लिपबोर्डवरून पेस्ट करा';
	@override String get continueLabel => 'पुढे जा';
	@override String get clearUrl => 'URL साफ करा';
	@override String get invalidUrl => 'वैध http:// किंवा https:// प्रॉडक्ट URL प्रविष्ट करा';
	@override String get emptyClipboard => 'क्लिपबोर्डमध्ये कोणतीही लिंक नाही.';
}

// Path: settings
class _Translations$settings$mr extends Translations$settings$en {
	_Translations$settings$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'सेटिंग्ज';
	@override String get appearance => 'दिसणे';
	@override String get theme => 'थीम';
	@override String get themeSystem => 'सिस्टम';
	@override String get themeLight => 'लाइट';
	@override String get themeDark => 'डार्क';
	@override String get dynamicColors => 'डायनॅमिक रंग';
	@override String get dynamicColorsSubtitle => 'समर्थित असल्यास वॉलपेपर रंगाशी जुळवा';
	@override String get accentTone => 'ॲक्सेंट रंग';
	@override String get language => 'भाषा';
	@override String get displaySize => 'डिस्प्ले आकार (DPI)';
	@override String get displaySizeSubtitle => 'संपूर्ण ॲप इंटरफेसचा आकार बदला';
	@override String get trackingNotifications => 'ट्रॅकिंग आणि सूचना';
	@override String get checkInterval => 'तपासणी अंतर';
	@override String get defaultCurrency => 'डिफॉल्ट चलन';
	@override String get lastBackgroundSweep => 'शेवटची पार्श्वभूमी तपासणी';
	@override String get noSweepYet => 'अद्याप कोणतीही पार्श्वभूमी तपासणी नोंदलेली नाही';
	@override String get headsUpPriceRises => 'किंमत वाढीसाठी हेड्स-अप अलर्ट';
	@override String get headsUpSubtitle => 'प्राधान्य पॉप-अप बॅनर दाखवा';
	@override String get desktopWebView => 'डिफॉल्ट डेस्कटॉप WebView';
	@override String get desktopWebViewSubtitle => 'डेस्कटॉप Chrome युझर-एजंट वापरा';
	@override String get adBlocker => 'ॲड ब्लॉकर';
	@override String get quietHours => 'शांत तास';
	@override String get organizationApp => 'व्यवस्थापन आणि ॲप';
	@override String get manageTags => 'टॅग्ज व्यवस्थापित करा';
	@override String get backupRestore => 'बॅकअप आणि पुनर्संचयित करा';
	@override String get recentlyDeleted => 'अलीकडे हटवलेले';
	@override String get permissions => 'परवानग्या';
	@override String get aboutTrackUp => 'TrackUp बद्दल';
	@override String get autoCheckUpdates => 'अपडेट्स आपोआप तपासा';
	@override String get autoCheckUpdatesSubtitle => 'ॲप उघडताना GitHub Releases तपासा';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start} ते ${end} दरम्यान सर्व अलर्ट शांत करा';
	@override String get quietHoursSheetDesc => 'या वेळेत सर्व सूचना आणि उच्च-प्राधान्य अलार्म शांत करा.';
	@override String get quietHoursStart => 'सुरू होण्याची वेळ';
	@override String get quietHoursEnd => 'समाप्तीची वेळ';
	@override String get saveQuietHours => 'शांत तास जतन करा';
	@override String get quietHoursAllowAlarms => 'उच्च-प्राधान्य अलार्मला परवानगी द्या';
	@override String get quietHoursAllowAlarmsSubtitle => 'शांत तासांमध्येही फुल-स्क्रीन अलार्म वाजवा';
}

// Path: permissions
class _Translations$permissions$mr extends Translations$permissions$en {
	_Translations$permissions$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'परवानग्या';
	@override String get refreshStatus => 'स्थिती रीफ्रेश करा';
	@override String get priceDropNotifications => 'किंमत घट सूचना';
	@override String get priceDropNotificationsDesc => 'किंमत कमी झाल्यावर किंवा लक्ष्य गाठल्यावर TrackUp ला पॉप-अप बॅनर दाखवण्याची परवानगी देते.';
	@override String get enableNotifications => 'सूचना सुरू करा';
	@override String get granted => 'मंजूर';
	@override String get unrestrictedBackgroundChecks => 'अप्रतिबंधित पार्श्वभूमी तपासण्या';
	@override String get unrestrictedBackgroundChecksDesc => 'TrackUp ला Unrestricted वर सेट करण्यासाठी Android बॅटरी ऑप्टिमायझेशन उघडते.';
	@override String get openBatterySettings => 'बॅटरी सेटिंग्ज उघडा';
	@override String get unrestricted => 'Unrestricted';
	@override String get lastBackgroundSweep => 'शेवटची पार्श्वभूमी तपासणी';
	@override String get openSystemSettings => 'सिस्टम सेटिंग्ज उघडा';
	@override String get alarmsReminders => 'अलार्म आणि स्मरणपत्रे';
	@override String get alarmsRemindersDesc => 'उच्च-प्राधान्य वस्तूंसाठी त्वरित अलार्म वाजवण्याची परवानगी देते (शांत तासांचे पालन करते).';
	@override String get allowed => 'परवानगी आहे';
	@override String get openAlarmSettings => 'अलार्म सेटिंग्ज उघडा';
	@override String get fullScreenAlarms => 'फुल-स्क्रीन अलार्म';
	@override String get fullScreenAlarmsDesc => 'लॉक स्क्रीनवर आणि इतर अ‍ॅप्सच्या वर उच्च-प्राधान्य अलार्म फुल-स्क्रीनमध्ये दाखवण्याची परवानगी देते.';
	@override String get openFullScreenAlarmSettings => 'फुल-स्क्रीन सेटिंग्ज उघडा';
}

// Path: about
class _Translations$about$mr extends Translations$about$en {
	_Translations$about$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp बद्दल';
	@override String get appName => 'TrackUp';
	@override String get description => 'तुमच्या डिव्हाइसवर 100% चालणारा पूर्णपणे ओपन-सोर्स, खाजगी किंमत ट्रॅकर. कोणतेही खाते नाही, जाहिराती नाहीत, डेटा संकलन नाही.';
	@override String get builtBy => 'निर्माता: बुऱ्हानुद्दीन बोहरा';
	@override String get version => 'आवृत्ती';
	@override String get diagnosticsDebug => 'निदान आणि डीबग साधने';
	@override String get sourceCode => 'सोर्स कोड';
	@override String get releasesUpdates => 'रिलीझ आणि अद्यतने';
	@override String get releasesSubtitle => 'नवीन APK साठी GitHub Releases पहा';
	@override String get reportBug => 'बग नोंदवा किंवा फीचर सुचवा';
	@override String get reportBugSubtitle => 'GitHub वर इश्यु उघडा';
	@override String get license => 'परवाना';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'ओपन-सोर्स परवाने';
	@override String get openSourceLicensesSubtitle => 'तृतीय-पक्ष पॅकेज सूचना पहा';
	@override String get openLinkError => 'ब्राउझरमध्ये लिंक उघडता आली नाही.';
	@override String get checkForUpdates => 'अपडेट्स तपासा';
	@override String get checkingForUpdates => 'GitHub Releases तपासत आहे...';
	@override String get upToDate => 'तुम्ही आधीपासूनच नवीनतम आवृत्ती वापरत आहात.';
	@override String get updateCheckFailed => 'सध्या अपडेट्स तपासता आले नाहीत.';
}

// Path: productDetails
class _Translations$productDetails$mr extends Translations$productDetails$en {
	_Translations$productDetails$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get current => 'सध्याची';
	@override String get target => 'लक्ष्य';
	@override String get notSet => 'सेट नाही';
	@override String lowest({required Object range}) => 'किमान (${range})';
	@override String highest({required Object range}) => 'कमाल (${range})';
	@override String get priceHistory => 'किंमत इतिहास';
	@override String get watchLog => 'वॉच लॉग';
	@override String get checkNow => 'आत्ता तपासा';
	@override String get clearLog => 'लॉग साफ करा';
	@override String get watchLogCleared => 'वॉच लॉग साफ केला.';
}

// Path: update
class _Translations$update$mr extends Translations$update$en {
	_Translations$update$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'नवीन अपडेट उपलब्ध आहे';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'नवीन काय आहे';
	@override String get noReleaseNotes => 'बग सुधारणा आणि कार्यक्षमता सुधारणा.';
	@override String get updateNow => 'आता अपडेट करा';
	@override String get downloadApk => 'APK डाउनलोड करा';
	@override String downloading({required Object percent}) => 'APK डाउनलोड होत आहे... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 चेकसम तपासत आहे...';
	@override String get startingInstaller => 'Android इंस्टॉलर उघडत आहे...';
	@override String savedToDownloads({required Object path}) => '${path} मध्ये जतन केले';
	@override String get installPermissionNeeded => 'Android सेटिंग्जमध्ये TrackUp ला अपडेट्स इंस्टॉल करण्याची परवानगी द्या, नंतर पुन्हा आता अपडेट करा वर टॅप करा.';
	@override String get openSettings => 'सेटिंग्ज उघडा';
	@override String get skipVersion => 'ही आवृत्ती वगळा';
	@override String get viewOnGithub => 'GitHub वर पहा';
	@override String get cancelDownload => 'रद्द करा';
	@override String downloadFailed({required Object error}) => 'अपडेट अयशस्वी झाले: ${error}';
}

// Path: alarm
class _Translations$alarm$mr extends Translations$alarm$en {
	_Translations$alarm$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get title => 'उच्च-प्राधान्य अलार्म';
	@override String get subtitleDefault => 'अलार्म अलर्ट सुरू करा (शांत तासांचे पालन करते)';
	@override String get subtitlePrice => 'किंमत बदलावर अलार्म (शांत तासांचे पालन करते)';
	@override String get subtitleVisual => 'मोठ्या दृश्य बदलावर अलार्म (शांत तासांचे पालन करते)';
	@override String get badge => 'अलार्म';
	@override String get permissionSnackBar => 'विश्वासार्ह अलार्मसाठी TrackUp ला "Alarms and reminders" परवानगी द्या.';
}

// Path: visual
class _Translations$visual$mr extends Translations$visual$en {
	_Translations$visual$mr._(TranslationsMr root) : this._root = root, super.internal(root);

	final TranslationsMr _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'किंमत निवडा';
	@override String get trackVisual => 'दृश्य ट्रॅक करा';
	@override String get badge => 'दृश्य';
	@override String get visualWatch => 'दृश्य वॉच';
	@override String get fullView => 'पूर्ण दृश्य';
	@override String get cropRegion => 'भाग क्रॉप करा';
	@override String get cropHint => 'पाहायचा भाग निवडण्यासाठी बॉक्स किंवा कोपरे ड्रॅग करा.';
	@override String get scrollHint => 'हव्या असलेल्या भागावर स्क्रोल करा आणि कॅप्चर करा.';
	@override String get capturing => 'कॅप्चर होत आहे...';
	@override String get captureAndTrack => 'कॅप्चर आणि ट्रॅक';
	@override String get captureFailed => 'स्क्रीनशॉट घेता आला नाही. पुन्हा प्रयत्न करा.';
	@override String get confirmTitle => 'दृश्य बदल ट्रॅक करा';
	@override String get watchName => 'नाव';
	@override String alertThresholdTitle({required Object percent}) => 'अलर्ट मर्यादा: ${percent}% दृश्य बदल';
	@override String alertThresholdSubtitle({required Object percent}) => 'किमान ${percent}% भाग बदलल्यावर कळवा.';
	@override String get thresholdLabel => 'दृश्य बदल मर्यादा';
	@override String get updateBaseline => 'बेसलाइन अद्ययावत करा';
	@override String get saveVisualWatch => 'दृश्य वॉच जतन करा';
	@override String get recaptureArea => 'पृष्ठ / भाग पुन्हा कॅप्चर करा';
	@override String get recaptureShort => 'पुन्हा कॅप्चर';
	@override String get baseline => 'बेसलाइन';
	@override String changedStatus({required Object percent}) => 'बदलला · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'बदल नाही · ${percent}%';
	@override String get modeLabel => 'मोड';
	@override String get lastDiffLabel => 'शेवटचा फरक';
	@override String get thresholdMetric => 'मर्यादा';
	@override String get statusLabel => 'स्थिती';
	@override String get statusChanged => 'बदलला';
	@override String get statusUnchanged => 'बदल नाही';
	@override String get diffTab => 'दृश्य फरक';
	@override String get comparisonTitle => 'दृश्य तुलना';
	@override String get viewOriginal => 'मूळ';
	@override String get viewLatest => 'नवीनतम';
	@override String get viewBefore => 'पूर्वी';
	@override String get viewDiff => 'फरक';
	@override String get noScreenshotYet => 'अजून स्क्रीनशॉट घेतलेला नाही.';
	@override String get noVisualChangeYet => 'अजून दृश्य बदल नोंदवलेला नाही.';
	@override String get setAsBaseline => 'बेसलाइन म्हणून सेट करा';
	@override String get baselineUpdated => 'बेसलाइन स्क्रीनशॉट अद्ययावत केला.';
	@override String get logChanged => 'दृश्य बदल आढळला';
	@override String get logNoChangeSingle => 'दृश्य बदल नाही';
	@override String logNoChangeMany({required Object count}) => 'दृश्य बदल नाही · ${count} तपासण्या';
	@override String get notifBadge => 'दृश्य';
	@override String notifDetail({required Object percent}) => 'दृश्य बदल (+${percent}%)';
}

/// The flat map containing all translations for locale <mr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsMr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'रद्द करा',
			'common.save' => 'जतन करा',
			'common.continueLabel' => 'पुढे जा',
			'common.close' => 'बंद करा',
			'common.search' => 'शोधा',
			'common.clear' => 'साफ करा',
			'common.done' => 'पूर्ण',
			'common.reset' => 'रीसेट करा',
			'common.paste' => 'पेस्ट करा',
			'languagePicker.title' => 'भाषा निवडा',
			'languagePicker.searchHint' => 'भाषा किंवा प्रदेश शोधा...',
			'languagePicker.defaultBadge' => 'डिफॉल्ट',
			'onboarding.skip' => 'वगळा',
			'onboarding.next' => 'पुढे',
			'onboarding.getStarted' => 'सुरू करा',
			'onboarding.languageTitle' => 'तुमची भाषा निवडा',
			'onboarding.languageBody' => 'TrackUp साठी तुमची पसंतीची भाषा निवडा. इंग्रजी डिफॉल्ट आहे आणि तुम्ही ती सेटिंग्जमधून कधीही बदलू शकता.',
			'onboarding.chooseLanguage' => 'भाषा बदला',
			'onboarding.privateTitle' => 'डिझाइनपासूनच गोपनीयता',
			'onboarding.privateBody' => 'सर्व किंमत तपासणी, अनियमितता ओळख आणि किमतींचा इतिहास फक्त तुमच्या डिव्हाइसवरच राहतो — कोणतेही खाते किंवा सर्व्हर नाही.',
			'onboarding.pickerTitle' => 'कोणत्याही स्टोअरमधील किंमत टॅप करा',
			'onboarding.pickerBody' => 'थेट TrackUp मध्ये ब्राउझ करा, कुकी पॉपअप आपोआप बंद करा आणि ट्रॅक करण्यासाठी किमतीवर टॅप करा.',
			'onboarding.chartsTitle' => 'स्मार्ट चार्ट आणि सुरक्षा',
			'onboarding.chartsBody' => '365 दिवसांचे किमतीचे कल आणि लक्ष्य पहा; संशयास्पद घट अलर्टपूर्वी आपोआप तपासली जाते.',
			'onboarding.alertsTitle' => 'त्वरित अलर्ट आणि शांत तास',
			'onboarding.alertsBody' => 'किंमत कमी झाल्यावर, लक्ष्य गाठल्यावर किंवा स्टॉकमध्ये आल्यावर त्वरित सूचना मिळवा — शांत तासांसह.',
			'onboarding.openSourceTitle' => '100% ओपन सोर्स आणि अमर्यादित',
			'onboarding.openSourceBody' => 'कोणतेही सबस्क्रिप्शन नाही, पेवॉल नाही, जाहिराती नाहीत आणि उत्पादनांची मर्यादा नाही. प्रत्येक सुविधा पूर्णपणे मोफत आहे.',
			'onboarding.notificationsTitle' => 'किंमत घट अलर्टना परवानगी द्या',
			'onboarding.notificationsBody' => 'किंमत कमी होताच किंवा लक्ष्य गाठताच TrackUp तुम्हाला त्वरित कळवू शकेल म्हणून नोटिफिकेशन्स सुरू करा.',
			'onboarding.allowNotifications' => 'नोटिफिकेशन्सना परवानगी द्या',
			'onboarding.notificationsEnabled' => 'नोटिफिकेशन्स सुरू आहेत',
			'onboarding.batteryTitle' => 'विनाअडथळा पार्श्वभूमी तपासणी',
			'onboarding.batteryBody' => 'नियोजित किंमत तपासण्या विश्वासार्हपणे सुरू राहण्यासाठी Android बॅटरी ऑप्टिमायझेशनमध्ये TrackUp \'Unrestricted\' वर सेट करा.',
			'onboarding.openBatterySettings' => 'बॅटरी सेटिंग्ज उघडा',
			'onboarding.batteryUnrestricted' => 'बॅटरी Unrestricted आहे',
			'home.title' => 'TrackUp',
			'home.folderView' => 'फोल्डर व्ह्यू',
			'home.listView' => 'लिस्ट व्ह्यू',
			'home.sortWatchlist' => 'वॉचलिस्ट क्रमवारी',
			'home.notifications' => 'सूचना',
			'home.settings' => 'सेटिंग्ज',
			'home.search' => 'शोधा',
			'home.clearSelection' => 'निवड साफ करा',
			'home.backToFolders' => 'फोल्डरवर परत',
			'home.selectAll' => 'सर्व निवडा',
			'home.pauseSelected' => 'निवडलेले थांबवा',
			'home.resumeSelected' => 'निवडलेले पुन्हा सुरू करा',
			'home.deleteSelected' => 'निवडलेले हटवा',
			'home.totalSaved' => 'एकूण बचत',
			'home.checkAll' => 'सर्व तपासा',
			'home.tracked' => 'ट्रॅक केलेले',
			'home.priceDrops' => 'किंमत घट',
			'home.lastCheck' => 'शेवटची तपासणी',
			'home.filterAll' => 'सर्व',
			'home.filterActive' => 'सक्रिय',
			'home.filterPriceDropped' => 'किंमत घटली',
			'home.filterTargetHit' => 'लक्ष्य गाठले',
			'home.filterErrors' => 'त्रुटी',
			'home.filterPaused' => 'थांबवलेले',
			'home.trackProduct' => 'प्रॉडक्ट ट्रॅक करा',
			'home.trackFirstProduct' => 'पहिले प्रॉडक्ट ट्रॅक करा',
			'home.resetFilters' => 'फिल्टर रीसेट करा',
			'home.emptyTitle' => 'तुमची वॉचलिस्ट तयार आहे',
			'home.emptyBody' => 'कोणतीही स्टोअर लिंक जोडा आणि डिव्हाइसवर खाजगी किंमत निरीक्षण सुरू करण्यासाठी पेजवरील किमतीवर टॅप करा.',
			'home.noMatchTitle' => 'जुळणाऱ्या वस्तू नाहीत',
			'home.noMatchBody' => 'फिल्टर बदलून पहा किंवा तुमची निवड साफ करा.',
			'home.checking' => 'तपासत आहे...',
			'trackSheet.title' => 'प्रॉडक्ट ट्रॅक करा',
			'trackSheet.subtitle' => 'पेज लोड करण्यासाठी आणि किंमत निवडण्यासाठी कोणत्याही स्टोअर प्रॉडक्टची लिंक टाका किंवा पेस्ट करा.',
			'trackSheet.urlLabel' => 'प्रॉडक्ट URL',
			'trackSheet.pasteFromClipboard' => 'क्लिपबोर्डवरून पेस्ट करा',
			'trackSheet.continueLabel' => 'पुढे जा',
			'trackSheet.clearUrl' => 'URL साफ करा',
			'trackSheet.invalidUrl' => 'वैध http:// किंवा https:// प्रॉडक्ट URL प्रविष्ट करा',
			'trackSheet.emptyClipboard' => 'क्लिपबोर्डमध्ये कोणतीही लिंक नाही.',
			'settings.title' => 'सेटिंग्ज',
			'settings.appearance' => 'दिसणे',
			'settings.theme' => 'थीम',
			'settings.themeSystem' => 'सिस्टम',
			'settings.themeLight' => 'लाइट',
			'settings.themeDark' => 'डार्क',
			'settings.dynamicColors' => 'डायनॅमिक रंग',
			'settings.dynamicColorsSubtitle' => 'समर्थित असल्यास वॉलपेपर रंगाशी जुळवा',
			'settings.accentTone' => 'ॲक्सेंट रंग',
			'settings.language' => 'भाषा',
			'settings.displaySize' => 'डिस्प्ले आकार (DPI)',
			'settings.displaySizeSubtitle' => 'संपूर्ण ॲप इंटरफेसचा आकार बदला',
			'settings.trackingNotifications' => 'ट्रॅकिंग आणि सूचना',
			'settings.checkInterval' => 'तपासणी अंतर',
			'settings.defaultCurrency' => 'डिफॉल्ट चलन',
			'settings.lastBackgroundSweep' => 'शेवटची पार्श्वभूमी तपासणी',
			'settings.noSweepYet' => 'अद्याप कोणतीही पार्श्वभूमी तपासणी नोंदलेली नाही',
			'settings.headsUpPriceRises' => 'किंमत वाढीसाठी हेड्स-अप अलर्ट',
			'settings.headsUpSubtitle' => 'प्राधान्य पॉप-अप बॅनर दाखवा',
			'settings.desktopWebView' => 'डिफॉल्ट डेस्कटॉप WebView',
			'settings.desktopWebViewSubtitle' => 'डेस्कटॉप Chrome युझर-एजंट वापरा',
			'settings.adBlocker' => 'ॲड ब्लॉकर',
			'settings.quietHours' => 'शांत तास',
			'settings.organizationApp' => 'व्यवस्थापन आणि ॲप',
			'settings.manageTags' => 'टॅग्ज व्यवस्थापित करा',
			'settings.backupRestore' => 'बॅकअप आणि पुनर्संचयित करा',
			'settings.recentlyDeleted' => 'अलीकडे हटवलेले',
			'settings.permissions' => 'परवानग्या',
			'settings.aboutTrackUp' => 'TrackUp बद्दल',
			'settings.autoCheckUpdates' => 'अपडेट्स आपोआप तपासा',
			'settings.autoCheckUpdatesSubtitle' => 'ॲप उघडताना GitHub Releases तपासा',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start} ते ${end} दरम्यान सर्व अलर्ट शांत करा',
			'settings.quietHoursSheetDesc' => 'या वेळेत सर्व सूचना आणि उच्च-प्राधान्य अलार्म शांत करा.',
			'settings.quietHoursStart' => 'सुरू होण्याची वेळ',
			'settings.quietHoursEnd' => 'समाप्तीची वेळ',
			'settings.saveQuietHours' => 'शांत तास जतन करा',
			'settings.quietHoursAllowAlarms' => 'उच्च-प्राधान्य अलार्मला परवानगी द्या',
			'settings.quietHoursAllowAlarmsSubtitle' => 'शांत तासांमध्येही फुल-स्क्रीन अलार्म वाजवा',
			'permissions.title' => 'परवानग्या',
			'permissions.refreshStatus' => 'स्थिती रीफ्रेश करा',
			'permissions.priceDropNotifications' => 'किंमत घट सूचना',
			'permissions.priceDropNotificationsDesc' => 'किंमत कमी झाल्यावर किंवा लक्ष्य गाठल्यावर TrackUp ला पॉप-अप बॅनर दाखवण्याची परवानगी देते.',
			'permissions.enableNotifications' => 'सूचना सुरू करा',
			'permissions.granted' => 'मंजूर',
			'permissions.unrestrictedBackgroundChecks' => 'अप्रतिबंधित पार्श्वभूमी तपासण्या',
			'permissions.unrestrictedBackgroundChecksDesc' => 'TrackUp ला Unrestricted वर सेट करण्यासाठी Android बॅटरी ऑप्टिमायझेशन उघडते.',
			'permissions.openBatterySettings' => 'बॅटरी सेटिंग्ज उघडा',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'शेवटची पार्श्वभूमी तपासणी',
			'permissions.openSystemSettings' => 'सिस्टम सेटिंग्ज उघडा',
			'permissions.alarmsReminders' => 'अलार्म आणि स्मरणपत्रे',
			'permissions.alarmsRemindersDesc' => 'उच्च-प्राधान्य वस्तूंसाठी त्वरित अलार्म वाजवण्याची परवानगी देते (शांत तासांचे पालन करते).',
			'permissions.allowed' => 'परवानगी आहे',
			'permissions.openAlarmSettings' => 'अलार्म सेटिंग्ज उघडा',
			'permissions.fullScreenAlarms' => 'फुल-स्क्रीन अलार्म',
			'permissions.fullScreenAlarmsDesc' => 'लॉक स्क्रीनवर आणि इतर अ‍ॅप्सच्या वर उच्च-प्राधान्य अलार्म फुल-स्क्रीनमध्ये दाखवण्याची परवानगी देते.',
			'permissions.openFullScreenAlarmSettings' => 'फुल-स्क्रीन सेटिंग्ज उघडा',
			'about.title' => 'TrackUp बद्दल',
			'about.appName' => 'TrackUp',
			'about.description' => 'तुमच्या डिव्हाइसवर 100% चालणारा पूर्णपणे ओपन-सोर्स, खाजगी किंमत ट्रॅकर. कोणतेही खाते नाही, जाहिराती नाहीत, डेटा संकलन नाही.',
			'about.builtBy' => 'निर्माता: बुऱ्हानुद्दीन बोहरा',
			'about.version' => 'आवृत्ती',
			'about.diagnosticsDebug' => 'निदान आणि डीबग साधने',
			'about.sourceCode' => 'सोर्स कोड',
			'about.releasesUpdates' => 'रिलीझ आणि अद्यतने',
			'about.releasesSubtitle' => 'नवीन APK साठी GitHub Releases पहा',
			'about.reportBug' => 'बग नोंदवा किंवा फीचर सुचवा',
			'about.reportBugSubtitle' => 'GitHub वर इश्यु उघडा',
			'about.license' => 'परवाना',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'ओपन-सोर्स परवाने',
			'about.openSourceLicensesSubtitle' => 'तृतीय-पक्ष पॅकेज सूचना पहा',
			'about.openLinkError' => 'ब्राउझरमध्ये लिंक उघडता आली नाही.',
			'about.checkForUpdates' => 'अपडेट्स तपासा',
			'about.checkingForUpdates' => 'GitHub Releases तपासत आहे...',
			'about.upToDate' => 'तुम्ही आधीपासूनच नवीनतम आवृत्ती वापरत आहात.',
			'about.updateCheckFailed' => 'सध्या अपडेट्स तपासता आले नाहीत.',
			'productDetails.current' => 'सध्याची',
			'productDetails.target' => 'लक्ष्य',
			'productDetails.notSet' => 'सेट नाही',
			'productDetails.lowest' => ({required Object range}) => 'किमान (${range})',
			'productDetails.highest' => ({required Object range}) => 'कमाल (${range})',
			'productDetails.priceHistory' => 'किंमत इतिहास',
			'productDetails.watchLog' => 'वॉच लॉग',
			'productDetails.checkNow' => 'आत्ता तपासा',
			'productDetails.clearLog' => 'लॉग साफ करा',
			'productDetails.watchLogCleared' => 'वॉच लॉग साफ केला.',
			'update.title' => 'नवीन अपडेट उपलब्ध आहे',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'नवीन काय आहे',
			'update.noReleaseNotes' => 'बग सुधारणा आणि कार्यक्षमता सुधारणा.',
			'update.updateNow' => 'आता अपडेट करा',
			'update.downloadApk' => 'APK डाउनलोड करा',
			'update.downloading' => ({required Object percent}) => 'APK डाउनलोड होत आहे... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 चेकसम तपासत आहे...',
			'update.startingInstaller' => 'Android इंस्टॉलर उघडत आहे...',
			'update.savedToDownloads' => ({required Object path}) => '${path} मध्ये जतन केले',
			'update.installPermissionNeeded' => 'Android सेटिंग्जमध्ये TrackUp ला अपडेट्स इंस्टॉल करण्याची परवानगी द्या, नंतर पुन्हा आता अपडेट करा वर टॅप करा.',
			'update.openSettings' => 'सेटिंग्ज उघडा',
			'update.skipVersion' => 'ही आवृत्ती वगळा',
			'update.viewOnGithub' => 'GitHub वर पहा',
			'update.cancelDownload' => 'रद्द करा',
			'update.downloadFailed' => ({required Object error}) => 'अपडेट अयशस्वी झाले: ${error}',
			'alarm.title' => 'उच्च-प्राधान्य अलार्म',
			'alarm.subtitleDefault' => 'अलार्म अलर्ट सुरू करा (शांत तासांचे पालन करते)',
			'alarm.subtitlePrice' => 'किंमत बदलावर अलार्म (शांत तासांचे पालन करते)',
			'alarm.subtitleVisual' => 'मोठ्या दृश्य बदलावर अलार्म (शांत तासांचे पालन करते)',
			'alarm.badge' => 'अलार्म',
			'alarm.permissionSnackBar' => 'विश्वासार्ह अलार्मसाठी TrackUp ला "Alarms and reminders" परवानगी द्या.',
			'visual.pickPrice' => 'किंमत निवडा',
			'visual.trackVisual' => 'दृश्य ट्रॅक करा',
			'visual.badge' => 'दृश्य',
			'visual.visualWatch' => 'दृश्य वॉच',
			'visual.fullView' => 'पूर्ण दृश्य',
			'visual.cropRegion' => 'भाग क्रॉप करा',
			'visual.cropHint' => 'पाहायचा भाग निवडण्यासाठी बॉक्स किंवा कोपरे ड्रॅग करा.',
			'visual.scrollHint' => 'हव्या असलेल्या भागावर स्क्रोल करा आणि कॅप्चर करा.',
			'visual.capturing' => 'कॅप्चर होत आहे...',
			'visual.captureAndTrack' => 'कॅप्चर आणि ट्रॅक',
			'visual.captureFailed' => 'स्क्रीनशॉट घेता आला नाही. पुन्हा प्रयत्न करा.',
			'visual.confirmTitle' => 'दृश्य बदल ट्रॅक करा',
			'visual.watchName' => 'नाव',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'अलर्ट मर्यादा: ${percent}% दृश्य बदल',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'किमान ${percent}% भाग बदलल्यावर कळवा.',
			'visual.thresholdLabel' => 'दृश्य बदल मर्यादा',
			'visual.updateBaseline' => 'बेसलाइन अद्ययावत करा',
			'visual.saveVisualWatch' => 'दृश्य वॉच जतन करा',
			'visual.recaptureArea' => 'पृष्ठ / भाग पुन्हा कॅप्चर करा',
			'visual.recaptureShort' => 'पुन्हा कॅप्चर',
			'visual.baseline' => 'बेसलाइन',
			'visual.changedStatus' => ({required Object percent}) => 'बदलला · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'बदल नाही · ${percent}%',
			'visual.modeLabel' => 'मोड',
			'visual.lastDiffLabel' => 'शेवटचा फरक',
			'visual.thresholdMetric' => 'मर्यादा',
			'visual.statusLabel' => 'स्थिती',
			'visual.statusChanged' => 'बदलला',
			'visual.statusUnchanged' => 'बदल नाही',
			'visual.diffTab' => 'दृश्य फरक',
			'visual.comparisonTitle' => 'दृश्य तुलना',
			'visual.viewOriginal' => 'मूळ',
			'visual.viewLatest' => 'नवीनतम',
			'visual.viewBefore' => 'पूर्वी',
			'visual.viewDiff' => 'फरक',
			'visual.noScreenshotYet' => 'अजून स्क्रीनशॉट घेतलेला नाही.',
			'visual.noVisualChangeYet' => 'अजून दृश्य बदल नोंदवलेला नाही.',
			'visual.setAsBaseline' => 'बेसलाइन म्हणून सेट करा',
			'visual.baselineUpdated' => 'बेसलाइन स्क्रीनशॉट अद्ययावत केला.',
			'visual.logChanged' => 'दृश्य बदल आढळला',
			'visual.logNoChangeSingle' => 'दृश्य बदल नाही',
			'visual.logNoChangeMany' => ({required Object count}) => 'दृश्य बदल नाही · ${count} तपासण्या',
			'visual.notifBadge' => 'दृश्य',
			'visual.notifDetail' => ({required Object percent}) => 'दृश्य बदल (+${percent}%)',
			_ => null,
		};
	}
}
