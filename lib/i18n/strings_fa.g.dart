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
class TranslationsFa extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fa,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fa>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsFa _root = this; // ignore: unused_field

	@override 
	TranslationsFa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$fa common = _Translations$common$fa._(_root);
	@override late final _Translations$languagePicker$fa languagePicker = _Translations$languagePicker$fa._(_root);
	@override late final _Translations$onboarding$fa onboarding = _Translations$onboarding$fa._(_root);
	@override late final _Translations$home$fa home = _Translations$home$fa._(_root);
	@override late final _Translations$trackSheet$fa trackSheet = _Translations$trackSheet$fa._(_root);
	@override late final _Translations$settings$fa settings = _Translations$settings$fa._(_root);
	@override late final _Translations$permissions$fa permissions = _Translations$permissions$fa._(_root);
	@override late final _Translations$about$fa about = _Translations$about$fa._(_root);
	@override late final _Translations$productDetails$fa productDetails = _Translations$productDetails$fa._(_root);
	@override late final _Translations$update$fa update = _Translations$update$fa._(_root);
	@override late final _Translations$alarm$fa alarm = _Translations$alarm$fa._(_root);
	@override late final _Translations$visual$fa visual = _Translations$visual$fa._(_root);
}

// Path: common
class _Translations$common$fa extends Translations$common$en {
	_Translations$common$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'لغو';
	@override String get save => 'ذخیره';
	@override String get continueLabel => 'ادامه';
	@override String get close => 'بستن';
	@override String get search => 'جستجو';
	@override String get clear => 'پاک کردن';
	@override String get done => 'انجام شد';
	@override String get reset => 'بازنشانی';
	@override String get paste => 'چسباندن';
}

// Path: languagePicker
class _Translations$languagePicker$fa extends Translations$languagePicker$en {
	_Translations$languagePicker$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'انتخاب زبان';
	@override String get searchHint => 'جستجوی زبان یا کشور...';
	@override String get defaultBadge => 'پیش‌فرض';
}

// Path: onboarding
class _Translations$onboarding$fa extends Translations$onboarding$en {
	_Translations$onboarding$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get skip => 'رد کردن';
	@override String get next => 'بعدی';
	@override String get getStarted => 'شروع';
	@override String get languageTitle => 'زبان خود را انتخاب کنید';
	@override String get languageBody => 'زبان دلخواه خود را برای TrackUp انتخاب کنید. انگلیسی به صورت پیش‌فرض تنظیم شده و هر زمان از تنظیمات قابل تغییر است.';
	@override String get chooseLanguage => 'تغییر زبان';
	@override String get privateTitle => 'طراحی مبتنی بر حریم خصوصی';
	@override String get privateBody => 'استخراج قیمت، تشخیص نوسان غیرعادی و تاریخچه قیمت کاملاً در دستگاه شما باقی می‌ماند — بدون حساب کاربری یا سرور خارجی.';
	@override String get pickerTitle => 'روی هر قیمتی در هر فروشگاه بزنید';
	@override String get pickerBody => 'مستقیماً در TrackUp مرور کنید، پیام‌های کوکی را خودکار ببندید و برای پیگیری روی قیمت بزنید.';
	@override String get chartsTitle => 'نمودارهای هوشمند و محافظت';
	@override String get chartsBody => 'روند ۳۶۵ روزه قیمت و قیمت هدف را بررسی کنید؛ افت‌های مشکوک پیش از هشدار به صورت خودکار بررسی می‌شوند.';
	@override String get alertsTitle => 'هشدارهای فوری و ساعات سکوت';
	@override String get alertsBody => 'به محض کاهش قیمت، رسیدن به هدف یا موجود شدن کالا مطلع شوید — با ساعات سکوت و اشتراک کارت تخفیف.';
	@override String get openSourceTitle => '۱۰۰٪ متن‌باز و نامحدود';
	@override String get openSourceBody => 'بدون اشتراک، بدون محدودیت پرداخت، بدون تبلیغات و بدون محدودیت تعداد کالا. همه امکانات رایگان هستند.';
	@override String get notificationsTitle => 'اجازه هشدار کاهش قیمت';
	@override String get notificationsBody => 'اعلان‌ها را فعال کنید تا TrackUp به محض کاهش قیمت یا رسیدن به هدف شما را باخبر کند.';
	@override String get allowNotifications => 'اجازه اعلان‌ها';
	@override String get notificationsEnabled => 'اعلان‌ها فعال شد';
	@override String get batteryTitle => 'بررسی بدون محدودیت در پس‌زمینه';
	@override String get batteryBody => 'در بهینه‌سازی باتری اندروید، TrackUp را روی «نامحدود» قرار دهید تا بررسی‌های زمان‌بندی‌شده به درستی اجرا شوند.';
	@override String get openBatterySettings => 'باز کردن تنظیمات باتری';
	@override String get batteryUnrestricted => 'باتری نامحدود است';
}

