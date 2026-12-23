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
class TranslationsUr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsUr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ur,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ur>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsUr _root = this; // ignore: unused_field

	@override 
	TranslationsUr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsUr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ur common = _Translations$common$ur._(_root);
	@override late final _Translations$languagePicker$ur languagePicker = _Translations$languagePicker$ur._(_root);
	@override late final _Translations$onboarding$ur onboarding = _Translations$onboarding$ur._(_root);
	@override late final _Translations$home$ur home = _Translations$home$ur._(_root);
	@override late final _Translations$trackSheet$ur trackSheet = _Translations$trackSheet$ur._(_root);
	@override late final _Translations$settings$ur settings = _Translations$settings$ur._(_root);
	@override late final _Translations$permissions$ur permissions = _Translations$permissions$ur._(_root);
	@override late final _Translations$about$ur about = _Translations$about$ur._(_root);
	@override late final _Translations$productDetails$ur productDetails = _Translations$productDetails$ur._(_root);
	@override late final _Translations$update$ur update = _Translations$update$ur._(_root);
	@override late final _Translations$alarm$ur alarm = _Translations$alarm$ur._(_root);
	@override late final _Translations$visual$ur visual = _Translations$visual$ur._(_root);
}

// Path: common
class _Translations$common$ur extends Translations$common$en {
	_Translations$common$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'منسوخ کریں';
	@override String get save => 'محفوظ کریں';
	@override String get continueLabel => 'جاری رکھیں';
	@override String get close => 'بند کریں';
	@override String get search => 'تلاش کریں';
	@override String get clear => 'صاف کریں';
	@override String get done => 'مکمل';
	@override String get reset => 'ری سیٹ';
	@override String get paste => 'پیسٹ کریں';
}

// Path: languagePicker
class _Translations$languagePicker$ur extends Translations$languagePicker$en {
	_Translations$languagePicker$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get title => 'زبان منتخب کریں';
	@override String get searchHint => 'زبان یا ملک تلاش کریں...';
	@override String get defaultBadge => 'ڈیفالٹ';
}

// Path: onboarding
class _Translations$onboarding$ur extends Translations$onboarding$en {
	_Translations$onboarding$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get skip => 'چھوڑیں';
	@override String get next => 'اگلا';
	@override String get getStarted => 'شروع کریں';
	@override String get languageTitle => 'اپنی زبان منتخب کریں';
	@override String get languageBody => 'TrackUp کے لیے اپنی پسندیدہ زبان منتخب کریں۔ انگریزی ڈیفالٹ ہے اور آپ اسے کسی بھی وقت ترتیبات سے بدل سکتے ہیں۔';
	@override String get chooseLanguage => 'زبان بدلیں';
	@override String get privateTitle => 'بنیادی طور پر پرائیویٹ';
	@override String get privateBody => 'قیمتوں کا استخراج، غیر معمولی تبدیلی کی شناخت اور تاریخ مکمل طور پر آپ کے آلے پر رہتی ہے — کوئی اکاؤنٹ یا سرور نہیں۔';
	@override String get pickerTitle => 'کسی بھی اسٹور پر قیمت پر ٹیپ کریں';
	@override String get pickerBody => 'براہ راست TrackUp میں براؤز کریں، کوکی پاپ اپس خودکار طور پر بند کریں اور ٹریک کرنے کے لیے قیمت پر ٹیپ کریں۔';
	@override String get chartsTitle => 'اسمارٹ چارٹس اور تحفظ';
	@override String get chartsBody => '365 دنوں کے رجحانات اور ہدف کی قیمتیں دیکھیں، جبکہ مشکوک کمی الرٹ سے پہلے خودکار طور پر جانچی جاتی ہے۔';
	@override String get alertsTitle => 'فوری الرٹس اور خاموش اوقات';
	@override String get alertsBody => 'قیمت کم ہونے، ہدف تک پہنچنے یا اسٹاک واپس آنے پر فوری اطلاع پائیں — خاموش اوقات اور ڈیل کارڈ شیئرنگ کے ساتھ۔';
	@override String get openSourceTitle => '100% اوپن سورس اور لامحدود';
	@override String get openSourceBody => 'کوئی سبسکرپشن نہیں، کوئی پے وال نہیں، کوئی اشتہار نہیں اور اشیاء کی کوئی حد نہیں۔ ہر سہولت بالکل مفت ہے۔';
	@override String get notificationsTitle => 'قیمت کم ہونے کے الرٹس کی اجازت دیں';
	@override String get notificationsBody => 'اطلاعات آن کریں تاکہ قیمت کم ہوتے ہی یا ہدف پورا ہوتے ہی TrackUp آپ کو فوراً آگاہ کر سکے۔';
	@override String get allowNotifications => 'اطلاعات کی اجازت دیں';
	@override String get notificationsEnabled => 'اطلاعات فعال ہیں';
	@override String get batteryTitle => 'بغیر پابندی پس منظر جانچ';
	@override String get batteryBody => 'Android بیٹری آپٹیمائزیشن میں TrackUp کو Unrestricted پر سیٹ کریں تاکہ طے شدہ قیمت جانچ اعتماد کے ساتھ چلتی رہے۔';
	@override String get openBatterySettings => 'بیٹری کی ترتیبات کھولیں';
	@override String get batteryUnrestricted => 'بیٹری Unrestricted ہے';
}

