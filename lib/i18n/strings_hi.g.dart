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
class TranslationsHi extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsHi({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.hi,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <hi>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsHi _root = this; // ignore: unused_field

	@override 
	TranslationsHi $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsHi(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$hi common = _Translations$common$hi._(_root);
	@override late final _Translations$languagePicker$hi languagePicker = _Translations$languagePicker$hi._(_root);
	@override late final _Translations$onboarding$hi onboarding = _Translations$onboarding$hi._(_root);
	@override late final _Translations$home$hi home = _Translations$home$hi._(_root);
	@override late final _Translations$trackSheet$hi trackSheet = _Translations$trackSheet$hi._(_root);
	@override late final _Translations$settings$hi settings = _Translations$settings$hi._(_root);
	@override late final _Translations$permissions$hi permissions = _Translations$permissions$hi._(_root);
	@override late final _Translations$about$hi about = _Translations$about$hi._(_root);
	@override late final _Translations$productDetails$hi productDetails = _Translations$productDetails$hi._(_root);
	@override late final _Translations$update$hi update = _Translations$update$hi._(_root);
	@override late final _Translations$alarm$hi alarm = _Translations$alarm$hi._(_root);
	@override late final _Translations$visual$hi visual = _Translations$visual$hi._(_root);
}

// Path: common
class _Translations$common$hi extends Translations$common$en {
	_Translations$common$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'रद्द करें';
	@override String get save => 'सहेजें';
	@override String get continueLabel => 'आगे बढ़ें';
	@override String get close => 'बंद करें';
	@override String get search => 'खोजें';
	@override String get clear => 'साफ़ करें';
	@override String get done => 'पूर्ण';
	@override String get reset => 'रीसेट';
	@override String get paste => 'पेस्ट करें';
}

// Path: languagePicker
class _Translations$languagePicker$hi extends Translations$languagePicker$en {
	_Translations$languagePicker$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'भाषा चुनें';
	@override String get searchHint => 'भाषा या देश खोजें...';
	@override String get defaultBadge => 'डिफ़ॉल्ट';
}

// Path: onboarding
class _Translations$onboarding$hi extends Translations$onboarding$en {
	_Translations$onboarding$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get skip => 'छोड़ें';
	@override String get next => 'अगला';
	@override String get getStarted => 'शुरू करें';
	@override String get languageTitle => 'अपनी भाषा चुनें';
	@override String get languageBody => 'TrackUp के लिए अपनी पसंदीदा भाषा चुनें। अंग्रेज़ी डिफ़ॉल्ट है और आप इसे सेटिंग्स से कभी भी बदल सकते हैं।';
	@override String get chooseLanguage => 'भाषा बदलें';
	@override String get privateTitle => 'प्राइवेसी सबसे पहले';
	@override String get privateBody => 'कीमत की जांच, गड़बड़ी पहचान और प्राइस हिस्ट्री सब कुछ केवल आपके फ़ोन में ही रहता है — कोई अकाउंट या बाहरी सर्वर नहीं।';
	@override String get pickerTitle => 'किसी भी स्टोर से कीमत चुनें';
	@override String get pickerBody => 'सीधे TrackUp में स्टोर खोलें, कुकी पॉपअप अपने आप हटाएँ और कीमत पर टैप करके ट्रैकिंग शुरू करें।';
	@override String get chartsTitle => 'स्मार्ट चार्ट और क्वारंटीन सुरक्षा';
	@override String get chartsBody => '365-दिन का प्राइस ट्रेंड देखें और टारगेट सेट करें; संदिग्ध बदलाव अलर्ट से पहले अपने आप जांचे जाते हैं।';
	@override String get alertsTitle => 'क्वाइट आवर्स के साथ तुरंत अलर्ट';
	@override String get alertsBody => 'कीमत घटने, टारगेट पूरा होने या स्टॉक लौटने पर तुरंत सूचना पाएं — क्वाइट आवर्स और डील कार्ड शेयरिंग के साथ।';
	@override String get openSourceTitle => '100% ओपन सोर्स और अनलिमिटेड';
	@override String get openSourceBody => 'कोई सब्सक्रिप्शन नहीं, कोई पेवॉल नहीं, कोई विज्ञापन नहीं और आइटम की कोई सीमा नहीं। हर फ़ीचर पूरी तरह मुफ़्त है।';
	@override String get notificationsTitle => 'प्राइस ड्रॉप अलर्ट की अनुमति दें';
	@override String get notificationsBody => 'नोटिफ़िकेशन चालू करें ताकि कीमत घटते ही या टारगेट पूरा होते ही TrackUp आपको तुरंत अलर्ट कर सके।';
	@override String get allowNotifications => 'नोटिफ़िकेशन की अनुमति दें';
	@override String get notificationsEnabled => 'नोटिफ़िकेशन चालू हैं';
	@override String get batteryTitle => 'बैकग्राउंड जांच बिना रोक-टोक';
	@override String get batteryBody => 'Android बैटरी ऑप्टिमाइज़ेशन में TrackUp को Unrestricted पर सेट करें ताकि बैकग्राउंड में प्राइस चेक भरोसेमंद चलते रहें।';
	@override String get openBatterySettings => 'बैटरी सेटिंग्स खोलें';
	@override String get batteryUnrestricted => 'बैटरी Unrestricted है';
}

// Path: home
class _Translations$home$hi extends Translations$home$en {
	_Translations$home$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'फ़ोल्डर व्यू';
	@override String get listView => 'लिस्ट व्यू';
	@override String get sortWatchlist => 'वॉचलिस्ट क्रमबद्ध करें';
	@override String get notifications => 'सूचनाएं';
	@override String get settings => 'सेटिंग्स';
	@override String get search => 'खोजें';
	@override String get clearSelection => 'चयन साफ़ करें';
	@override String get backToFolders => 'फ़ोल्डर पर वापस';
	@override String get selectAll => 'सभी चुनें';
	@override String get pauseSelected => 'चयनित रोकें';
	@override String get resumeSelected => 'चयनित फिर शुरू करें';
	@override String get deleteSelected => 'चयनित हटाएं';
	@override String get totalSaved => 'कुल बचत';
	@override String get checkAll => 'सभी जांचें';
	@override String get tracked => 'ट्रैक्ड';
	@override String get priceDrops => 'कीमत घटी';
	@override String get lastCheck => 'आखिरी जांच';
	@override String get filterAll => 'सभी';
	@override String get filterActive => 'सक्रिय';
	@override String get filterPriceDropped => 'कीमत घटी';
	@override String get filterTargetHit => 'टारगेट पूरा';
	@override String get filterErrors => 'त्रुटियां';
	@override String get filterPaused => 'रुका हुआ';
	@override String get trackProduct => 'प्रोडक्ट ट्रैक करें';
	@override String get trackFirstProduct => 'पहला प्रोडक्ट ट्रैक करें';
	@override String get resetFilters => 'फ़िल्टर रीसेट करें';
	@override String get emptyTitle => 'आपकी वॉचलिस्ट तैयार है';
	@override String get emptyBody => 'किसी भी स्टोर का लिंक जोड़ें और अपने डिवाइस पर प्राइवेट प्राइस मॉनिटरिंग शुरू करने के लिए पेज पर कीमत पर टैप करें।';
	@override String get noMatchTitle => 'कोई मिलता-जुलता आइटम नहीं';
	@override String get noMatchBody => 'फ़िल्टर बदलकर देखें या सक्रिय चयन साफ़ करें।';
	@override String get checking => 'जांच हो रही है...';
}

// Path: trackSheet
class _Translations$trackSheet$hi extends Translations$trackSheet$en {
	_Translations$trackSheet$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'प्रोडक्ट ट्रैक करें';
	@override String get subtitle => 'पेज लोड करने और कीमत चुनने के लिए किसी भी स्टोर का प्रोडक्ट लिंक पेस्ट करें।';
	@override String get urlLabel => 'प्रोडक्ट URL';
	@override String get pasteFromClipboard => 'क्लिपबोर्ड से पेस्ट करें';
	@override String get continueLabel => 'आगे बढ़ें';
	@override String get clearUrl => 'URL साफ़ करें';
	@override String get invalidUrl => 'मान्य http:// या https:// प्रोडक्ट URL दर्ज करें';
	@override String get emptyClipboard => 'क्लिपबोर्ड में कोई लिंक नहीं है।';
}

// Path: settings
class _Translations$settings$hi extends Translations$settings$en {
	_Translations$settings$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'सेटिंग्स';
	@override String get appearance => 'रूप-रंग';
	@override String get theme => 'थीम';
	@override String get themeSystem => 'सिस्टम';
	@override String get themeLight => 'लाइट';
	@override String get themeDark => 'डार्क';
	@override String get dynamicColors => 'डायनामिक रंग';
	@override String get dynamicColorsSubtitle => 'समर्थित होने पर वॉलपेपर रंग मिलाएं';
	@override String get accentTone => 'एक्सेंट रंग';
	@override String get language => 'भाषा';
	@override String get displaySize => 'डिस्प्ले आकार (DPI)';
	@override String get displaySizeSubtitle => 'पूरे ऐप का इंटरफ़ेस आकार बदलें';
	@override String get trackingNotifications => 'ट्रैकिंग और सूचनाएं';
	@override String get checkInterval => 'जांच अंतराल';
	@override String get defaultCurrency => 'डिफ़ॉल्ट मुद्रा';
	@override String get lastBackgroundSweep => 'आखिरी बैकग्राउंड जांच';
	@override String get noSweepYet => 'अभी तक कोई बैकग्राउंड जांच नहीं हुई';
	@override String get headsUpPriceRises => 'कीमत बढ़ने पर हेड्स-अप अलर्ट';
	@override String get headsUpSubtitle => 'प्राथमिकता पॉप-अप बैनर दिखाएं';
	@override String get desktopWebView => 'डिफ़ॉल्ट डेस्कटॉप WebView';
	@override String get desktopWebViewSubtitle => 'डेस्कटॉप Chrome यूज़र-एजेंट उपयोग करें';
	@override String get adBlocker => 'ऐड ब्लॉकर';
	@override String get quietHours => 'क्वाइट आवर्स';
	@override String get organizationApp => 'व्यवस्थीकरण और ऐप';
	@override String get manageTags => 'टैग प्रबंधित करें';
	@override String get backupRestore => 'बैकअप और रीस्टोर';
	@override String get recentlyDeleted => 'हाल ही में हटाया गया';
	@override String get permissions => 'अनुमतियां';
	@override String get aboutTrackUp => 'TrackUp के बारे में';
	@override String get autoCheckUpdates => 'ऑटो-अपडेट जांचें';
	@override String get autoCheckUpdatesSubtitle => 'ऐप खोलने पर GitHub Releases जांचें';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start} से ${end} तक सभी अलर्ट शांत करें';
	@override String get quietHoursSheetDesc => 'इस समय के दौरान सभी सूचनाओं और उच्च-प्राथमिकता अलार्म को शांत करें।';
	@override String get quietHoursStart => 'शुरू करने का समय';
	@override String get quietHoursEnd => 'समाप्त करने का समय';
	@override String get saveQuietHours => 'शांत समय सहेजें';
	@override String get quietHoursAllowAlarms => 'उच्च-प्राथमिकता अलार्म की अनुमति दें';
	@override String get quietHoursAllowAlarmsSubtitle => 'शांत समय के दौरान भी फुल-स्क्रीन अलार्म बजाएं';
}

// Path: permissions
class _Translations$permissions$hi extends Translations$permissions$en {
	_Translations$permissions$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'अनुमतियां';
	@override String get refreshStatus => 'स्थिति रीफ़्रेश करें';
	@override String get priceDropNotifications => 'प्राइस ड्रॉप सूचनाएं';
	@override String get priceDropNotificationsDesc => 'कीमत घटने या टारगेट पूरा होने पर TrackUp को पॉप-अप बैनर दिखाने की अनुमति देता है।';
	@override String get enableNotifications => 'सूचनाएं चालू करें';
	@override String get granted => 'अनुमति प्राप्त';
	@override String get unrestrictedBackgroundChecks => 'अप्रतिबंधित बैकग्राउंड जांच';
	@override String get unrestrictedBackgroundChecksDesc => 'Android बैटरी ऑप्टिमाइज़ेशन सेटिंग्स खोलता है ताकि आप TrackUp को Unrestricted कर सकें।';
	@override String get openBatterySettings => 'बैटरी सेटिंग्स खोलें';
	@override String get unrestricted => 'Unrestricted';
	@override String get lastBackgroundSweep => 'आखिरी बैकग्राउंड जांच';
	@override String get openSystemSettings => 'सिस्टम सेटिंग्स खोलें';
	@override String get alarmsReminders => 'अलार्म और रिमाइंडर';
	@override String get alarmsRemindersDesc => 'उच्च-प्राथमिकता आइटम के लिए तुरंत अलार्म चलाने की अनुमति देता है (शांत समय का पालन करता है)।';
	@override String get allowed => 'अनुमति है';
	@override String get openAlarmSettings => 'अलार्म सेटिंग्स खोलें';
	@override String get fullScreenAlarms => 'फुल-स्क्रीन अलार्म';
	@override String get fullScreenAlarmsDesc => 'लॉक स्क्रीन पर और अन्य ऐप्स के ऊपर उच्च-प्राथमिकता अलार्म को फुल-स्क्रीन में दिखाने की अनुमति देता है।';
	@override String get openFullScreenAlarmSettings => 'फुल-स्क्रीन सेटिंग्स खोलें';
}

// Path: about
class _Translations$about$hi extends Translations$about$en {
	_Translations$about$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp के बारे में';
	@override String get appName => 'TrackUp';
	@override String get description => 'पूरी तरह ओपन-सोर्स, प्राइवेट प्राइस ट्रैकर जो 100% आपके डिवाइस पर चलता है। कोई अकाउंट नहीं, कोई विज्ञापन नहीं और कोई डेटा संग्रह नहीं।';
	@override String get builtBy => 'निर्माता: बुरहानुद्दीन बोहरा';
	@override String get version => 'संस्करण';
	@override String get diagnosticsDebug => 'डायग्नोस्टिक्स और डिबग टूल';
	@override String get sourceCode => 'सोर्स कोड';
	@override String get releasesUpdates => 'रिलीज़ और अपडेट';
	@override String get releasesSubtitle => 'नए APK के लिए GitHub Releases देखें';
	@override String get reportBug => 'बग रिपोर्ट करें या फ़ीचर सुझाएं';
	@override String get reportBugSubtitle => 'GitHub पर इश्यू खोलें';
	@override String get license => 'लाइसेंस';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'ओपन-सोर्स लाइसेंस';
	@override String get openSourceLicensesSubtitle => 'थर्ड-पार्टी पैकेज नोटिस देखें';
	@override String get openLinkError => 'ब्राउज़र में लिंक नहीं खुल सका।';
	@override String get checkForUpdates => 'अपडेट जांचें';
	@override String get checkingForUpdates => 'GitHub Releases जांचा जा रहा है...';
	@override String get upToDate => 'आप पहले से ही नवीनतम संस्करण उपयोग कर रहे हैं।';
	@override String get updateCheckFailed => 'अभी अपडेट की जांच नहीं हो सकी।';
}

// Path: productDetails
class _Translations$productDetails$hi extends Translations$productDetails$en {
	_Translations$productDetails$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get current => 'वर्तमान';
	@override String get target => 'टारगेट';
	@override String get notSet => 'सेट नहीं';
	@override String lowest({required Object range}) => 'न्यूनतम (${range})';
	@override String highest({required Object range}) => 'अधिकतम (${range})';
	@override String get priceHistory => 'प्राइस हिस्ट्री';
	@override String get watchLog => 'वॉच लॉग';
	@override String get checkNow => 'अभी जांचें';
	@override String get clearLog => 'लॉग साफ़ करें';
	@override String get watchLogCleared => 'वॉच लॉग साफ़ हो गया।';
}

// Path: update
class _Translations$update$hi extends Translations$update$en {
	_Translations$update$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'नया अपडेट उपलब्ध है';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'नया क्या है';
	@override String get noReleaseNotes => 'बग सुधार और प्रदर्शन में बेहतरी।';
	@override String get updateNow => 'अभी अपडेट करें';
	@override String get downloadApk => 'APK डाउनलोड करें';
	@override String downloading({required Object percent}) => 'APK डाउनलोड हो रहा है... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 चेकसम सत्यापित हो रहा है...';
	@override String get startingInstaller => 'Android इंस्टॉलर खोला जा रहा है...';
	@override String savedToDownloads({required Object path}) => '${path} में सहेजा गया';
	@override String get installPermissionNeeded => 'Android सेटिंग्स में TrackUp को अपडेट इंस्टॉल करने की अनुमति दें, फिर दोबारा अभी अपडेट करें पर टैप करें।';
	@override String get openSettings => 'सेटिंग्स खोलें';
	@override String get skipVersion => 'यह संस्करण छोड़ें';
	@override String get viewOnGithub => 'GitHub पर देखें';
	@override String get cancelDownload => 'रद्द करें';
	@override String downloadFailed({required Object error}) => 'अपडेट विफल रहा: ${error}';
}

// Path: alarm
class _Translations$alarm$hi extends Translations$alarm$en {
	_Translations$alarm$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get title => 'हाई-प्रायोरिटी अलार्म';
	@override String get subtitleDefault => 'अलार्म जैसा अलर्ट चलाएं (शांत समय का पालन करता है)';
	@override String get subtitlePrice => 'कीमत बदलने पर अलार्म (शांत समय का पालन करता है)';
	@override String get subtitleVisual => 'बड़े दृश्य परिवर्तन पर अलार्म (शांत समय का पालन करता है)';
	@override String get badge => 'अलार्म';
	@override String get permissionSnackBar => 'विश्वसनीय अलार्म के लिए TrackUp को "Alarms and reminders" की अनुमति दें।';
}

// Path: visual
class _Translations$visual$hi extends Translations$visual$en {
	_Translations$visual$hi._(TranslationsHi root) : this._root = root, super.internal(root);

	final TranslationsHi _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'कीमत चुनें';
	@override String get trackVisual => 'विज़ुअल ट्रैक करें';
	@override String get badge => 'विज़ुअल';
	@override String get visualWatch => 'विज़ुअल वॉच';
	@override String get fullView => 'पूरा व्यू';
	@override String get cropRegion => 'एरिया क्रॉप करें';
	@override String get cropHint => 'देखने वाला हिस्सा चुनने के लिए बॉक्स या कोने ड्रैग करें।';
	@override String get scrollHint => 'जिसे मॉनिटर करना है उस हिस्से तक स्क्रॉल करके कैप्चर करें।';
	@override String get capturing => 'कैप्चर हो रहा है...';
	@override String get captureAndTrack => 'कैप्चर और ट्रैक';
	@override String get captureFailed => 'स्क्रीनशॉट नहीं लिया जा सका। फिर से प्रयास करें।';
	@override String get confirmTitle => 'विज़ुअल बदलाव ट्रैक करें';
	@override String get watchName => 'नाम';
	@override String alertThresholdTitle({required Object percent}) => 'अलर्ट सीमा: ${percent}% विज़ुअल बदलाव';
	@override String alertThresholdSubtitle({required Object percent}) => 'कम से कम ${percent}% क्षेत्र बदलने पर सूचित करें।';
	@override String get thresholdLabel => 'विज़ुअल बदलाव सीमा';
	@override String get updateBaseline => 'बेसलाइन अपडेट करें';
	@override String get saveVisualWatch => 'विज़ुअल वॉच सहेजें';
	@override String get recaptureArea => 'पेज / एरिया दोबारा कैप्चर करें';
	@override String get recaptureShort => 'फिर कैप्चर';
	@override String get baseline => 'बेसलाइन';
	@override String changedStatus({required Object percent}) => 'बदला · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'कोई बदलाव नहीं · ${percent}%';
	@override String get modeLabel => 'मोड';
	@override String get lastDiffLabel => 'पिछला अंतर';
	@override String get thresholdMetric => 'सीमा';
	@override String get statusLabel => 'स्थिति';
	@override String get statusChanged => 'बदला';
	@override String get statusUnchanged => 'अपरिवर्तित';
	@override String get diffTab => 'विज़ुअल अंतर';
	@override String get comparisonTitle => 'विज़ुअल तुलना';
	@override String get viewOriginal => 'मूल';
	@override String get viewLatest => 'नवीनतम';
	@override String get viewBefore => 'पहले';
	@override String get viewDiff => 'अंतर';
	@override String get noScreenshotYet => 'अभी तक कोई स्क्रीनशॉट नहीं है।';
	@override String get noVisualChangeYet => 'अभी तक कोई विज़ुअल बदलाव दर्ज नहीं है।';
	@override String get setAsBaseline => 'बेसलाइन के रूप में सेट करें';
	@override String get baselineUpdated => 'बेसलाइन स्क्रीनशॉट अपडेट किया गया।';
	@override String get logChanged => 'विज़ुअल बदलाव मिला';
	@override String get logNoChangeSingle => 'कोई विज़ुअल बदलाव नहीं';
	@override String logNoChangeMany({required Object count}) => 'कोई विज़ुअल बदलाव नहीं · ${count} जांच';
	@override String get notifBadge => 'विज़ुअल';
	@override String notifDetail({required Object percent}) => 'विज़ुअल बदलाव (+${percent}%)';
}

/// The flat map containing all translations for locale <hi>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsHi {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'रद्द करें',
			'common.save' => 'सहेजें',
			'common.continueLabel' => 'आगे बढ़ें',
			'common.close' => 'बंद करें',
			'common.search' => 'खोजें',
			'common.clear' => 'साफ़ करें',
			'common.done' => 'पूर्ण',
			'common.reset' => 'रीसेट',
			'common.paste' => 'पेस्ट करें',
			'languagePicker.title' => 'भाषा चुनें',
			'languagePicker.searchHint' => 'भाषा या देश खोजें...',
			'languagePicker.defaultBadge' => 'डिफ़ॉल्ट',
			'onboarding.skip' => 'छोड़ें',
			'onboarding.next' => 'अगला',
			'onboarding.getStarted' => 'शुरू करें',
			'onboarding.languageTitle' => 'अपनी भाषा चुनें',
			'onboarding.languageBody' => 'TrackUp के लिए अपनी पसंदीदा भाषा चुनें। अंग्रेज़ी डिफ़ॉल्ट है और आप इसे सेटिंग्स से कभी भी बदल सकते हैं।',
			'onboarding.chooseLanguage' => 'भाषा बदलें',
			'onboarding.privateTitle' => 'प्राइवेसी सबसे पहले',
			'onboarding.privateBody' => 'कीमत की जांच, गड़बड़ी पहचान और प्राइस हिस्ट्री सब कुछ केवल आपके फ़ोन में ही रहता है — कोई अकाउंट या बाहरी सर्वर नहीं।',
			'onboarding.pickerTitle' => 'किसी भी स्टोर से कीमत चुनें',
			'onboarding.pickerBody' => 'सीधे TrackUp में स्टोर खोलें, कुकी पॉपअप अपने आप हटाएँ और कीमत पर टैप करके ट्रैकिंग शुरू करें।',
			'onboarding.chartsTitle' => 'स्मार्ट चार्ट और क्वारंटीन सुरक्षा',
			'onboarding.chartsBody' => '365-दिन का प्राइस ट्रेंड देखें और टारगेट सेट करें; संदिग्ध बदलाव अलर्ट से पहले अपने आप जांचे जाते हैं।',
			'onboarding.alertsTitle' => 'क्वाइट आवर्स के साथ तुरंत अलर्ट',
			'onboarding.alertsBody' => 'कीमत घटने, टारगेट पूरा होने या स्टॉक लौटने पर तुरंत सूचना पाएं — क्वाइट आवर्स और डील कार्ड शेयरिंग के साथ।',
			'onboarding.openSourceTitle' => '100% ओपन सोर्स और अनलिमिटेड',
			'onboarding.openSourceBody' => 'कोई सब्सक्रिप्शन नहीं, कोई पेवॉल नहीं, कोई विज्ञापन नहीं और आइटम की कोई सीमा नहीं। हर फ़ीचर पूरी तरह मुफ़्त है।',
			'onboarding.notificationsTitle' => 'प्राइस ड्रॉप अलर्ट की अनुमति दें',
			'onboarding.notificationsBody' => 'नोटिफ़िकेशन चालू करें ताकि कीमत घटते ही या टारगेट पूरा होते ही TrackUp आपको तुरंत अलर्ट कर सके।',
			'onboarding.allowNotifications' => 'नोटिफ़िकेशन की अनुमति दें',
			'onboarding.notificationsEnabled' => 'नोटिफ़िकेशन चालू हैं',
			'onboarding.batteryTitle' => 'बैकग्राउंड जांच बिना रोक-टोक',
			'onboarding.batteryBody' => 'Android बैटरी ऑप्टिमाइज़ेशन में TrackUp को Unrestricted पर सेट करें ताकि बैकग्राउंड में प्राइस चेक भरोसेमंद चलते रहें।',
			'onboarding.openBatterySettings' => 'बैटरी सेटिंग्स खोलें',
			'onboarding.batteryUnrestricted' => 'बैटरी Unrestricted है',
			'home.title' => 'TrackUp',
			'home.folderView' => 'फ़ोल्डर व्यू',
			'home.listView' => 'लिस्ट व्यू',
			'home.sortWatchlist' => 'वॉचलिस्ट क्रमबद्ध करें',
			'home.notifications' => 'सूचनाएं',
			'home.settings' => 'सेटिंग्स',
			'home.search' => 'खोजें',
			'home.clearSelection' => 'चयन साफ़ करें',
			'home.backToFolders' => 'फ़ोल्डर पर वापस',
			'home.selectAll' => 'सभी चुनें',
			'home.pauseSelected' => 'चयनित रोकें',
			'home.resumeSelected' => 'चयनित फिर शुरू करें',
			'home.deleteSelected' => 'चयनित हटाएं',
			'home.totalSaved' => 'कुल बचत',
			'home.checkAll' => 'सभी जांचें',
			'home.tracked' => 'ट्रैक्ड',
			'home.priceDrops' => 'कीमत घटी',
			'home.lastCheck' => 'आखिरी जांच',
			'home.filterAll' => 'सभी',
			'home.filterActive' => 'सक्रिय',
			'home.filterPriceDropped' => 'कीमत घटी',
			'home.filterTargetHit' => 'टारगेट पूरा',
			'home.filterErrors' => 'त्रुटियां',
			'home.filterPaused' => 'रुका हुआ',
			'home.trackProduct' => 'प्रोडक्ट ट्रैक करें',
			'home.trackFirstProduct' => 'पहला प्रोडक्ट ट्रैक करें',
			'home.resetFilters' => 'फ़िल्टर रीसेट करें',
			'home.emptyTitle' => 'आपकी वॉचलिस्ट तैयार है',
			'home.emptyBody' => 'किसी भी स्टोर का लिंक जोड़ें और अपने डिवाइस पर प्राइवेट प्राइस मॉनिटरिंग शुरू करने के लिए पेज पर कीमत पर टैप करें।',
			'home.noMatchTitle' => 'कोई मिलता-जुलता आइटम नहीं',
			'home.noMatchBody' => 'फ़िल्टर बदलकर देखें या सक्रिय चयन साफ़ करें।',
			'home.checking' => 'जांच हो रही है...',
			'trackSheet.title' => 'प्रोडक्ट ट्रैक करें',
			'trackSheet.subtitle' => 'पेज लोड करने और कीमत चुनने के लिए किसी भी स्टोर का प्रोडक्ट लिंक पेस्ट करें।',
			'trackSheet.urlLabel' => 'प्रोडक्ट URL',
			'trackSheet.pasteFromClipboard' => 'क्लिपबोर्ड से पेस्ट करें',
			'trackSheet.continueLabel' => 'आगे बढ़ें',
			'trackSheet.clearUrl' => 'URL साफ़ करें',
			'trackSheet.invalidUrl' => 'मान्य http:// या https:// प्रोडक्ट URL दर्ज करें',
			'trackSheet.emptyClipboard' => 'क्लिपबोर्ड में कोई लिंक नहीं है।',
			'settings.title' => 'सेटिंग्स',
			'settings.appearance' => 'रूप-रंग',
			'settings.theme' => 'थीम',
			'settings.themeSystem' => 'सिस्टम',
			'settings.themeLight' => 'लाइट',
			'settings.themeDark' => 'डार्क',
			'settings.dynamicColors' => 'डायनामिक रंग',
			'settings.dynamicColorsSubtitle' => 'समर्थित होने पर वॉलपेपर रंग मिलाएं',
			'settings.accentTone' => 'एक्सेंट रंग',
			'settings.language' => 'भाषा',
			'settings.displaySize' => 'डिस्प्ले आकार (DPI)',
			'settings.displaySizeSubtitle' => 'पूरे ऐप का इंटरफ़ेस आकार बदलें',
			'settings.trackingNotifications' => 'ट्रैकिंग और सूचनाएं',
			'settings.checkInterval' => 'जांच अंतराल',
			'settings.defaultCurrency' => 'डिफ़ॉल्ट मुद्रा',
			'settings.lastBackgroundSweep' => 'आखिरी बैकग्राउंड जांच',
			'settings.noSweepYet' => 'अभी तक कोई बैकग्राउंड जांच नहीं हुई',
			'settings.headsUpPriceRises' => 'कीमत बढ़ने पर हेड्स-अप अलर्ट',
			'settings.headsUpSubtitle' => 'प्राथमिकता पॉप-अप बैनर दिखाएं',
			'settings.desktopWebView' => 'डिफ़ॉल्ट डेस्कटॉप WebView',
			'settings.desktopWebViewSubtitle' => 'डेस्कटॉप Chrome यूज़र-एजेंट उपयोग करें',
			'settings.adBlocker' => 'ऐड ब्लॉकर',
			'settings.quietHours' => 'क्वाइट आवर्स',
			'settings.organizationApp' => 'व्यवस्थीकरण और ऐप',
			'settings.manageTags' => 'टैग प्रबंधित करें',
			'settings.backupRestore' => 'बैकअप और रीस्टोर',
			'settings.recentlyDeleted' => 'हाल ही में हटाया गया',
			'settings.permissions' => 'अनुमतियां',
			'settings.aboutTrackUp' => 'TrackUp के बारे में',
			'settings.autoCheckUpdates' => 'ऑटो-अपडेट जांचें',
			'settings.autoCheckUpdatesSubtitle' => 'ऐप खोलने पर GitHub Releases जांचें',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start} से ${end} तक सभी अलर्ट शांत करें',
			'settings.quietHoursSheetDesc' => 'इस समय के दौरान सभी सूचनाओं और उच्च-प्राथमिकता अलार्म को शांत करें।',
			'settings.quietHoursStart' => 'शुरू करने का समय',
			'settings.quietHoursEnd' => 'समाप्त करने का समय',
			'settings.saveQuietHours' => 'शांत समय सहेजें',
			'settings.quietHoursAllowAlarms' => 'उच्च-प्राथमिकता अलार्म की अनुमति दें',
			'settings.quietHoursAllowAlarmsSubtitle' => 'शांत समय के दौरान भी फुल-स्क्रीन अलार्म बजाएं',
			'permissions.title' => 'अनुमतियां',
			'permissions.refreshStatus' => 'स्थिति रीफ़्रेश करें',
			'permissions.priceDropNotifications' => 'प्राइस ड्रॉप सूचनाएं',
			'permissions.priceDropNotificationsDesc' => 'कीमत घटने या टारगेट पूरा होने पर TrackUp को पॉप-अप बैनर दिखाने की अनुमति देता है।',
			'permissions.enableNotifications' => 'सूचनाएं चालू करें',
			'permissions.granted' => 'अनुमति प्राप्त',
			'permissions.unrestrictedBackgroundChecks' => 'अप्रतिबंधित बैकग्राउंड जांच',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Android बैटरी ऑप्टिमाइज़ेशन सेटिंग्स खोलता है ताकि आप TrackUp को Unrestricted कर सकें।',
			'permissions.openBatterySettings' => 'बैटरी सेटिंग्स खोलें',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'आखिरी बैकग्राउंड जांच',
			'permissions.openSystemSettings' => 'सिस्टम सेटिंग्स खोलें',
			'permissions.alarmsReminders' => 'अलार्म और रिमाइंडर',
			'permissions.alarmsRemindersDesc' => 'उच्च-प्राथमिकता आइटम के लिए तुरंत अलार्म चलाने की अनुमति देता है (शांत समय का पालन करता है)।',
			'permissions.allowed' => 'अनुमति है',
			'permissions.openAlarmSettings' => 'अलार्म सेटिंग्स खोलें',
			'permissions.fullScreenAlarms' => 'फुल-स्क्रीन अलार्म',
			'permissions.fullScreenAlarmsDesc' => 'लॉक स्क्रीन पर और अन्य ऐप्स के ऊपर उच्च-प्राथमिकता अलार्म को फुल-स्क्रीन में दिखाने की अनुमति देता है।',
			'permissions.openFullScreenAlarmSettings' => 'फुल-स्क्रीन सेटिंग्स खोलें',
			'about.title' => 'TrackUp के बारे में',
			'about.appName' => 'TrackUp',
			'about.description' => 'पूरी तरह ओपन-सोर्स, प्राइवेट प्राइस ट्रैकर जो 100% आपके डिवाइस पर चलता है। कोई अकाउंट नहीं, कोई विज्ञापन नहीं और कोई डेटा संग्रह नहीं।',
			'about.builtBy' => 'निर्माता: बुरहानुद्दीन बोहरा',
			'about.version' => 'संस्करण',
			'about.diagnosticsDebug' => 'डायग्नोस्टिक्स और डिबग टूल',
			'about.sourceCode' => 'सोर्स कोड',
			'about.releasesUpdates' => 'रिलीज़ और अपडेट',
			'about.releasesSubtitle' => 'नए APK के लिए GitHub Releases देखें',
			'about.reportBug' => 'बग रिपोर्ट करें या फ़ीचर सुझाएं',
			'about.reportBugSubtitle' => 'GitHub पर इश्यू खोलें',
			'about.license' => 'लाइसेंस',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'ओपन-सोर्स लाइसेंस',
			'about.openSourceLicensesSubtitle' => 'थर्ड-पार्टी पैकेज नोटिस देखें',
			'about.openLinkError' => 'ब्राउज़र में लिंक नहीं खुल सका।',
			'about.checkForUpdates' => 'अपडेट जांचें',
			'about.checkingForUpdates' => 'GitHub Releases जांचा जा रहा है...',
			'about.upToDate' => 'आप पहले से ही नवीनतम संस्करण उपयोग कर रहे हैं।',
			'about.updateCheckFailed' => 'अभी अपडेट की जांच नहीं हो सकी।',
			'productDetails.current' => 'वर्तमान',
			'productDetails.target' => 'टारगेट',
			'productDetails.notSet' => 'सेट नहीं',
			'productDetails.lowest' => ({required Object range}) => 'न्यूनतम (${range})',
			'productDetails.highest' => ({required Object range}) => 'अधिकतम (${range})',
			'productDetails.priceHistory' => 'प्राइस हिस्ट्री',
			'productDetails.watchLog' => 'वॉच लॉग',
			'productDetails.checkNow' => 'अभी जांचें',
			'productDetails.clearLog' => 'लॉग साफ़ करें',
			'productDetails.watchLogCleared' => 'वॉच लॉग साफ़ हो गया।',
			'update.title' => 'नया अपडेट उपलब्ध है',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'नया क्या है',
			'update.noReleaseNotes' => 'बग सुधार और प्रदर्शन में बेहतरी।',
			'update.updateNow' => 'अभी अपडेट करें',
			'update.downloadApk' => 'APK डाउनलोड करें',
			'update.downloading' => ({required Object percent}) => 'APK डाउनलोड हो रहा है... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 चेकसम सत्यापित हो रहा है...',
			'update.startingInstaller' => 'Android इंस्टॉलर खोला जा रहा है...',
			'update.savedToDownloads' => ({required Object path}) => '${path} में सहेजा गया',
			'update.installPermissionNeeded' => 'Android सेटिंग्स में TrackUp को अपडेट इंस्टॉल करने की अनुमति दें, फिर दोबारा अभी अपडेट करें पर टैप करें।',
			'update.openSettings' => 'सेटिंग्स खोलें',
			'update.skipVersion' => 'यह संस्करण छोड़ें',
			'update.viewOnGithub' => 'GitHub पर देखें',
			'update.cancelDownload' => 'रद्द करें',
			'update.downloadFailed' => ({required Object error}) => 'अपडेट विफल रहा: ${error}',
			'alarm.title' => 'हाई-प्रायोरिटी अलार्म',
			'alarm.subtitleDefault' => 'अलार्म जैसा अलर्ट चलाएं (शांत समय का पालन करता है)',
			'alarm.subtitlePrice' => 'कीमत बदलने पर अलार्म (शांत समय का पालन करता है)',
			'alarm.subtitleVisual' => 'बड़े दृश्य परिवर्तन पर अलार्म (शांत समय का पालन करता है)',
			'alarm.badge' => 'अलार्म',
			'alarm.permissionSnackBar' => 'विश्वसनीय अलार्म के लिए TrackUp को "Alarms and reminders" की अनुमति दें।',
			'visual.pickPrice' => 'कीमत चुनें',
			'visual.trackVisual' => 'विज़ुअल ट्रैक करें',
			'visual.badge' => 'विज़ुअल',
			'visual.visualWatch' => 'विज़ुअल वॉच',
			'visual.fullView' => 'पूरा व्यू',
			'visual.cropRegion' => 'एरिया क्रॉप करें',
			'visual.cropHint' => 'देखने वाला हिस्सा चुनने के लिए बॉक्स या कोने ड्रैग करें।',
			'visual.scrollHint' => 'जिसे मॉनिटर करना है उस हिस्से तक स्क्रॉल करके कैप्चर करें।',
			'visual.capturing' => 'कैप्चर हो रहा है...',
			'visual.captureAndTrack' => 'कैप्चर और ट्रैक',
			'visual.captureFailed' => 'स्क्रीनशॉट नहीं लिया जा सका। फिर से प्रयास करें।',
			'visual.confirmTitle' => 'विज़ुअल बदलाव ट्रैक करें',
			'visual.watchName' => 'नाम',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'अलर्ट सीमा: ${percent}% विज़ुअल बदलाव',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'कम से कम ${percent}% क्षेत्र बदलने पर सूचित करें।',
			'visual.thresholdLabel' => 'विज़ुअल बदलाव सीमा',
			'visual.updateBaseline' => 'बेसलाइन अपडेट करें',
			'visual.saveVisualWatch' => 'विज़ुअल वॉच सहेजें',
			'visual.recaptureArea' => 'पेज / एरिया दोबारा कैप्चर करें',
			'visual.recaptureShort' => 'फिर कैप्चर',
			'visual.baseline' => 'बेसलाइन',
			'visual.changedStatus' => ({required Object percent}) => 'बदला · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'कोई बदलाव नहीं · ${percent}%',
			'visual.modeLabel' => 'मोड',
			'visual.lastDiffLabel' => 'पिछला अंतर',
			'visual.thresholdMetric' => 'सीमा',
			'visual.statusLabel' => 'स्थिति',
			'visual.statusChanged' => 'बदला',
			'visual.statusUnchanged' => 'अपरिवर्तित',
			'visual.diffTab' => 'विज़ुअल अंतर',
			'visual.comparisonTitle' => 'विज़ुअल तुलना',
			'visual.viewOriginal' => 'मूल',
			'visual.viewLatest' => 'नवीनतम',
			'visual.viewBefore' => 'पहले',
			'visual.viewDiff' => 'अंतर',
			'visual.noScreenshotYet' => 'अभी तक कोई स्क्रीनशॉट नहीं है।',
			'visual.noVisualChangeYet' => 'अभी तक कोई विज़ुअल बदलाव दर्ज नहीं है।',
			'visual.setAsBaseline' => 'बेसलाइन के रूप में सेट करें',
			'visual.baselineUpdated' => 'बेसलाइन स्क्रीनशॉट अपडेट किया गया।',
			'visual.logChanged' => 'विज़ुअल बदलाव मिला',
			'visual.logNoChangeSingle' => 'कोई विज़ुअल बदलाव नहीं',
			'visual.logNoChangeMany' => ({required Object count}) => 'कोई विज़ुअल बदलाव नहीं · ${count} जांच',
			'visual.notifBadge' => 'विज़ुअल',
			'visual.notifDetail' => ({required Object percent}) => 'विज़ुअल बदलाव (+${percent}%)',
			_ => null,
		};
	}
}