// Path: home
class _Translations$home$fa extends Translations$home$en {
	_Translations$home$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'نمای پوشه';
	@override String get listView => 'نمای فهرست';
	@override String get sortWatchlist => 'مرتب‌سازی';
	@override String get notifications => 'اعلان‌ها';
	@override String get settings => 'تنظیمات';
	@override String get search => 'جستجو';
	@override String get clearSelection => 'لغو انتخاب';
	@override String get backToFolders => 'بازگشت به پوشه‌ها';
	@override String get selectAll => 'انتخاب همه';
	@override String get pauseSelected => 'توقف انتخاب‌شده‌ها';
	@override String get resumeSelected => 'ادامه انتخاب‌شده‌ها';
	@override String get deleteSelected => 'حذف انتخاب‌شده‌ها';
	@override String get totalSaved => 'مجموع صرفه‌جویی';
	@override String get checkAll => 'بررسی همه';
	@override String get tracked => 'پیگیری‌شده';
	@override String get priceDrops => 'کاهش قیمت';
	@override String get lastCheck => 'آخرین بررسی';
	@override String get filterAll => 'همه';
	@override String get filterActive => 'فعال';
	@override String get filterPriceDropped => 'کاهش یافته';
	@override String get filterTargetHit => 'رسیده به هدف';
	@override String get filterErrors => 'خطاها';
	@override String get filterPaused => 'متوقف';
	@override String get trackProduct => 'پیگیری کالا';
	@override String get trackFirstProduct => 'پیگیری اولین کالا';
	@override String get resetFilters => 'بازنشانی فیلترها';
	@override String get emptyTitle => 'فهرست پیگیری شما آماده است';
	@override String get emptyBody => 'لینک هر فروشگاهی را اضافه کنید و برای شروع پایش خصوصی در دستگاه، روی قیمت در صفحه بزنید.';
	@override String get noMatchTitle => 'موردی یافت نشد';
	@override String get noMatchBody => 'فیلترها را تغییر دهید یا انتخاب فعال را پاک کنید.';
	@override String get checking => 'در حال بررسی...';
}

// Path: trackSheet
class _Translations$trackSheet$fa extends Translations$trackSheet$en {
	_Translations$trackSheet$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'پیگیری کالا';
	@override String get subtitle => 'لینک کالای فروشگاه را وارد یا جای‌گذاری کنید تا صفحه باز شود و قیمت را انتخاب کنید.';
	@override String get urlLabel => 'نشانی کالا (URL)';
	@override String get pasteFromClipboard => 'چسباندن از کلیپ‌بورد';
	@override String get continueLabel => 'ادامه';
	@override String get clearUrl => 'پاک کردن نشانی';
	@override String get invalidUrl => 'یک نشانی معتبر http:// یا https:// وارد کنید';
	@override String get emptyClipboard => 'کلیپ‌بورد حاوی لینک نیست.';
}

// Path: settings
class _Translations$settings$fa extends Translations$settings$en {
	_Translations$settings$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'تنظیمات';
	@override String get appearance => 'ظاهر';
	@override String get theme => 'پوسته';
	@override String get themeSystem => 'سیستم';
	@override String get themeLight => 'روشن';
	@override String get themeDark => 'تیره';
	@override String get dynamicColors => 'رنگ‌های پویا';
	@override String get dynamicColorsSubtitle => 'هماهنگی با رنگ پس‌زمینه در صورت پشتیبانی';
	@override String get accentTone => 'رنگ اصلی';
	@override String get language => 'زبان';
	@override String get displaySize => 'اندازه نمایش (DPI)';
	@override String get displaySizeSubtitle => 'تغییر اندازه کل رابط برنامه';
	@override String get trackingNotifications => 'پیگیری و اعلان‌ها';
	@override String get checkInterval => 'بازه بررسی';
	@override String get defaultCurrency => 'ارز پیش‌فرض';
	@override String get lastBackgroundSweep => 'آخرین بررسی پس‌زمینه';
	@override String get noSweepYet => 'هنوز بررسی پس‌زمینه‌ای ثبت نشده است';
	@override String get headsUpPriceRises => 'هشدار فوری افزایش قیمت';
	@override String get headsUpSubtitle => 'نمایش بنرهای اعلان با اولویت بالا';
	@override String get desktopWebView => 'نمای دسکتاپ پیش‌فرض';
	@override String get desktopWebViewSubtitle => 'استفاده از مرورگر کروم دسکتاپ';
	@override String get adBlocker => 'مسدودکننده تبلیغات';
	@override String get quietHours => 'ساعات سکوت';
	@override String get organizationApp => 'سازماندهی و برنامه';
	@override String get manageTags => 'مدیریت برچسب‌ها';
	@override String get backupRestore => 'پشتیبان‌گیری و بازیابی';
	@override String get recentlyDeleted => 'حذف‌شده‌های اخیر';
	@override String get permissions => 'مجوزها';
	@override String get aboutTrackUp => 'درباره TrackUp';
	@override String get autoCheckUpdates => 'بررسی خودکار به‌روزرسانی‌ها';
	@override String get autoCheckUpdatesSubtitle => 'بررسی GitHub Releases هنگام باز کردن برنامه';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'بی‌صدا کردن همه هشدارها از ${start} تا ${end}';
	@override String get quietHoursSheetDesc => 'بی‌صدا کردن همه اعلان‌ها و آلارم‌های اولویت بالا در این بازه زمانی.';
	@override String get quietHoursStart => 'زمان شروع';
	@override String get quietHoursEnd => 'زمان پایان';
	@override String get saveQuietHours => 'ذخیره ساعات سکوت';
	@override String get quietHoursAllowAlarms => 'اجازه آلارم‌های با اولویت بالا';
	@override String get quietHoursAllowAlarmsSubtitle => 'پخش آلارم‌های تمام‌صفحه در طول ساعات سکوت';
}