// Path: home
class _Translations$home$ur extends Translations$home$en {
	_Translations$home$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'فولڈر منظر';
	@override String get listView => 'فہرست منظر';
	@override String get sortWatchlist => 'فہرست ترتیب دیں';
	@override String get notifications => 'اطلاعات';
	@override String get settings => 'ترتیبات';
	@override String get search => 'تلاش کریں';
	@override String get clearSelection => 'انتخاب صاف کریں';
	@override String get backToFolders => 'فولڈرز پر واپس';
	@override String get selectAll => 'سب منتخب کریں';
	@override String get pauseSelected => 'منتخب روکیں';
	@override String get resumeSelected => 'منتخب جاری کریں';
	@override String get deleteSelected => 'منتخب حذف کریں';
	@override String get totalSaved => 'کل بچت';
	@override String get checkAll => 'سب چیک کریں';
	@override String get tracked => 'ٹریک شدہ';
	@override String get priceDrops => 'قیمت میں کمی';
	@override String get lastCheck => 'آخری چیک';
	@override String get filterAll => 'سب';
	@override String get filterActive => 'فعال';
	@override String get filterPriceDropped => 'قیمت کم ہوئی';
	@override String get filterTargetHit => 'ہدف پورا';
	@override String get filterErrors => 'خرابیاں';
	@override String get filterPaused => 'رکا ہوا';
	@override String get trackProduct => 'پروڈکٹ ٹریک کریں';
	@override String get trackFirstProduct => 'پہلا پروڈکٹ ٹریک کریں';
	@override String get resetFilters => 'فلٹرز ری سیٹ کریں';
	@override String get emptyTitle => 'آپ کی واچ لسٹ تیار ہے';
	@override String get emptyBody => 'کسی بھی اسٹور کا لنک شامل کریں اور اپنے آلے پر نجی نگرانی شروع کرنے کے لیے صفحے پر قیمت پر ٹیپ کریں۔';
	@override String get noMatchTitle => 'کوئی مماثل آئٹم نہیں';
	@override String get noMatchBody => 'فلٹرز بدل کر دیکھیں یا اپنا انتخاب صاف کریں۔';
	@override String get checking => 'چیک ہو رہا ہے...';
}

// Path: trackSheet
class _Translations$trackSheet$ur extends Translations$trackSheet$en {
	_Translations$trackSheet$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get title => 'پروڈکٹ ٹریک کریں';
	@override String get subtitle => 'صفحہ لوڈ کرنے اور قیمت منتخب کرنے کے لیے کسی بھی اسٹور کا پروڈکٹ لنک درج یا پیسٹ کریں۔';
	@override String get urlLabel => 'پروڈکٹ URL';
	@override String get pasteFromClipboard => 'کلپ بورڈ سے پیسٹ کریں';
	@override String get continueLabel => 'جاری رکھیں';
	@override String get clearUrl => 'URL صاف کریں';
	@override String get invalidUrl => 'درست http:// یا https:// پروڈکٹ URL درج کریں';
	@override String get emptyClipboard => 'کلپ بورڈ میں کوئی لنک موجود نہیں ہے۔';
}

// Path: settings
class _Translations$settings$ur extends Translations$settings$en {
	_Translations$settings$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get title => 'ترتیبات';
	@override String get appearance => 'ظاہری شکل';
	@override String get theme => 'تھیم';
	@override String get themeSystem => 'سسٹم';
	@override String get themeLight => 'روشن';
	@override String get themeDark => 'تاریک';
	@override String get dynamicColors => 'متحرک رنگ';
	@override String get dynamicColorsSubtitle => 'سپورٹ ہونے پر وال پیپر کے رنگوں سے ہم آہنگ کریں';
	@override String get accentTone => 'نمایاں رنگ';
	@override String get language => 'زبان';
	@override String get displaySize => 'ڈسپلے سائز (DPI)';
	@override String get displaySizeSubtitle => 'پوری ایپ انٹرفیس کا سائز تبدیل کریں';
	@override String get trackingNotifications => 'ٹریکنگ اور اطلاعات';
	@override String get checkInterval => 'جانچ کا وقفہ';
	@override String get defaultCurrency => 'ڈیفالٹ کرنسی';
	@override String get lastBackgroundSweep => 'آخری پس منظر جانچ';
	@override String get noSweepYet => 'ابھی تک کوئی پس منظر جانچ ریکارڈ نہیں ہوئی';
	@override String get headsUpPriceRises => 'قیمت بڑھنے پر پاپ اپ الرٹ';
	@override String get headsUpSubtitle => 'ترجیحی پاپ اپ بینرز دکھائیں';
	@override String get desktopWebView => 'ڈیفالٹ ڈیسک ٹاپ WebView';
	@override String get desktopWebViewSubtitle => 'ڈیسک ٹاپ Chrome یوزر ایجنٹ استعمال کریں';
	@override String get adBlocker => 'ایڈ بلاکر';
	@override String get quietHours => 'خاموش اوقات';
	@override String get organizationApp => 'تنظیم اور ایپ';
	@override String get manageTags => 'ٹیگز منظم کریں';
	@override String get backupRestore => 'بیک اپ اور بحالی';
	@override String get recentlyDeleted => 'حال ہی میں حذف شدہ';
	@override String get permissions => 'اجازتیں';
	@override String get aboutTrackUp => 'TrackUp کے بارے میں';
	@override String get autoCheckUpdates => 'خودکار اپ ڈیٹ چیک';
	@override String get autoCheckUpdatesSubtitle => 'ایپ کھولنے پر GitHub Releases چیک کریں';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start} سے ${end} تک تمام الرٹس خاموش کریں';
	@override String get quietHoursSheetDesc => 'اس دوران تمام اطلاعات اور اعلی ترجیحی الارم خاموش کریں۔';
	@override String get quietHoursStart => 'شروع کا وقت';
	@override String get quietHoursEnd => 'ختم ہونے کا وقت';
	@override String get saveQuietHours => 'خاموش اوقات محفوظ کریں';
	@override String get quietHoursAllowAlarms => 'اعلی ترجیحی الارم کی اجازت دیں';
	@override String get quietHoursAllowAlarmsSubtitle => 'خاموش اوقات کے دوران بھی فل اسکرین الارم بجائیں';
}