// Path: permissions
class _Translations$permissions$fa extends Translations$permissions$en {
	_Translations$permissions$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'مجوزها';
	@override String get refreshStatus => 'بروزرسانی وضعیت';
	@override String get priceDropNotifications => 'اعلان‌های کاهش قیمت';
	@override String get priceDropNotificationsDesc => 'به TrackUp اجازه می‌دهد هنگام کاهش قیمت یا رسیدن به هدف اعلان نمایش دهد.';
	@override String get enableNotifications => 'فعال‌سازی اعلان‌ها';
	@override String get granted => 'مجاز';
	@override String get unrestrictedBackgroundChecks => 'بررسی پس‌زمینه نامحدود';
	@override String get unrestrictedBackgroundChecksDesc => 'تنظیمات بهینه‌سازی باتری اندروید را برای تنظیم TrackUp روی نامحدود باز می‌کند.';
	@override String get openBatterySettings => 'باز کردن تنظیمات باتری';
	@override String get unrestricted => 'نامحدود';
	@override String get lastBackgroundSweep => 'آخرین بررسی پس‌زمینه';
	@override String get openSystemSettings => 'باز کردن تنظیمات سیستم';
	@override String get alarmsReminders => 'هشدارها و یادآورها';
	@override String get alarmsRemindersDesc => 'به موارد با اولویت بالا اجازه می‌دهد فوراً هشدار آلارم ارسال کنند (با رعایت ساعات سکوت).';
	@override String get allowed => 'مجاز';
	@override String get openAlarmSettings => 'باز کردن تنظیمات هشدار';
	@override String get fullScreenAlarms => 'هشدارهای تمام‌صفحه';
	@override String get fullScreenAlarmsDesc => 'اجازه می‌دهد هشدارهای با اولویت بالا به‌صورت تمام‌صفحه روی صفحه قفل و روی سایر برنامه‌ها نمایش داده شوند.';
	@override String get openFullScreenAlarmSettings => 'باز کردن تنظیمات تمام‌صفحه';
}

// Path: about
class _Translations$about$fa extends Translations$about$en {
	_Translations$about$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'درباره TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'ردیاب قیمت متن‌باز و خصوصی که ۱۰۰٪ روی دستگاه شما اجرا می‌شود. بدون حساب کاربری، تبلیغات یا جمع‌آوری داده.';
	@override String get builtBy => 'ساخته شده توسط برهان‌الدین بوهرا';
	@override String get version => 'نسخه';
	@override String get diagnosticsDebug => 'ابزارهای عیب‌یابی';
	@override String get sourceCode => 'کد منبع';
	@override String get releasesUpdates => 'نسخه‌ها و بروزرسانی‌ها';
	@override String get releasesSubtitle => 'دریافت فایل‌های APK جدید در GitHub Releases';
	@override String get reportBug => 'گزارش خطا یا پیشنهاد قابلیت';
	@override String get reportBugSubtitle => 'ثبت گزارش در GitHub';
	@override String get license => 'مجوز';
	@override String get licenseSubtitle => 'مجوز Apache 2.0';
	@override String get openSourceLicenses => 'مجوزهای متن‌باز';
	@override String get openSourceLicensesSubtitle => 'مشاهده اطلاعیه‌های بسته‌های جانبی';
	@override String get openLinkError => 'باز کردن لینک در مرورگر ممکن نشد.';
	@override String get checkForUpdates => 'بررسی به‌روزرسانی‌ها';
	@override String get checkingForUpdates => 'در حال بررسی GitHub Releases...';
	@override String get upToDate => 'شما در حال حاضر از آخرین نسخه استفاده می‌کنید.';
	@override String get updateCheckFailed => 'امکان بررسی به‌روزرسانی‌ها در حال حاضر وجود ندارد.';
}

// Path: productDetails
class _Translations$productDetails$fa extends Translations$productDetails$en {
	_Translations$productDetails$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get current => 'فعلی';
	@override String get target => 'هدف';
	@override String get notSet => 'تنظیم نشده';
	@override String lowest({required Object range}) => 'کمترین (${range})';
	@override String highest({required Object range}) => 'بیشترین (${range})';
	@override String get priceHistory => 'تاریخچه قیمت';
	@override String get watchLog => 'گزارش پایش';
	@override String get checkNow => 'بررسی اکنون';
	@override String get clearLog => 'پاک کردن گزارش';
	@override String get watchLogCleared => 'گزارش پایش پاک شد.';
}

// Path: update
class _Translations$update$fa extends Translations$update$en {
	_Translations$update$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'به‌روزرسانی موجود است';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'تغییرات جدید';
	@override String get noReleaseNotes => 'رفع اشکالات و بهبود عملکرد.';
	@override String get updateNow => 'به‌روزرسانی اکنون';
	@override String get downloadApk => 'دانلود APK';
	@override String downloading({required Object percent}) => 'در حال دانلود APK... ${percent}%';
	@override String get verifyingSha256 => 'در حال تأیید چک‌سام SHA-256...';
	@override String get startingInstaller => 'در حال باز کردن نصب‌کننده اندروید...';
	@override String savedToDownloads({required Object path}) => 'در ${path} ذخیره شد';
	@override String get installPermissionNeeded => 'در تنظیمات اندروید به TrackUp اجازه نصب به‌روزرسانی‌ها را بدهید، سپس دوباره «به‌روزرسانی اکنون» را بزنید.';
	@override String get openSettings => 'باز کردن تنظیمات';
	@override String get skipVersion => 'رد کردن این نسخه';
	@override String get viewOnGithub => 'مشاهده در GitHub';
	@override String get cancelDownload => 'لغو';
	@override String downloadFailed({required Object error}) => 'به‌روزرسانی ناموفق بود: ${error}';
}

// Path: alarm
class _Translations$alarm$fa extends Translations$alarm$en {
	_Translations$alarm$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get title => 'زنگ اولویت بالا';
	@override String get subtitleDefault => 'فعال‌سازی هشدار آلارم (با رعایت ساعات سکوت)';
	@override String get subtitlePrice => 'آلارم هنگام تغییر قیمت (با رعایت ساعات سکوت)';
	@override String get subtitleVisual => 'آلارم هنگام تغییر بصری چشمگیر (با رعایت ساعات سکوت)';
	@override String get badge => 'زنگ';
	@override String get permissionSnackBar => 'برای پخش مطمئن هشدارها، اجازه «هشدارها و یادآورها» را برای TrackUp فعال کنید.';
}

// Path: visual
class _Translations$visual$fa extends Translations$visual$en {
	_Translations$visual$fa._(TranslationsFa root) : this._root = root, super.internal(root);

	final TranslationsFa _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'انتخاب قیمت';
	@override String get trackVisual => 'ردیابی بصری';
	@override String get badge => 'بصری';
	@override String get visualWatch => 'ردیابی بصری';
	@override String get fullView => 'نمای کامل';
	@override String get cropRegion => 'انتخاب محدوده';
	@override String get cropHint => 'کادر یا گوشه‌ها را بکشید تا محدوده مورد نظر مشخص شود.';
	@override String get scrollHint => 'به بخش مورد نظر بروید و تصویر را ثبت کنید.';
	@override String get capturing => 'در حال ثبت...';
	@override String get captureAndTrack => 'ثبت و ردیابی';
	@override String get captureFailed => 'ثبت تصویر ممکن نشد. دوباره تلاش کنید.';
	@override String get confirmTitle => 'ردیابی تغییرات بصری';
	@override String get watchName => 'نام';
	@override String alertThresholdTitle({required Object percent}) => 'آستانه هشدار: ${percent}% تغییر بصری';
	@override String alertThresholdSubtitle({required Object percent}) => 'وقتی حداقل ${percent}% از ناحیه تغییر کرد اطلاع بده.';
	@override String get thresholdLabel => 'آستانه تغییر بصری';
	@override String get updateBaseline => 'به‌روزرسانی مبنا';
	@override String get saveVisualWatch => 'ذخیره ردیابی بصری';
	@override String get recaptureArea => 'ثبت مجدد صفحه / محدوده';
	@override String get recaptureShort => 'ثبت مجدد';
	@override String get baseline => 'مبنا';
	@override String changedStatus({required Object percent}) => 'تغییر کرده · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'بدون تغییر · ${percent}%';
	@override String get modeLabel => 'حالت';
	@override String get lastDiffLabel => 'آخرین تفاوت';
	@override String get thresholdMetric => 'آستانه';
	@override String get statusLabel => 'وضعیت';
	@override String get statusChanged => 'تغییر کرده';
	@override String get statusUnchanged => 'بدون تغییر';
	@override String get diffTab => 'تفاوت بصری';
	@override String get comparisonTitle => 'مقایسه بصری';
	@override String get viewOriginal => 'اصلی';
	@override String get viewLatest => 'آخرین';
	@override String get viewBefore => 'قبل';
	@override String get viewDiff => 'تفاوت';
	@override String get noScreenshotYet => 'هنوز تصویری ثبت نشده است.';
	@override String get noVisualChangeYet => 'هنوز تغییر بصری ثبت نشده است.';
	@override String get setAsBaseline => 'تنظیم به عنوان مبنا';
	@override String get baselineUpdated => 'تصویر مبنا به‌روزرسانی شد.';
	@override String get logChanged => 'تغییر بصری شناسایی شد';
	@override String get logNoChangeSingle => 'بدون تغییر بصری';
	@override String logNoChangeMany({required Object count}) => 'بدون تغییر بصری · ${count} بررسی';
	@override String get notifBadge => 'بصری';
	@override String notifDetail({required Object percent}) => 'تغییر بصری (+${percent}%)';
}