// Path: permissions
class _Translations$permissions$ur extends Translations$permissions$en {
	_Translations$permissions$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get title => 'اجازتیں';
	@override String get refreshStatus => 'صورتحال تازہ کریں';
	@override String get priceDropNotifications => 'قیمت کمی کی اطلاعات';
	@override String get priceDropNotificationsDesc => 'قیمت کم ہونے یا ہدف پورا ہونے پر TrackUp کو بینرز دکھانے کی اجازت دیتا ہے۔';
	@override String get enableNotifications => 'اطلاعات فعال کریں';
	@override String get granted => 'اجازت دی گئی';
	@override String get unrestrictedBackgroundChecks => 'بغیر پابندی پس منظر جانچ';
	@override String get unrestrictedBackgroundChecksDesc => 'Android بیٹری آپٹیمائزیشن کھولتا ہے تاکہ آپ TrackUp کو Unrestricted کر سکیں۔';
	@override String get openBatterySettings => 'بیٹری کی ترتیبات کھولیں';
	@override String get unrestricted => 'Unrestricted';
	@override String get lastBackgroundSweep => 'آخری پس منظر جانچ';
	@override String get openSystemSettings => 'سسٹم ترتیبات کھولیں';
	@override String get alarmsReminders => 'الارم اور ریمائنڈرز';
	@override String get alarmsRemindersDesc => 'اعلی ترجیحی آئٹمز کے لیے فوری الارم کی اجازت دیتا ہے (خاموش اوقات کا احترام کرتا ہے)۔';
	@override String get allowed => 'اجازت ہے';
	@override String get openAlarmSettings => 'الارم سیٹنگز کھولیں';
	@override String get fullScreenAlarms => 'فل اسکرین الارمز';
	@override String get fullScreenAlarmsDesc => 'اعلیٰ ترجیحی الارمز کو لاک اسکرین اور دیگر ایپس کے اوپر فل اسکرین دکھانے کی اجازت دیتا ہے۔';
	@override String get openFullScreenAlarmSettings => 'فل اسکرین سیٹنگز کھولیں';
}

// Path: about
class _Translations$about$ur extends Translations$about$en {
	_Translations$about$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp کے بارے میں';
	@override String get appName => 'TrackUp';
	@override String get description => 'مکمل طور پر اوپن سورس، نجی پرائس ٹریکر جو 100% آپ کے آلے پر چلتا ہے۔ کوئی اکاؤنٹ، اشتہار یا ڈیٹا اکٹھا کرنا نہیں۔';
	@override String get builtBy => 'تیار کردہ: برہان الدین بوہرا';
	@override String get version => 'ورژن';
	@override String get diagnosticsDebug => 'تشخیص اور ڈیبگ ٹولز';
	@override String get sourceCode => 'سورس کوڈ';
	@override String get releasesUpdates => 'ریلیز اور اپ ڈیٹس';
	@override String get releasesSubtitle => 'نئی APK فائلوں کے لیے GitHub Releases دیکھیں';
	@override String get reportBug => 'بگ رپورٹ کریں یا فیچر تجویز کریں';
	@override String get reportBugSubtitle => 'GitHub پر ایشو کھولیں';
	@override String get license => 'لائسنس';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'اوپن سورس لائسنسز';
	@override String get openSourceLicensesSubtitle => 'تھرڈ پارٹی پیکج نوٹس دیکھیں';
	@override String get openLinkError => 'براؤزر میں لنک نہیں کھل سکا۔';
	@override String get checkForUpdates => 'اپ ڈیٹس چیک کریں';
	@override String get checkingForUpdates => 'GitHub Releases چیک ہو رہا ہے...';
	@override String get upToDate => 'آپ پہلے ہی تازہ ترین ورژن استعمال کر رہے ہیں۔';
	@override String get updateCheckFailed => 'فی الحال اپ ڈیٹس چیک نہیں کیے جا سکے۔';
}

// Path: productDetails
class _Translations$productDetails$ur extends Translations$productDetails$en {
	_Translations$productDetails$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get current => 'موجودہ';
	@override String get target => 'ہدف';
	@override String get notSet => 'مقرر نہیں';
	@override String lowest({required Object range}) => 'کم ترین (${range})';
	@override String highest({required Object range}) => 'زیادہ سے زیادہ (${range})';
	@override String get priceHistory => 'قیمت کی تاریخ';
	@override String get watchLog => 'نگرانی لاگ';
	@override String get checkNow => 'ابھی چیک کریں';
	@override String get clearLog => 'لاگ صاف کریں';
	@override String get watchLogCleared => 'نگرانی لاگ صاف کر دیا گیا۔';
}

// Path: update
class _Translations$update$ur extends Translations$update$en {
	_Translations$update$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get title => 'نیا اپ ڈیٹ دستیاب ہے';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'نیا کیا ہے';
	@override String get noReleaseNotes => 'بگ فکسز اور کارکردگی میں بہتری۔';
	@override String get updateNow => 'ابھی اپ ڈیٹ کریں';
	@override String get downloadApk => 'APK ڈاؤن لوڈ کریں';
	@override String downloading({required Object percent}) => 'APK ڈاؤن لوڈ ہو رہا ہے... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 چیک سم کی تصدیق ہو رہی ہے...';
	@override String get startingInstaller => 'Android انسٹالر کھل رہا ہے...';
	@override String savedToDownloads({required Object path}) => '${path} میں محفوظ ہو گیا';
	@override String get installPermissionNeeded => 'Android سیٹنگز میں TrackUp کو اپ ڈیٹس انسٹال کرنے کی اجازت دیں، پھر دوبارہ ابھی اپ ڈیٹ کریں پر ٹیپ کریں۔';
	@override String get openSettings => 'سیٹنگز کھولیں';
	@override String get skipVersion => 'اس ورژن کو چھوڑیں';
	@override String get viewOnGithub => 'GitHub پر دیکھیں';
	@override String get cancelDownload => 'منسوخ کریں';
	@override String downloadFailed({required Object error}) => 'اپ ڈیٹ ناکام ہوگیا: ${error}';
}

// Path: alarm
class _Translations$alarm$ur extends Translations$alarm$en {
	_Translations$alarm$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get title => 'ہائی پرائیورٹی الارم';
	@override String get subtitleDefault => 'الارم الرٹ چلائیں (خاموش اوقات کا احترام کرتا ہے)';
	@override String get subtitlePrice => 'قیمت کی تبدیلی پر الارم (خاموش اوقات کا احترام کرتا ہے)';
	@override String get subtitleVisual => 'بڑی بصری تبدیلی پر الارم (خاموش اوقات کا احترام کرتا ہے)';
	@override String get badge => 'الارم';
	@override String get permissionSnackBar => 'قابل اعتماد الارمز کے لیے TrackUp کو "Alarms and reminders" کی اجازت دیں۔';
}

// Path: visual
class _Translations$visual$ur extends Translations$visual$en {
	_Translations$visual$ur._(TranslationsUr root) : this._root = root, super.internal(root);

	final TranslationsUr _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'قیمت منتخب کریں';
	@override String get trackVisual => 'بصری ٹریکنگ';
	@override String get badge => 'بصری';
	@override String get visualWatch => 'بصری واچ';
	@override String get fullView => 'مکمل ویو';
	@override String get cropRegion => 'علاقہ کراپ کریں';
	@override String get cropHint => 'مطلوبہ حصے کو منتخب کرنے کے لیے باکس یا کونے گھسیٹیں۔';
	@override String get scrollHint => 'مطلوبہ حصے تک اسکرول کر کے کیپچر کریں۔';
	@override String get capturing => 'کیپچر ہو رہا ہے...';
	@override String get captureAndTrack => 'کیپچر اور ٹریک';
	@override String get captureFailed => 'اسکرین شاٹ نہیں لیا جا سکا۔ دوبارہ کوشش کریں۔';
	@override String get confirmTitle => 'بصری تبدیلیاں ٹریک کریں';
	@override String get watchName => 'نام';
	@override String alertThresholdTitle({required Object percent}) => 'الرٹ حد: ${percent}% بصری تبدیلی';
	@override String alertThresholdSubtitle({required Object percent}) => 'کم از کم ${percent}% حصہ بدلنے پر اطلاع دیں۔';
	@override String get thresholdLabel => 'بصری تبدیلی کی حد';
	@override String get updateBaseline => 'بیس لائن اپ ڈیٹ کریں';
	@override String get saveVisualWatch => 'بصری واچ محفوظ کریں';
	@override String get recaptureArea => 'صفحہ / حصہ دوبارہ کیپچر کریں';
	@override String get recaptureShort => 'دوبارہ کیپچر';
	@override String get baseline => 'بیس لائن';
	@override String changedStatus({required Object percent}) => 'تبدیل ہوا · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'کوئی تبدیلی نہیں · ${percent}%';
	@override String get modeLabel => 'موڈ';
	@override String get lastDiffLabel => 'آخری فرق';
	@override String get thresholdMetric => 'حد';
	@override String get statusLabel => 'حالت';
	@override String get statusChanged => 'تبدیل ہوا';
	@override String get statusUnchanged => 'بلا تبدیلی';
	@override String get diffTab => 'بصری فرق';
	@override String get comparisonTitle => 'بصری موازنہ';
	@override String get viewOriginal => 'اصل';
	@override String get viewLatest => 'تازہ ترین';
	@override String get viewBefore => 'پہلے';
	@override String get viewDiff => 'فرق';
	@override String get noScreenshotYet => 'ابھی تک کوئی اسکرین شاٹ نہیں۔';
	@override String get noVisualChangeYet => 'ابھی تک کوئی بصری تبدیلی درج نہیں۔';
	@override String get setAsBaseline => 'بیس لائن بنائیں';
	@override String get baselineUpdated => 'بیس لائن اسکرین شاٹ اپ ڈیٹ ہو گیا۔';
	@override String get logChanged => 'بصری تبدیلی ملی';
	@override String get logNoChangeSingle => 'کوئی بصری تبدیلی نہیں';
	@override String logNoChangeMany({required Object count}) => 'کوئی بصری تبدیلی نہیں · ${count} چیک';
	@override String get notifBadge => 'بصری';
	@override String notifDetail({required Object percent}) => 'بصری تبدیلی (+${percent}%)';
}