/// The flat map containing all translations for locale <fa>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'لغو',
			'common.save' => 'ذخیره',
			'common.continueLabel' => 'ادامه',
			'common.close' => 'بستن',
			'common.search' => 'جستجو',
			'common.clear' => 'پاک کردن',
			'common.done' => 'انجام شد',
			'common.reset' => 'بازنشانی',
			'common.paste' => 'چسباندن',
			'languagePicker.title' => 'انتخاب زبان',
			'languagePicker.searchHint' => 'جستجوی زبان یا کشور...',
			'languagePicker.defaultBadge' => 'پیش‌فرض',
			'onboarding.skip' => 'رد کردن',
			'onboarding.next' => 'بعدی',
			'onboarding.getStarted' => 'شروع',
			'onboarding.languageTitle' => 'زبان خود را انتخاب کنید',
			'onboarding.languageBody' => 'زبان دلخواه خود را برای TrackUp انتخاب کنید. انگلیسی به صورت پیش‌فرض تنظیم شده و هر زمان از تنظیمات قابل تغییر است.',
			'onboarding.chooseLanguage' => 'تغییر زبان',
			'onboarding.privateTitle' => 'طراحی مبتنی بر حریم خصوصی',
			'onboarding.privateBody' => 'استخراج قیمت، تشخیص نوسان غیرعادی و تاریخچه قیمت کاملاً در دستگاه شما باقی می‌ماند — بدون حساب کاربری یا سرور خارجی.',
			'onboarding.pickerTitle' => 'روی هر قیمتی در هر فروشگاه بزنید',
			'onboarding.pickerBody' => 'مستقیماً در TrackUp مرور کنید، پیام‌های کوکی را خودکار ببندید و برای پیگیری روی قیمت بزنید.',
			'onboarding.chartsTitle' => 'نمودارهای هوشمند و محافظت',
			'onboarding.chartsBody' => 'روند ۳۶۵ روزه قیمت و قیمت هدف را بررسی کنید؛ افت‌های مشکوک پیش از هشدار به صورت خودکار بررسی می‌شوند.',
			'onboarding.alertsTitle' => 'هشدارهای فوری و ساعات سکوت',
			'onboarding.alertsBody' => 'به محض کاهش قیمت، رسیدن به هدف یا موجود شدن کالا مطلع شوید — با ساعات سکوت و اشتراک کارت تخفیف.',
			'onboarding.openSourceTitle' => '۱۰۰٪ متن‌باز و نامحدود',
			'onboarding.openSourceBody' => 'بدون اشتراک، بدون محدودیت پرداخت، بدون تبلیغات و بدون محدودیت تعداد کالا. همه امکانات رایگان هستند.',
			'onboarding.notificationsTitle' => 'اجازه هشدار کاهش قیمت',
			'onboarding.notificationsBody' => 'اعلان‌ها را فعال کنید تا TrackUp به محض کاهش قیمت یا رسیدن به هدف شما را باخبر کند.',
			'onboarding.allowNotifications' => 'اجازه اعلان‌ها',
			'onboarding.notificationsEnabled' => 'اعلان‌ها فعال شد',
			'onboarding.batteryTitle' => 'بررسی بدون محدودیت در پس‌زمینه',
			'onboarding.batteryBody' => 'در بهینه‌سازی باتری اندروید، TrackUp را روی «نامحدود» قرار دهید تا بررسی‌های زمان‌بندی‌شده به درستی اجرا شوند.',
			'onboarding.openBatterySettings' => 'باز کردن تنظیمات باتری',
			'onboarding.batteryUnrestricted' => 'باتری نامحدود است',
			'home.title' => 'TrackUp',
			'home.folderView' => 'نمای پوشه',
			'home.listView' => 'نمای فهرست',
			'home.sortWatchlist' => 'مرتب‌سازی',
			'home.notifications' => 'اعلان‌ها',
			'home.settings' => 'تنظیمات',
			'home.search' => 'جستجو',
			'home.clearSelection' => 'لغو انتخاب',
			'home.backToFolders' => 'بازگشت به پوشه‌ها',
			'home.selectAll' => 'انتخاب همه',
			'home.pauseSelected' => 'توقف انتخاب‌شده‌ها',
			'home.resumeSelected' => 'ادامه انتخاب‌شده‌ها',
			'home.deleteSelected' => 'حذف انتخاب‌شده‌ها',
			'home.totalSaved' => 'مجموع صرفه‌جویی',
			'home.checkAll' => 'بررسی همه',
			'home.tracked' => 'پیگیری‌شده',
			'home.priceDrops' => 'کاهش قیمت',
			'home.lastCheck' => 'آخرین بررسی',
			'home.filterAll' => 'همه',
			'home.filterActive' => 'فعال',
			'home.filterPriceDropped' => 'کاهش یافته',
			'home.filterTargetHit' => 'رسیده به هدف',
			'home.filterErrors' => 'خطاها',
			'home.filterPaused' => 'متوقف',
			'home.trackProduct' => 'پیگیری کالا',
			'home.trackFirstProduct' => 'پیگیری اولین کالا',
			'home.resetFilters' => 'بازنشانی فیلترها',
			'home.emptyTitle' => 'فهرست پیگیری شما آماده است',
			'home.emptyBody' => 'لینک هر فروشگاهی را اضافه کنید و برای شروع پایش خصوصی در دستگاه، روی قیمت در صفحه بزنید.',
			'home.noMatchTitle' => 'موردی یافت نشد',
			'home.noMatchBody' => 'فیلترها را تغییر دهید یا انتخاب فعال را پاک کنید.',
			'home.checking' => 'در حال بررسی...',
			'trackSheet.title' => 'پیگیری کالا',
			'trackSheet.subtitle' => 'لینک کالای فروشگاه را وارد یا جای‌گذاری کنید تا صفحه باز شود و قیمت را انتخاب کنید.',
			'trackSheet.urlLabel' => 'نشانی کالا (URL)',
			'trackSheet.pasteFromClipboard' => 'چسباندن از کلیپ‌بورد',
			'trackSheet.continueLabel' => 'ادامه',
			'trackSheet.clearUrl' => 'پاک کردن نشانی',
			'trackSheet.invalidUrl' => 'یک نشانی معتبر http:// یا https:// وارد کنید',
			'trackSheet.emptyClipboard' => 'کلیپ‌بورد حاوی لینک نیست.',
			'settings.title' => 'تنظیمات',
			'settings.appearance' => 'ظاهر',
			'settings.theme' => 'پوسته',
			'settings.themeSystem' => 'سیستم',
			'settings.themeLight' => 'روشن',
			'settings.themeDark' => 'تیره',
			'settings.dynamicColors' => 'رنگ‌های پویا',
			'settings.dynamicColorsSubtitle' => 'هماهنگی با رنگ پس‌زمینه در صورت پشتیبانی',
			'settings.accentTone' => 'رنگ اصلی',
			'settings.language' => 'زبان',
			'settings.displaySize' => 'اندازه نمایش (DPI)',
			'settings.displaySizeSubtitle' => 'تغییر اندازه کل رابط برنامه',
			'settings.trackingNotifications' => 'پیگیری و اعلان‌ها',
			'settings.checkInterval' => 'بازه بررسی',
			'settings.defaultCurrency' => 'ارز پیش‌فرض',
			'settings.lastBackgroundSweep' => 'آخرین بررسی پس‌زمینه',
			'settings.noSweepYet' => 'هنوز بررسی پس‌زمینه‌ای ثبت نشده است',
			'settings.headsUpPriceRises' => 'هشدار فوری افزایش قیمت',
			'settings.headsUpSubtitle' => 'نمایش بنرهای اعلان با اولویت بالا',
			'settings.desktopWebView' => 'نمای دسکتاپ پیش‌فرض',
			'settings.desktopWebViewSubtitle' => 'استفاده از مرورگر کروم دسکتاپ',
			'settings.adBlocker' => 'مسدودکننده تبلیغات',
			'settings.quietHours' => 'ساعات سکوت',
			'settings.organizationApp' => 'سازماندهی و برنامه',
			'settings.manageTags' => 'مدیریت برچسب‌ها',
			'settings.backupRestore' => 'پشتیبان‌گیری و بازیابی',
			'settings.recentlyDeleted' => 'حذف‌شده‌های اخیر',
			'settings.permissions' => 'مجوزها',
			'settings.aboutTrackUp' => 'درباره TrackUp',
			'settings.autoCheckUpdates' => 'بررسی خودکار به‌روزرسانی‌ها',
			'settings.autoCheckUpdatesSubtitle' => 'بررسی GitHub Releases هنگام باز کردن برنامه',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'بی‌صدا کردن همه هشدارها از ${start} تا ${end}',
			'settings.quietHoursSheetDesc' => 'بی‌صدا کردن همه اعلان‌ها و آلارم‌های اولویت بالا در این بازه زمانی.',
			'settings.quietHoursStart' => 'زمان شروع',
			'settings.quietHoursEnd' => 'زمان پایان',
			'settings.saveQuietHours' => 'ذخیره ساعات سکوت',
			'settings.quietHoursAllowAlarms' => 'اجازه آلارم‌های با اولویت بالا',
			'settings.quietHoursAllowAlarmsSubtitle' => 'پخش آلارم‌های تمام‌صفحه در طول ساعات سکوت',
			'permissions.title' => 'مجوزها',
			'permissions.refreshStatus' => 'بروزرسانی وضعیت',
			'permissions.priceDropNotifications' => 'اعلان‌های کاهش قیمت',
			'permissions.priceDropNotificationsDesc' => 'به TrackUp اجازه می‌دهد هنگام کاهش قیمت یا رسیدن به هدف اعلان نمایش دهد.',
			'permissions.enableNotifications' => 'فعال‌سازی اعلان‌ها',
			'permissions.granted' => 'مجاز',
			'permissions.unrestrictedBackgroundChecks' => 'بررسی پس‌زمینه نامحدود',
			'permissions.unrestrictedBackgroundChecksDesc' => 'تنظیمات بهینه‌سازی باتری اندروید را برای تنظیم TrackUp روی نامحدود باز می‌کند.',
			'permissions.openBatterySettings' => 'باز کردن تنظیمات باتری',
			'permissions.unrestricted' => 'نامحدود',
			'permissions.lastBackgroundSweep' => 'آخرین بررسی پس‌زمینه',
			'permissions.openSystemSettings' => 'باز کردن تنظیمات سیستم',
			'permissions.alarmsReminders' => 'هشدارها و یادآورها',
			'permissions.alarmsRemindersDesc' => 'به موارد با اولویت بالا اجازه می‌دهد فوراً هشدار آلارم ارسال کنند (با رعایت ساعات سکوت).',
			'permissions.allowed' => 'مجاز',
			'permissions.openAlarmSettings' => 'باز کردن تنظیمات هشدار',
			'permissions.fullScreenAlarms' => 'هشدارهای تمام‌صفحه',
			'permissions.fullScreenAlarmsDesc' => 'اجازه می‌دهد هشدارهای با اولویت بالا به‌صورت تمام‌صفحه روی صفحه قفل و روی سایر برنامه‌ها نمایش داده شوند.',
			'permissions.openFullScreenAlarmSettings' => 'باز کردن تنظیمات تمام‌صفحه',
			'about.title' => 'درباره TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'ردیاب قیمت متن‌باز و خصوصی که ۱۰۰٪ روی دستگاه شما اجرا می‌شود. بدون حساب کاربری، تبلیغات یا جمع‌آوری داده.',
			'about.builtBy' => 'ساخته شده توسط برهان‌الدین بوهرا',
			'about.version' => 'نسخه',
			'about.diagnosticsDebug' => 'ابزارهای عیب‌یابی',
			'about.sourceCode' => 'کد منبع',
			'about.releasesUpdates' => 'نسخه‌ها و بروزرسانی‌ها',
			'about.releasesSubtitle' => 'دریافت فایل‌های APK جدید در GitHub Releases',
			'about.reportBug' => 'گزارش خطا یا پیشنهاد قابلیت',
			'about.reportBugSubtitle' => 'ثبت گزارش در GitHub',
			'about.license' => 'مجوز',
			'about.licenseSubtitle' => 'مجوز Apache 2.0',
			'about.openSourceLicenses' => 'مجوزهای متن‌باز',
			'about.openSourceLicensesSubtitle' => 'مشاهده اطلاعیه‌های بسته‌های جانبی',
			'about.openLinkError' => 'باز کردن لینک در مرورگر ممکن نشد.',
			'about.checkForUpdates' => 'بررسی به‌روزرسانی‌ها',
			'about.checkingForUpdates' => 'در حال بررسی GitHub Releases...',
			'about.upToDate' => 'شما در حال حاضر از آخرین نسخه استفاده می‌کنید.',
			'about.updateCheckFailed' => 'امکان بررسی به‌روزرسانی‌ها در حال حاضر وجود ندارد.',
			'productDetails.current' => 'فعلی',
			'productDetails.target' => 'هدف',
			'productDetails.notSet' => 'تنظیم نشده',
			'productDetails.lowest' => ({required Object range}) => 'کمترین (${range})',
			'productDetails.highest' => ({required Object range}) => 'بیشترین (${range})',
			'productDetails.priceHistory' => 'تاریخچه قیمت',
			'productDetails.watchLog' => 'گزارش پایش',
			'productDetails.checkNow' => 'بررسی اکنون',
			'productDetails.clearLog' => 'پاک کردن گزارش',
			'productDetails.watchLogCleared' => 'گزارش پایش پاک شد.',
			'update.title' => 'به‌روزرسانی موجود است',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'تغییرات جدید',
			'update.noReleaseNotes' => 'رفع اشکالات و بهبود عملکرد.',
			'update.updateNow' => 'به‌روزرسانی اکنون',
			'update.downloadApk' => 'دانلود APK',
			'update.downloading' => ({required Object percent}) => 'در حال دانلود APK... ${percent}%',
			'update.verifyingSha256' => 'در حال تأیید چک‌سام SHA-256...',
			'update.startingInstaller' => 'در حال باز کردن نصب‌کننده اندروید...',
			'update.savedToDownloads' => ({required Object path}) => 'در ${path} ذخیره شد',
			'update.installPermissionNeeded' => 'در تنظیمات اندروید به TrackUp اجازه نصب به‌روزرسانی‌ها را بدهید، سپس دوباره «به‌روزرسانی اکنون» را بزنید.',
			'update.openSettings' => 'باز کردن تنظیمات',
			'update.skipVersion' => 'رد کردن این نسخه',
			'update.viewOnGithub' => 'مشاهده در GitHub',
			'update.cancelDownload' => 'لغو',
			'update.downloadFailed' => ({required Object error}) => 'به‌روزرسانی ناموفق بود: ${error}',
			'alarm.title' => 'زنگ اولویت بالا',
			'alarm.subtitleDefault' => 'فعال‌سازی هشدار آلارم (با رعایت ساعات سکوت)',
			'alarm.subtitlePrice' => 'آلارم هنگام تغییر قیمت (با رعایت ساعات سکوت)',
			'alarm.subtitleVisual' => 'آلارم هنگام تغییر بصری چشمگیر (با رعایت ساعات سکوت)',
			'alarm.badge' => 'زنگ',
			'alarm.permissionSnackBar' => 'برای پخش مطمئن هشدارها، اجازه «هشدارها و یادآورها» را برای TrackUp فعال کنید.',
			'visual.pickPrice' => 'انتخاب قیمت',
			'visual.trackVisual' => 'ردیابی بصری',
			'visual.badge' => 'بصری',
			'visual.visualWatch' => 'ردیابی بصری',
			'visual.fullView' => 'نمای کامل',
			'visual.cropRegion' => 'انتخاب محدوده',
			'visual.cropHint' => 'کادر یا گوشه‌ها را بکشید تا محدوده مورد نظر مشخص شود.',
			'visual.scrollHint' => 'به بخش مورد نظر بروید و تصویر را ثبت کنید.',
			'visual.capturing' => 'در حال ثبت...',
			'visual.captureAndTrack' => 'ثبت و ردیابی',
			'visual.captureFailed' => 'ثبت تصویر ممکن نشد. دوباره تلاش کنید.',
			'visual.confirmTitle' => 'ردیابی تغییرات بصری',
			'visual.watchName' => 'نام',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'آستانه هشدار: ${percent}% تغییر بصری',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'وقتی حداقل ${percent}% از ناحیه تغییر کرد اطلاع بده.',
			'visual.thresholdLabel' => 'آستانه تغییر بصری',
			'visual.updateBaseline' => 'به‌روزرسانی مبنا',
			'visual.saveVisualWatch' => 'ذخیره ردیابی بصری',
			'visual.recaptureArea' => 'ثبت مجدد صفحه / محدوده',
			'visual.recaptureShort' => 'ثبت مجدد',
			'visual.baseline' => 'مبنا',
			'visual.changedStatus' => ({required Object percent}) => 'تغییر کرده · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'بدون تغییر · ${percent}%',
			'visual.modeLabel' => 'حالت',
			'visual.lastDiffLabel' => 'آخرین تفاوت',
			'visual.thresholdMetric' => 'آستانه',
			'visual.statusLabel' => 'وضعیت',
			'visual.statusChanged' => 'تغییر کرده',
			'visual.statusUnchanged' => 'بدون تغییر',
			'visual.diffTab' => 'تفاوت بصری',
			'visual.comparisonTitle' => 'مقایسه بصری',
			'visual.viewOriginal' => 'اصلی',
			'visual.viewLatest' => 'آخرین',
			'visual.viewBefore' => 'قبل',
			'visual.viewDiff' => 'تفاوت',
			'visual.noScreenshotYet' => 'هنوز تصویری ثبت نشده است.',
			'visual.noVisualChangeYet' => 'هنوز تغییر بصری ثبت نشده است.',
			'visual.setAsBaseline' => 'تنظیم به عنوان مبنا',
			'visual.baselineUpdated' => 'تصویر مبنا به‌روزرسانی شد.',
			'visual.logChanged' => 'تغییر بصری شناسایی شد',
			'visual.logNoChangeSingle' => 'بدون تغییر بصری',
			'visual.logNoChangeMany' => ({required Object count}) => 'بدون تغییر بصری · ${count} بررسی',
			'visual.notifBadge' => 'بصری',
			'visual.notifDetail' => ({required Object percent}) => 'تغییر بصری (+${percent}%)',
			_ => null,
		};
	}
}