/// The flat map containing all translations for locale <ur>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsUr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'منسوخ کریں',
			'common.save' => 'محفوظ کریں',
			'common.continueLabel' => 'جاری رکھیں',
			'common.close' => 'بند کریں',
			'common.search' => 'تلاش کریں',
			'common.clear' => 'صاف کریں',
			'common.done' => 'مکمل',
			'common.reset' => 'ری سیٹ',
			'common.paste' => 'پیسٹ کریں',
			'languagePicker.title' => 'زبان منتخب کریں',
			'languagePicker.searchHint' => 'زبان یا ملک تلاش کریں...',
			'languagePicker.defaultBadge' => 'ڈیفالٹ',
			'onboarding.skip' => 'چھوڑیں',
			'onboarding.next' => 'اگلا',
			'onboarding.getStarted' => 'شروع کریں',
			'onboarding.languageTitle' => 'اپنی زبان منتخب کریں',
			'onboarding.languageBody' => 'TrackUp کے لیے اپنی پسندیدہ زبان منتخب کریں۔ انگریزی ڈیفالٹ ہے اور آپ اسے کسی بھی وقت ترتیبات سے بدل سکتے ہیں۔',
			'onboarding.chooseLanguage' => 'زبان بدلیں',
			'onboarding.privateTitle' => 'بنیادی طور پر پرائیویٹ',
			'onboarding.privateBody' => 'قیمتوں کا استخراج، غیر معمولی تبدیلی کی شناخت اور تاریخ مکمل طور پر آپ کے آلے پر رہتی ہے — کوئی اکاؤنٹ یا سرور نہیں۔',
			'onboarding.pickerTitle' => 'کسی بھی اسٹور پر قیمت پر ٹیپ کریں',
			'onboarding.pickerBody' => 'براہ راست TrackUp میں براؤز کریں، کوکی پاپ اپس خودکار طور پر بند کریں اور ٹریک کرنے کے لیے قیمت پر ٹیپ کریں۔',
			'onboarding.chartsTitle' => 'اسمارٹ چارٹس اور تحفظ',
			'onboarding.chartsBody' => '365 دنوں کے رجحانات اور ہدف کی قیمتیں دیکھیں، جبکہ مشکوک کمی الرٹ سے پہلے خودکار طور پر جانچی جاتی ہے۔',
			'onboarding.alertsTitle' => 'فوری الرٹس اور خاموش اوقات',
			'onboarding.alertsBody' => 'قیمت کم ہونے، ہدف تک پہنچنے یا اسٹاک واپس آنے پر فوری اطلاع پائیں — خاموش اوقات اور ڈیل کارڈ شیئرنگ کے ساتھ۔',
			'onboarding.openSourceTitle' => '100% اوپن سورس اور لامحدود',
			'onboarding.openSourceBody' => 'کوئی سبسکرپشن نہیں، کوئی پے وال نہیں، کوئی اشتہار نہیں اور اشیاء کی کوئی حد نہیں۔ ہر سہولت بالکل مفت ہے۔',
			'onboarding.notificationsTitle' => 'قیمت کم ہونے کے الرٹس کی اجازت دیں',
			'onboarding.notificationsBody' => 'اطلاعات آن کریں تاکہ قیمت کم ہوتے ہی یا ہدف پورا ہوتے ہی TrackUp آپ کو فوراً آگاہ کر سکے۔',
			'onboarding.allowNotifications' => 'اطلاعات کی اجازت دیں',
			'onboarding.notificationsEnabled' => 'اطلاعات فعال ہیں',
			'onboarding.batteryTitle' => 'بغیر پابندی پس منظر جانچ',
			'onboarding.batteryBody' => 'Android بیٹری آپٹیمائزیشن میں TrackUp کو Unrestricted پر سیٹ کریں تاکہ طے شدہ قیمت جانچ اعتماد کے ساتھ چلتی رہے۔',
			'onboarding.openBatterySettings' => 'بیٹری کی ترتیبات کھولیں',
			'onboarding.batteryUnrestricted' => 'بیٹری Unrestricted ہے',
			'home.title' => 'TrackUp',
			'home.folderView' => 'فولڈر منظر',
			'home.listView' => 'فہرست منظر',
			'home.sortWatchlist' => 'فہرست ترتیب دیں',
			'home.notifications' => 'اطلاعات',
			'home.settings' => 'ترتیبات',
			'home.search' => 'تلاش کریں',
			'home.clearSelection' => 'انتخاب صاف کریں',
			'home.backToFolders' => 'فولڈرز پر واپس',
			'home.selectAll' => 'سب منتخب کریں',
			'home.pauseSelected' => 'منتخب روکیں',
			'home.resumeSelected' => 'منتخب جاری کریں',
			'home.deleteSelected' => 'منتخب حذف کریں',
			'home.totalSaved' => 'کل بچت',
			'home.checkAll' => 'سب چیک کریں',
			'home.tracked' => 'ٹریک شدہ',
			'home.priceDrops' => 'قیمت میں کمی',
			'home.lastCheck' => 'آخری چیک',
			'home.filterAll' => 'سب',
			'home.filterActive' => 'فعال',
			'home.filterPriceDropped' => 'قیمت کم ہوئی',
			'home.filterTargetHit' => 'ہدف پورا',
			'home.filterErrors' => 'خرابیاں',
			'home.filterPaused' => 'رکا ہوا',
			'home.trackProduct' => 'پروڈکٹ ٹریک کریں',
			'home.trackFirstProduct' => 'پہلا پروڈکٹ ٹریک کریں',
			'home.resetFilters' => 'فلٹرز ری سیٹ کریں',
			'home.emptyTitle' => 'آپ کی واچ لسٹ تیار ہے',
			'home.emptyBody' => 'کسی بھی اسٹور کا لنک شامل کریں اور اپنے آلے پر نجی نگرانی شروع کرنے کے لیے صفحے پر قیمت پر ٹیپ کریں۔',
			'home.noMatchTitle' => 'کوئی مماثل آئٹم نہیں',
			'home.noMatchBody' => 'فلٹرز بدل کر دیکھیں یا اپنا انتخاب صاف کریں۔',
			'home.checking' => 'چیک ہو رہا ہے...',
			'trackSheet.title' => 'پروڈکٹ ٹریک کریں',
			'trackSheet.subtitle' => 'صفحہ لوڈ کرنے اور قیمت منتخب کرنے کے لیے کسی بھی اسٹور کا پروڈکٹ لنک درج یا پیسٹ کریں۔',
			'trackSheet.urlLabel' => 'پروڈکٹ URL',
			'trackSheet.pasteFromClipboard' => 'کلپ بورڈ سے پیسٹ کریں',
			'trackSheet.continueLabel' => 'جاری رکھیں',
			'trackSheet.clearUrl' => 'URL صاف کریں',
			'trackSheet.invalidUrl' => 'درست http:// یا https:// پروڈکٹ URL درج کریں',
			'trackSheet.emptyClipboard' => 'کلپ بورڈ میں کوئی لنک موجود نہیں ہے۔',
			'settings.title' => 'ترتیبات',
			'settings.appearance' => 'ظاہری شکل',
			'settings.theme' => 'تھیم',
			'settings.themeSystem' => 'سسٹم',
			'settings.themeLight' => 'روشن',
			'settings.themeDark' => 'تاریک',
			'settings.dynamicColors' => 'متحرک رنگ',
			'settings.dynamicColorsSubtitle' => 'سپورٹ ہونے پر وال پیپر کے رنگوں سے ہم آہنگ کریں',
			'settings.accentTone' => 'نمایاں رنگ',
			'settings.language' => 'زبان',
			'settings.displaySize' => 'ڈسپلے سائز (DPI)',
			'settings.displaySizeSubtitle' => 'پوری ایپ انٹرفیس کا سائز تبدیل کریں',
			'settings.trackingNotifications' => 'ٹریکنگ اور اطلاعات',
			'settings.checkInterval' => 'جانچ کا وقفہ',
			'settings.defaultCurrency' => 'ڈیفالٹ کرنسی',
			'settings.lastBackgroundSweep' => 'آخری پس منظر جانچ',
			'settings.noSweepYet' => 'ابھی تک کوئی پس منظر جانچ ریکارڈ نہیں ہوئی',
			'settings.headsUpPriceRises' => 'قیمت بڑھنے پر پاپ اپ الرٹ',
			'settings.headsUpSubtitle' => 'ترجیحی پاپ اپ بینرز دکھائیں',
			'settings.desktopWebView' => 'ڈیفالٹ ڈیسک ٹاپ WebView',
			'settings.desktopWebViewSubtitle' => 'ڈیسک ٹاپ Chrome یوزر ایجنٹ استعمال کریں',
			'settings.adBlocker' => 'ایڈ بلاکر',
			'settings.quietHours' => 'خاموش اوقات',
			'settings.organizationApp' => 'تنظیم اور ایپ',
			'settings.manageTags' => 'ٹیگز منظم کریں',
			'settings.backupRestore' => 'بیک اپ اور بحالی',
			'settings.recentlyDeleted' => 'حال ہی میں حذف شدہ',
			'settings.permissions' => 'اجازتیں',
			'settings.aboutTrackUp' => 'TrackUp کے بارے میں',
			'settings.autoCheckUpdates' => 'خودکار اپ ڈیٹ چیک',
			'settings.autoCheckUpdatesSubtitle' => 'ایپ کھولنے پر GitHub Releases چیک کریں',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start} سے ${end} تک تمام الرٹس خاموش کریں',
			'settings.quietHoursSheetDesc' => 'اس دوران تمام اطلاعات اور اعلی ترجیحی الارم خاموش کریں۔',
			'settings.quietHoursStart' => 'شروع کا وقت',
			'settings.quietHoursEnd' => 'ختم ہونے کا وقت',
			'settings.saveQuietHours' => 'خاموش اوقات محفوظ کریں',
			'settings.quietHoursAllowAlarms' => 'اعلی ترجیحی الارم کی اجازت دیں',
			'settings.quietHoursAllowAlarmsSubtitle' => 'خاموش اوقات کے دوران بھی فل اسکرین الارم بجائیں',
			'permissions.title' => 'اجازتیں',
			'permissions.refreshStatus' => 'صورتحال تازہ کریں',
			'permissions.priceDropNotifications' => 'قیمت کمی کی اطلاعات',
			'permissions.priceDropNotificationsDesc' => 'قیمت کم ہونے یا ہدف پورا ہونے پر TrackUp کو بینرز دکھانے کی اجازت دیتا ہے۔',
			'permissions.enableNotifications' => 'اطلاعات فعال کریں',
			'permissions.granted' => 'اجازت دی گئی',
			'permissions.unrestrictedBackgroundChecks' => 'بغیر پابندی پس منظر جانچ',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Android بیٹری آپٹیمائزیشن کھولتا ہے تاکہ آپ TrackUp کو Unrestricted کر سکیں۔',
			'permissions.openBatterySettings' => 'بیٹری کی ترتیبات کھولیں',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'آخری پس منظر جانچ',
			'permissions.openSystemSettings' => 'سسٹم ترتیبات کھولیں',
			'permissions.alarmsReminders' => 'الارم اور ریمائنڈرز',
			'permissions.alarmsRemindersDesc' => 'اعلی ترجیحی آئٹمز کے لیے فوری الارم کی اجازت دیتا ہے (خاموش اوقات کا احترام کرتا ہے)۔',
			'permissions.allowed' => 'اجازت ہے',
			'permissions.openAlarmSettings' => 'الارم سیٹنگز کھولیں',
			'permissions.fullScreenAlarms' => 'فل اسکرین الارمز',
			'permissions.fullScreenAlarmsDesc' => 'اعلیٰ ترجیحی الارمز کو لاک اسکرین اور دیگر ایپس کے اوپر فل اسکرین دکھانے کی اجازت دیتا ہے۔',
			'permissions.openFullScreenAlarmSettings' => 'فل اسکرین سیٹنگز کھولیں',
			'about.title' => 'TrackUp کے بارے میں',
			'about.appName' => 'TrackUp',
			'about.description' => 'مکمل طور پر اوپن سورس، نجی پرائس ٹریکر جو 100% آپ کے آلے پر چلتا ہے۔ کوئی اکاؤنٹ، اشتہار یا ڈیٹا اکٹھا کرنا نہیں۔',
			'about.builtBy' => 'تیار کردہ: برہان الدین بوہرا',
			'about.version' => 'ورژن',
			'about.diagnosticsDebug' => 'تشخیص اور ڈیبگ ٹولز',
			'about.sourceCode' => 'سورس کوڈ',
			'about.releasesUpdates' => 'ریلیز اور اپ ڈیٹس',
			'about.releasesSubtitle' => 'نئی APK فائلوں کے لیے GitHub Releases دیکھیں',
			'about.reportBug' => 'بگ رپورٹ کریں یا فیچر تجویز کریں',
			'about.reportBugSubtitle' => 'GitHub پر ایشو کھولیں',
			'about.license' => 'لائسنس',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'اوپن سورس لائسنسز',
			'about.openSourceLicensesSubtitle' => 'تھرڈ پارٹی پیکج نوٹس دیکھیں',
			'about.openLinkError' => 'براؤزر میں لنک نہیں کھل سکا۔',
			'about.checkForUpdates' => 'اپ ڈیٹس چیک کریں',
			'about.checkingForUpdates' => 'GitHub Releases چیک ہو رہا ہے...',
			'about.upToDate' => 'آپ پہلے ہی تازہ ترین ورژن استعمال کر رہے ہیں۔',
			'about.updateCheckFailed' => 'فی الحال اپ ڈیٹس چیک نہیں کیے جا سکے۔',
			'productDetails.current' => 'موجودہ',
			'productDetails.target' => 'ہدف',
			'productDetails.notSet' => 'مقرر نہیں',
			'productDetails.lowest' => ({required Object range}) => 'کم ترین (${range})',
			'productDetails.highest' => ({required Object range}) => 'زیادہ سے زیادہ (${range})',
			'productDetails.priceHistory' => 'قیمت کی تاریخ',
			'productDetails.watchLog' => 'نگرانی لاگ',
			'productDetails.checkNow' => 'ابھی چیک کریں',
			'productDetails.clearLog' => 'لاگ صاف کریں',
			'productDetails.watchLogCleared' => 'نگرانی لاگ صاف کر دیا گیا۔',
			'update.title' => 'نیا اپ ڈیٹ دستیاب ہے',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'نیا کیا ہے',
			'update.noReleaseNotes' => 'بگ فکسز اور کارکردگی میں بہتری۔',
			'update.updateNow' => 'ابھی اپ ڈیٹ کریں',
			'update.downloadApk' => 'APK ڈاؤن لوڈ کریں',
			'update.downloading' => ({required Object percent}) => 'APK ڈاؤن لوڈ ہو رہا ہے... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 چیک سم کی تصدیق ہو رہی ہے...',
			'update.startingInstaller' => 'Android انسٹالر کھل رہا ہے...',
			'update.savedToDownloads' => ({required Object path}) => '${path} میں محفوظ ہو گیا',
			'update.installPermissionNeeded' => 'Android سیٹنگز میں TrackUp کو اپ ڈیٹس انسٹال کرنے کی اجازت دیں، پھر دوبارہ ابھی اپ ڈیٹ کریں پر ٹیپ کریں۔',
			'update.openSettings' => 'سیٹنگز کھولیں',
			'update.skipVersion' => 'اس ورژن کو چھوڑیں',
			'update.viewOnGithub' => 'GitHub پر دیکھیں',
			'update.cancelDownload' => 'منسوخ کریں',
			'update.downloadFailed' => ({required Object error}) => 'اپ ڈیٹ ناکام ہوگیا: ${error}',
			'alarm.title' => 'ہائی پرائیورٹی الارم',
			'alarm.subtitleDefault' => 'الارم الرٹ چلائیں (خاموش اوقات کا احترام کرتا ہے)',
			'alarm.subtitlePrice' => 'قیمت کی تبدیلی پر الارم (خاموش اوقات کا احترام کرتا ہے)',
			'alarm.subtitleVisual' => 'بڑی بصری تبدیلی پر الارم (خاموش اوقات کا احترام کرتا ہے)',
			'alarm.badge' => 'الارم',
			'alarm.permissionSnackBar' => 'قابل اعتماد الارمز کے لیے TrackUp کو "Alarms and reminders" کی اجازت دیں۔',
			'visual.pickPrice' => 'قیمت منتخب کریں',
			'visual.trackVisual' => 'بصری ٹریکنگ',
			'visual.badge' => 'بصری',
			'visual.visualWatch' => 'بصری واچ',
			'visual.fullView' => 'مکمل ویو',
			'visual.cropRegion' => 'علاقہ کراپ کریں',
			'visual.cropHint' => 'مطلوبہ حصے کو منتخب کرنے کے لیے باکس یا کونے گھسیٹیں۔',
			'visual.scrollHint' => 'مطلوبہ حصے تک اسکرول کر کے کیپچر کریں۔',
			'visual.capturing' => 'کیپچر ہو رہا ہے...',
			'visual.captureAndTrack' => 'کیپچر اور ٹریک',
			'visual.captureFailed' => 'اسکرین شاٹ نہیں لیا جا سکا۔ دوبارہ کوشش کریں۔',
			'visual.confirmTitle' => 'بصری تبدیلیاں ٹریک کریں',
			'visual.watchName' => 'نام',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'الرٹ حد: ${percent}% بصری تبدیلی',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'کم از کم ${percent}% حصہ بدلنے پر اطلاع دیں۔',
			'visual.thresholdLabel' => 'بصری تبدیلی کی حد',
			'visual.updateBaseline' => 'بیس لائن اپ ڈیٹ کریں',
			'visual.saveVisualWatch' => 'بصری واچ محفوظ کریں',
			'visual.recaptureArea' => 'صفحہ / حصہ دوبارہ کیپچر کریں',
			'visual.recaptureShort' => 'دوبارہ کیپچر',
			'visual.baseline' => 'بیس لائن',
			'visual.changedStatus' => ({required Object percent}) => 'تبدیل ہوا · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'کوئی تبدیلی نہیں · ${percent}%',
			'visual.modeLabel' => 'موڈ',
			'visual.lastDiffLabel' => 'آخری فرق',
			'visual.thresholdMetric' => 'حد',
			'visual.statusLabel' => 'حالت',
			'visual.statusChanged' => 'تبدیل ہوا',
			'visual.statusUnchanged' => 'بلا تبدیلی',
			'visual.diffTab' => 'بصری فرق',
			'visual.comparisonTitle' => 'بصری موازنہ',
			'visual.viewOriginal' => 'اصل',
			'visual.viewLatest' => 'تازہ ترین',
			'visual.viewBefore' => 'پہلے',
			'visual.viewDiff' => 'فرق',
			'visual.noScreenshotYet' => 'ابھی تک کوئی اسکرین شاٹ نہیں۔',
			'visual.noVisualChangeYet' => 'ابھی تک کوئی بصری تبدیلی درج نہیں۔',
			'visual.setAsBaseline' => 'بیس لائن بنائیں',
			'visual.baselineUpdated' => 'بیس لائن اسکرین شاٹ اپ ڈیٹ ہو گیا۔',
			'visual.logChanged' => 'بصری تبدیلی ملی',
			'visual.logNoChangeSingle' => 'کوئی بصری تبدیلی نہیں',
			'visual.logNoChangeMany' => ({required Object count}) => 'کوئی بصری تبدیلی نہیں · ${count} چیک',
			'visual.notifBadge' => 'بصری',
			'visual.notifDetail' => ({required Object percent}) => 'بصری تبدیلی (+${percent}%)',
			_ => null,
		};
	}
}
