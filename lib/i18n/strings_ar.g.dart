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
class TranslationsAr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsAr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ar,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ar>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsAr _root = this; // ignore: unused_field

	@override 
	TranslationsAr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsAr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ar common = _Translations$common$ar._(_root);
	@override late final _Translations$languagePicker$ar languagePicker = _Translations$languagePicker$ar._(_root);
	@override late final _Translations$onboarding$ar onboarding = _Translations$onboarding$ar._(_root);
	@override late final _Translations$home$ar home = _Translations$home$ar._(_root);
	@override late final _Translations$trackSheet$ar trackSheet = _Translations$trackSheet$ar._(_root);
	@override late final _Translations$settings$ar settings = _Translations$settings$ar._(_root);
	@override late final _Translations$permissions$ar permissions = _Translations$permissions$ar._(_root);
	@override late final _Translations$about$ar about = _Translations$about$ar._(_root);
	@override late final _Translations$productDetails$ar productDetails = _Translations$productDetails$ar._(_root);
	@override late final _Translations$update$ar update = _Translations$update$ar._(_root);
	@override late final _Translations$alarm$ar alarm = _Translations$alarm$ar._(_root);
	@override late final _Translations$visual$ar visual = _Translations$visual$ar._(_root);
}

// Path: common
class _Translations$common$ar extends Translations$common$en {
	_Translations$common$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'إلغاء';
	@override String get save => 'حفظ';
	@override String get continueLabel => 'متابعة';
	@override String get close => 'إغلاق';
	@override String get search => 'بحث';
	@override String get clear => 'مسح';
	@override String get done => 'تم';
	@override String get reset => 'إعادة ضبط';
	@override String get paste => 'لصق';
}

// Path: languagePicker
class _Translations$languagePicker$ar extends Translations$languagePicker$en {
	_Translations$languagePicker$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'اختر اللغة';
	@override String get searchHint => 'ابحث عن اللغة أو الدولة...';
	@override String get defaultBadge => 'افتراضي';
}

// Path: onboarding
class _Translations$onboarding$ar extends Translations$onboarding$en {
	_Translations$onboarding$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get skip => 'تخطي';
	@override String get next => 'التالي';
	@override String get getStarted => 'ابدأ الآن';
	@override String get languageTitle => 'اختر لغتك';
	@override String get languageBody => 'اختر اللغة المفضلة لتطبيق TrackUp. اللغة الإنجليزية هي الافتراضية، ويمكنك تغييرها في أي وقت من الإعدادات.';
	@override String get chooseLanguage => 'تغيير اللغة';
	@override String get privateTitle => 'خصوصية متكاملة على جهازك';
	@override String get privateBody => 'تبقى جميع عمليات استخراج الأسعار واكتشاف التغييرات غير الطبيعية وسجل الأسعار على جهازك فقط — دون حسابات أو خوادم خارجية.';
	@override String get pickerTitle => 'اضغط على أي سعر في أي متجر';
	@override String get pickerBody => 'تصفح المتاجر مباشرة داخل TrackUp، وتجاوز نوافذ ملفات تعريف الارتباط تلقائياً، واضغط على السعر لمتابعته بسهولة.';
	@override String get chartsTitle => 'رسوم بيانية ذكية وحماية من التنبيهات الخاطئة';
	@override String get chartsBody => 'استكشف اتجاهات الأسعار لمدة 365 يوماً وحدد سعراً مستهدفاً، بينما يتم التحقق تلقائياً من الانخفاضات المفاجئة قبل إرسال التنبيه.';
	@override String get alertsTitle => 'تنبيهات فورية مع ساعات الهدوء';
	@override String get alertsBody => 'احصل على إشعار فوري عند انخفاض السعر أو وصوله للهدف أو توفره مجدداً — مع ساعات هدوء قابلة للتخصيص ومشاركة بطاقات العروض.';
	@override String get openSourceTitle => 'مفتوح المصدر بالكامل وبدون حدود';
	@override String get openSourceBody => 'لا اشتراكات ولا إعلانات ولا قيود على عدد المنتجات. جميع ميزات TrackUp مجانية تماماً للجميع.';
	@override String get notificationsTitle => 'السماح بتنبيهات انخفاض الأسعار';
	@override String get notificationsBody => 'فعّل الإشعارات ليتمكن TrackUp من تنبيهك فور انخفاض سعر المنتج أو وصوله للهدف أو عودته للمخزون.';
	@override String get allowNotifications => 'السماح بالإشعارات';
	@override String get notificationsEnabled => 'تم تفعيل الإشعارات';
	@override String get batteryTitle => 'فحص خلفي بدون قيود';
	@override String get batteryBody => 'اضبط TrackUp على «غير مقيّد» في إعدادات تحسين البطارية لكي تستمر عمليات فحص الأسعار المجدولة بموثوقية في الخلفية.';
	@override String get openBatterySettings => 'فتح إعدادات البطارية';
	@override String get batteryUnrestricted => 'البطارية غير مقيدة';
}

// Path: home
class _Translations$home$ar extends Translations$home$en {
	_Translations$home$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'عرض المجلدات';
	@override String get listView => 'عرض القائمة';
	@override String get sortWatchlist => 'ترتيب القائمة';
	@override String get notifications => 'الإشعارات';
	@override String get settings => 'الإعدادات';
	@override String get search => 'بحث';
	@override String get clearSelection => 'إلغاء التحديد';
	@override String get backToFolders => 'العودة للمجلدات';
	@override String get selectAll => 'تحديد الكل';
	@override String get pauseSelected => 'إيقاف المحدد';
	@override String get resumeSelected => 'استئناف المحدد';
	@override String get deleteSelected => 'حذف المحدد';
	@override String get totalSaved => 'إجمالي التوفير';
	@override String get checkAll => 'فحص الكل';
	@override String get tracked => 'متابع';
	@override String get priceDrops => 'انخفاضات';
	@override String get lastCheck => 'آخر فحص';
	@override String get filterAll => 'الكل';
	@override String get filterActive => 'نشط';
	@override String get filterPriceDropped => 'انخفض السعر';
	@override String get filterTargetHit => 'وصل للهدف';
	@override String get filterErrors => 'أخطاء';
	@override String get filterPaused => 'متوقف';
	@override String get trackProduct => 'متابعة منتج';
	@override String get trackFirstProduct => 'تابع أول منتج';
	@override String get resetFilters => 'إعادة ضبط الفلاتر';
	@override String get emptyTitle => 'قائمة المتابعة جاهزة';
	@override String get emptyBody => 'أضف رابط أي متجر واضغط على السعر داخل الصفحة لبدء مراقبة الأسعار بخصوصية على جهازك.';
	@override String get noMatchTitle => 'لا توجد عناصر مطابقة';
	@override String get noMatchBody => 'جرّب تغيير الفلاتر أو مسح التحديد الحالي.';
	@override String get checking => 'جارٍ الفحص...';
}

// Path: trackSheet
class _Translations$trackSheet$ar extends Translations$trackSheet$en {
	_Translations$trackSheet$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'متابعة منتج';
	@override String get subtitle => 'أدخل أو الصق رابط أي منتج لفتح الصفحة واختيار السعر.';
	@override String get urlLabel => 'رابط المنتج';
	@override String get pasteFromClipboard => 'لصق من الحافظة';
	@override String get continueLabel => 'متابعة';
	@override String get clearUrl => 'مسح الرابط';
	@override String get invalidUrl => 'أدخل رابط http:// أو https:// صحيحاً';
	@override String get emptyClipboard => 'الحافظة لا تحتوي على رابط.';
}

// Path: settings
class _Translations$settings$ar extends Translations$settings$en {
	_Translations$settings$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الإعدادات';
	@override String get appearance => 'المظهر';
	@override String get theme => 'السمة';
	@override String get themeSystem => 'النظام';
	@override String get themeLight => 'فاتح';
	@override String get themeDark => 'داكن';
	@override String get dynamicColors => 'ألوان ديناميكية';
	@override String get dynamicColorsSubtitle => 'مطابقة ألوان الخلفية عند الدعم';
	@override String get accentTone => 'لون التمييز';
	@override String get language => 'اللغة';
	@override String get displaySize => 'حجم العرض (DPI)';
	@override String get displaySizeSubtitle => 'تغيير حجم واجهة التطبيق بالكامل';
	@override String get trackingNotifications => 'المتابعة والإشعارات';
	@override String get checkInterval => 'فترة الفحص';
	@override String get defaultCurrency => 'العملة الافتراضية';
	@override String get lastBackgroundSweep => 'آخر فحص في الخلفية';
	@override String get noSweepYet => 'لم يُسجّل أي فحص في الخلفية بعد';
	@override String get headsUpPriceRises => 'تنبيهات علوية لارتفاع الأسعار';
	@override String get headsUpSubtitle => 'إظهار إشعارات منبثقة ذات أولوية';
	@override String get desktopWebView => 'وضع سطح المكتب افتراضياً';
	@override String get desktopWebViewSubtitle => 'استخدام وكيل مستخدم Chrome لسطح المكتب';
	@override String get adBlocker => 'مانع الإعلانات';
	@override String get quietHours => 'ساعات الهدوء';
	@override String get organizationApp => 'التنظيم والتطبيق';
	@override String get manageTags => 'إدارة الوسوم';
	@override String get backupRestore => 'النسخ الاحتياطي والاستعادة';
	@override String get recentlyDeleted => 'المحذوفات مؤخراً';
	@override String get permissions => 'الأذونات';
	@override String get aboutTrackUp => 'حول TrackUp';
	@override String get autoCheckUpdates => 'التحقق التلقائي من التحديثات';
	@override String get autoCheckUpdatesSubtitle => 'التحقق من إصدارات GitHub عند فتح التطبيق';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'كتم جميع التنبيهات من ${start} إلى ${end}';
	@override String get quietHoursSheetDesc => 'كتم جميع الإشعارات والمنبهات ذات الأولوية العالية خلال هذه الفترة.';
	@override String get quietHoursStart => 'وقت البدء';
	@override String get quietHoursEnd => 'وقت الانتهاء';
	@override String get saveQuietHours => 'حفظ ساعات الهدوء';
	@override String get quietHoursAllowAlarms => 'السماح بالمنبهات ذات الأولوية العالية';
	@override String get quietHoursAllowAlarmsSubtitle => 'تشغيل المنبهات بملء الشاشة أثناء ساعات الهدوء';
}

// Path: permissions
class _Translations$permissions$ar extends Translations$permissions$en {
	_Translations$permissions$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الأذونات';
	@override String get refreshStatus => 'تحديث الحالة';
	@override String get priceDropNotifications => 'إشعارات انخفاض الأسعار';
	@override String get priceDropNotificationsDesc => 'يسمح لتطبيق TrackUp بعرض تنبيهات منبثقة عند انخفاض السعر أو وصوله للهدف.';
	@override String get enableNotifications => 'تفعيل الإشعارات';
	@override String get granted => 'ممنوح';
	@override String get unrestrictedBackgroundChecks => 'فحص خلفي بدون قيود';
	@override String get unrestrictedBackgroundChecksDesc => 'يفتح إعدادات تحسين البطارية في أندرويد لتعيين TrackUp على «غير مقيّد».';
	@override String get openBatterySettings => 'فتح إعدادات البطارية';
	@override String get unrestricted => 'غير مقيد';
	@override String get lastBackgroundSweep => 'آخر فحص في الخلفية';
	@override String get openSystemSettings => 'فتح إعدادات النظام';
	@override String get alarmsReminders => 'المنبهات والتذكيرات';
	@override String get alarmsRemindersDesc => 'يسمح للعناصر ذات الأولوية العالية بإطلاق تنبيهات منبه فورية (مع احترام ساعات الهدوء).';
	@override String get allowed => 'مسموح';
	@override String get openAlarmSettings => 'فتح إعدادات المنبه';
	@override String get fullScreenAlarms => 'تنبيهات ملء الشاشة';
	@override String get fullScreenAlarmsDesc => 'يسمح بعرض التنبيهات ذات الأولوية العالية بملء الشاشة على شاشة القفل وفوق التطبيقات الأخرى.';
	@override String get openFullScreenAlarmSettings => 'فتح إعدادات ملء الشاشة';
}

// Path: about
class _Translations$about$ar extends Translations$about$en {
	_Translations$about$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'حول TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'متتبع أسعار مفتوح المصدر وخاص يعمل بالكامل على جهازك. بدون حسابات أو إعلانات أو اشتراكات أو جمع بيانات.';
	@override String get builtBy => 'تطوير برهان الدين بوهرا';
	@override String get version => 'الإصدار';
	@override String get diagnosticsDebug => 'أدوات التشخيص والتصحيح';
	@override String get sourceCode => 'الكود المصدري';
	@override String get releasesUpdates => 'الإصدارات والتحديثات';
	@override String get releasesSubtitle => 'تحقق من إصدارات GitHub لأحدث ملفات APK';
	@override String get reportBug => 'الإبلاغ عن خطأ أو اقتراح ميزة';
	@override String get reportBugSubtitle => 'فتح تذكرة على GitHub';
	@override String get license => 'الترخيص';
	@override String get licenseSubtitle => 'ترخيص Apache 2.0';
	@override String get openSourceLicenses => 'تراخيص المصادر المفتوحة';
	@override String get openSourceLicensesSubtitle => 'عرض إشعارات الحزم الخارجية';
	@override String get openLinkError => 'تعذّر فتح الرابط في المتصفح.';
	@override String get checkForUpdates => 'التحقق من التحديثات';
	@override String get checkingForUpdates => 'جارٍ التحقق من إصدارات GitHub...';
	@override String get upToDate => 'أنت تستخدم أحدث إصدار بالفعل.';
	@override String get updateCheckFailed => 'تعذر التحقق من التحديثات حاليًا.';
}

// Path: productDetails
class _Translations$productDetails$ar extends Translations$productDetails$en {
	_Translations$productDetails$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get current => 'الحالي';
	@override String get target => 'المستهدف';
	@override String get notSet => 'غير محدد';
	@override String lowest({required Object range}) => 'الأدنى (${range})';
	@override String highest({required Object range}) => 'الأعلى (${range})';
	@override String get priceHistory => 'سجل الأسعار';
	@override String get watchLog => 'سجل المراقبة';
	@override String get checkNow => 'فحص الآن';
	@override String get clearLog => 'مسح السجل';
	@override String get watchLogCleared => 'تم مسح سجل المراقبة.';
}

// Path: update
class _Translations$update$ar extends Translations$update$en {
	_Translations$update$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'يتوفر تحديث';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'ما الجديد';
	@override String get noReleaseNotes => 'إصلاحات للأخطاء وتحسينات في الأداء.';
	@override String get updateNow => 'التحديث الآن';
	@override String get downloadApk => 'تنزيل APK';
	@override String downloading({required Object percent}) => 'جارٍ تنزيل APK... ${percent}%';
	@override String get verifyingSha256 => 'جارٍ التحقق من بصمة SHA-256...';
	@override String get startingInstaller => 'جارٍ فتح مثبّت أندرويد...';
	@override String savedToDownloads({required Object path}) => 'تم الحفظ في ${path}';
	@override String get installPermissionNeeded => 'اسمح لتطبيق TrackUp بتثبيت التحديثات من إعدادات أندرويد، ثم اضغط «التحديث الآن» مجددًا.';
	@override String get openSettings => 'فتح الإعدادات';
	@override String get skipVersion => 'تخطي هذا الإصدار';
	@override String get viewOnGithub => 'عرض على GitHub';
	@override String get cancelDownload => 'إلغاء';
	@override String downloadFailed({required Object error}) => 'فشل التحديث: ${error}';
}

// Path: alarm
class _Translations$alarm$ar extends Translations$alarm$en {
	_Translations$alarm$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'منبه عالي الأولوية';
	@override String get subtitleDefault => 'إطلاق تنبيه على شكل منبه (يحترم ساعات الهدوء)';
	@override String get subtitlePrice => 'تنبيه منبه عند تغير السعر (يحترم ساعات الهدوء)';
	@override String get subtitleVisual => 'تنبيه منبه عند تغير مرئي كبير (يحترم ساعات الهدوء)';
	@override String get badge => 'منبه';
	@override String get permissionSnackBar => 'اسمح بـ "المنبهات والتذكيرات" لتطبيق TrackUp لتعمل التنبيهات عالية الأولوية بشكل موثوق.';
}

// Path: visual
class _Translations$visual$ar extends Translations$visual$en {
	_Translations$visual$ar._(TranslationsAr root) : this._root = root, super.internal(root);

	final TranslationsAr _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'تحديد السعر';
	@override String get trackVisual => 'تتبع بصري';
	@override String get badge => 'بصري';
	@override String get visualWatch => 'مراقبة بصرية';
	@override String get fullView => 'عرض كامل';
	@override String get cropRegion => 'تحديد منطقة';
	@override String get cropHint => 'اسحب المربع أو الزوايا لتحديد المنطقة المراد مراقبتها.';
	@override String get scrollHint => 'مرّر إلى الجزء الذي تريد مراقبته ثم التقط.';
	@override String get capturing => 'جارٍ الالتقاط...';
	@override String get captureAndTrack => 'التقاط وتتبع';
	@override String get captureFailed => 'تعذر التقاط لقطة الشاشة. حاول مجددًا.';
	@override String get confirmTitle => 'تتبع التغييرات البصرية';
	@override String get watchName => 'اسم المراقبة';
	@override String alertThresholdTitle({required Object percent}) => 'حد التنبيه: تغير بصري بنسبة ${percent}%';
	@override String alertThresholdSubtitle({required Object percent}) => 'أرسل تنبيهًا عند تغير ${percent}% على الأقل من المنطقة.';
	@override String get thresholdLabel => 'حد التغيير البصري';
	@override String get updateBaseline => 'تحديث خط الأساس';
	@override String get saveVisualWatch => 'حفظ المراقبة البصرية';
	@override String get recaptureArea => 'إعادة التقاط الصفحة / المنطقة';
	@override String get recaptureShort => 'إعادة التقاط';
	@override String get baseline => 'خط الأساس';
	@override String changedStatus({required Object percent}) => 'تغيّر · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'لا تغيير · ${percent}%';
	@override String get modeLabel => 'الوضع';
	@override String get lastDiffLabel => 'آخر فرق';
	@override String get thresholdMetric => 'الحد';
	@override String get statusLabel => 'الحالة';
	@override String get statusChanged => 'متغيّر';
	@override String get statusUnchanged => 'دون تغيير';
	@override String get diffTab => 'الفرق البصري';
	@override String get comparisonTitle => 'المقارنة البصرية';
	@override String get viewOriginal => 'الأصلية';
	@override String get viewLatest => 'الأحدث';
	@override String get viewBefore => 'قبل';
	@override String get viewDiff => 'الفرق';
	@override String get noScreenshotYet => 'لم تُلتقط أي لقطة شاشة بعد.';
	@override String get noVisualChangeYet => 'لم يُسجل أي تغيير بصري بعد.';
	@override String get setAsBaseline => 'تعيين كخط أساس';
	@override String get baselineUpdated => 'تم تحديث لقطة الأساس.';
	@override String get logChanged => 'تم رصد تغيير بصري';
	@override String get logNoChangeSingle => 'لا تغيير بصري';
	@override String logNoChangeMany({required Object count}) => 'لا تغيير بصري · ${count} فحوصات';
	@override String get notifBadge => 'بصري';
	@override String notifDetail({required Object percent}) => 'تغيير بصري (+${percent}%)';
}

/// The flat map containing all translations for locale <ar>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsAr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'إلغاء',
			'common.save' => 'حفظ',
			'common.continueLabel' => 'متابعة',
			'common.close' => 'إغلاق',
			'common.search' => 'بحث',
			'common.clear' => 'مسح',
			'common.done' => 'تم',
			'common.reset' => 'إعادة ضبط',
			'common.paste' => 'لصق',
			'languagePicker.title' => 'اختر اللغة',
			'languagePicker.searchHint' => 'ابحث عن اللغة أو الدولة...',
			'languagePicker.defaultBadge' => 'افتراضي',
			'onboarding.skip' => 'تخطي',
			'onboarding.next' => 'التالي',
			'onboarding.getStarted' => 'ابدأ الآن',
			'onboarding.languageTitle' => 'اختر لغتك',
			'onboarding.languageBody' => 'اختر اللغة المفضلة لتطبيق TrackUp. اللغة الإنجليزية هي الافتراضية، ويمكنك تغييرها في أي وقت من الإعدادات.',
			'onboarding.chooseLanguage' => 'تغيير اللغة',
			'onboarding.privateTitle' => 'خصوصية متكاملة على جهازك',
			'onboarding.privateBody' => 'تبقى جميع عمليات استخراج الأسعار واكتشاف التغييرات غير الطبيعية وسجل الأسعار على جهازك فقط — دون حسابات أو خوادم خارجية.',
			'onboarding.pickerTitle' => 'اضغط على أي سعر في أي متجر',
			'onboarding.pickerBody' => 'تصفح المتاجر مباشرة داخل TrackUp، وتجاوز نوافذ ملفات تعريف الارتباط تلقائياً، واضغط على السعر لمتابعته بسهولة.',
			'onboarding.chartsTitle' => 'رسوم بيانية ذكية وحماية من التنبيهات الخاطئة',
			'onboarding.chartsBody' => 'استكشف اتجاهات الأسعار لمدة 365 يوماً وحدد سعراً مستهدفاً، بينما يتم التحقق تلقائياً من الانخفاضات المفاجئة قبل إرسال التنبيه.',
			'onboarding.alertsTitle' => 'تنبيهات فورية مع ساعات الهدوء',
			'onboarding.alertsBody' => 'احصل على إشعار فوري عند انخفاض السعر أو وصوله للهدف أو توفره مجدداً — مع ساعات هدوء قابلة للتخصيص ومشاركة بطاقات العروض.',
			'onboarding.openSourceTitle' => 'مفتوح المصدر بالكامل وبدون حدود',
			'onboarding.openSourceBody' => 'لا اشتراكات ولا إعلانات ولا قيود على عدد المنتجات. جميع ميزات TrackUp مجانية تماماً للجميع.',
			'onboarding.notificationsTitle' => 'السماح بتنبيهات انخفاض الأسعار',
			'onboarding.notificationsBody' => 'فعّل الإشعارات ليتمكن TrackUp من تنبيهك فور انخفاض سعر المنتج أو وصوله للهدف أو عودته للمخزون.',
			'onboarding.allowNotifications' => 'السماح بالإشعارات',
			'onboarding.notificationsEnabled' => 'تم تفعيل الإشعارات',
			'onboarding.batteryTitle' => 'فحص خلفي بدون قيود',
			'onboarding.batteryBody' => 'اضبط TrackUp على «غير مقيّد» في إعدادات تحسين البطارية لكي تستمر عمليات فحص الأسعار المجدولة بموثوقية في الخلفية.',
			'onboarding.openBatterySettings' => 'فتح إعدادات البطارية',
			'onboarding.batteryUnrestricted' => 'البطارية غير مقيدة',
			'home.title' => 'TrackUp',
			'home.folderView' => 'عرض المجلدات',
			'home.listView' => 'عرض القائمة',
			'home.sortWatchlist' => 'ترتيب القائمة',
			'home.notifications' => 'الإشعارات',
			'home.settings' => 'الإعدادات',
			'home.search' => 'بحث',
			'home.clearSelection' => 'إلغاء التحديد',
			'home.backToFolders' => 'العودة للمجلدات',
			'home.selectAll' => 'تحديد الكل',
			'home.pauseSelected' => 'إيقاف المحدد',
			'home.resumeSelected' => 'استئناف المحدد',
			'home.deleteSelected' => 'حذف المحدد',
			'home.totalSaved' => 'إجمالي التوفير',
			'home.checkAll' => 'فحص الكل',
			'home.tracked' => 'متابع',
			'home.priceDrops' => 'انخفاضات',
			'home.lastCheck' => 'آخر فحص',
			'home.filterAll' => 'الكل',
			'home.filterActive' => 'نشط',
			'home.filterPriceDropped' => 'انخفض السعر',
			'home.filterTargetHit' => 'وصل للهدف',
			'home.filterErrors' => 'أخطاء',
			'home.filterPaused' => 'متوقف',
			'home.trackProduct' => 'متابعة منتج',
			'home.trackFirstProduct' => 'تابع أول منتج',
			'home.resetFilters' => 'إعادة ضبط الفلاتر',
			'home.emptyTitle' => 'قائمة المتابعة جاهزة',
			'home.emptyBody' => 'أضف رابط أي متجر واضغط على السعر داخل الصفحة لبدء مراقبة الأسعار بخصوصية على جهازك.',
			'home.noMatchTitle' => 'لا توجد عناصر مطابقة',
			'home.noMatchBody' => 'جرّب تغيير الفلاتر أو مسح التحديد الحالي.',
			'home.checking' => 'جارٍ الفحص...',
			'trackSheet.title' => 'متابعة منتج',
			'trackSheet.subtitle' => 'أدخل أو الصق رابط أي منتج لفتح الصفحة واختيار السعر.',
			'trackSheet.urlLabel' => 'رابط المنتج',
			'trackSheet.pasteFromClipboard' => 'لصق من الحافظة',
			'trackSheet.continueLabel' => 'متابعة',
			'trackSheet.clearUrl' => 'مسح الرابط',
			'trackSheet.invalidUrl' => 'أدخل رابط http:// أو https:// صحيحاً',
			'trackSheet.emptyClipboard' => 'الحافظة لا تحتوي على رابط.',
			'settings.title' => 'الإعدادات',
			'settings.appearance' => 'المظهر',
			'settings.theme' => 'السمة',
			'settings.themeSystem' => 'النظام',
			'settings.themeLight' => 'فاتح',
			'settings.themeDark' => 'داكن',
			'settings.dynamicColors' => 'ألوان ديناميكية',
			'settings.dynamicColorsSubtitle' => 'مطابقة ألوان الخلفية عند الدعم',
			'settings.accentTone' => 'لون التمييز',
			'settings.language' => 'اللغة',
			'settings.displaySize' => 'حجم العرض (DPI)',
			'settings.displaySizeSubtitle' => 'تغيير حجم واجهة التطبيق بالكامل',
			'settings.trackingNotifications' => 'المتابعة والإشعارات',
			'settings.checkInterval' => 'فترة الفحص',
			'settings.defaultCurrency' => 'العملة الافتراضية',
			'settings.lastBackgroundSweep' => 'آخر فحص في الخلفية',
			'settings.noSweepYet' => 'لم يُسجّل أي فحص في الخلفية بعد',
			'settings.headsUpPriceRises' => 'تنبيهات علوية لارتفاع الأسعار',
			'settings.headsUpSubtitle' => 'إظهار إشعارات منبثقة ذات أولوية',
			'settings.desktopWebView' => 'وضع سطح المكتب افتراضياً',
			'settings.desktopWebViewSubtitle' => 'استخدام وكيل مستخدم Chrome لسطح المكتب',
			'settings.adBlocker' => 'مانع الإعلانات',
			'settings.quietHours' => 'ساعات الهدوء',
			'settings.organizationApp' => 'التنظيم والتطبيق',
			'settings.manageTags' => 'إدارة الوسوم',
			'settings.backupRestore' => 'النسخ الاحتياطي والاستعادة',
			'settings.recentlyDeleted' => 'المحذوفات مؤخراً',
			'settings.permissions' => 'الأذونات',
			'settings.aboutTrackUp' => 'حول TrackUp',
			'settings.autoCheckUpdates' => 'التحقق التلقائي من التحديثات',
			'settings.autoCheckUpdatesSubtitle' => 'التحقق من إصدارات GitHub عند فتح التطبيق',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'كتم جميع التنبيهات من ${start} إلى ${end}',
			'settings.quietHoursSheetDesc' => 'كتم جميع الإشعارات والمنبهات ذات الأولوية العالية خلال هذه الفترة.',
			'settings.quietHoursStart' => 'وقت البدء',
			'settings.quietHoursEnd' => 'وقت الانتهاء',
			'settings.saveQuietHours' => 'حفظ ساعات الهدوء',
			'settings.quietHoursAllowAlarms' => 'السماح بالمنبهات ذات الأولوية العالية',
			'settings.quietHoursAllowAlarmsSubtitle' => 'تشغيل المنبهات بملء الشاشة أثناء ساعات الهدوء',
			'permissions.title' => 'الأذونات',
			'permissions.refreshStatus' => 'تحديث الحالة',
			'permissions.priceDropNotifications' => 'إشعارات انخفاض الأسعار',
			'permissions.priceDropNotificationsDesc' => 'يسمح لتطبيق TrackUp بعرض تنبيهات منبثقة عند انخفاض السعر أو وصوله للهدف.',
			'permissions.enableNotifications' => 'تفعيل الإشعارات',
			'permissions.granted' => 'ممنوح',
			'permissions.unrestrictedBackgroundChecks' => 'فحص خلفي بدون قيود',
			'permissions.unrestrictedBackgroundChecksDesc' => 'يفتح إعدادات تحسين البطارية في أندرويد لتعيين TrackUp على «غير مقيّد».',
			'permissions.openBatterySettings' => 'فتح إعدادات البطارية',
			'permissions.unrestricted' => 'غير مقيد',
			'permissions.lastBackgroundSweep' => 'آخر فحص في الخلفية',
			'permissions.openSystemSettings' => 'فتح إعدادات النظام',
			'permissions.alarmsReminders' => 'المنبهات والتذكيرات',
			'permissions.alarmsRemindersDesc' => 'يسمح للعناصر ذات الأولوية العالية بإطلاق تنبيهات منبه فورية (مع احترام ساعات الهدوء).',
			'permissions.allowed' => 'مسموح',
			'permissions.openAlarmSettings' => 'فتح إعدادات المنبه',
			'permissions.fullScreenAlarms' => 'تنبيهات ملء الشاشة',
			'permissions.fullScreenAlarmsDesc' => 'يسمح بعرض التنبيهات ذات الأولوية العالية بملء الشاشة على شاشة القفل وفوق التطبيقات الأخرى.',
			'permissions.openFullScreenAlarmSettings' => 'فتح إعدادات ملء الشاشة',
			'about.title' => 'حول TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'متتبع أسعار مفتوح المصدر وخاص يعمل بالكامل على جهازك. بدون حسابات أو إعلانات أو اشتراكات أو جمع بيانات.',
			'about.builtBy' => 'تطوير برهان الدين بوهرا',
			'about.version' => 'الإصدار',
			'about.diagnosticsDebug' => 'أدوات التشخيص والتصحيح',
			'about.sourceCode' => 'الكود المصدري',
			'about.releasesUpdates' => 'الإصدارات والتحديثات',
			'about.releasesSubtitle' => 'تحقق من إصدارات GitHub لأحدث ملفات APK',
			'about.reportBug' => 'الإبلاغ عن خطأ أو اقتراح ميزة',
			'about.reportBugSubtitle' => 'فتح تذكرة على GitHub',
			'about.license' => 'الترخيص',
			'about.licenseSubtitle' => 'ترخيص Apache 2.0',
			'about.openSourceLicenses' => 'تراخيص المصادر المفتوحة',
			'about.openSourceLicensesSubtitle' => 'عرض إشعارات الحزم الخارجية',
			'about.openLinkError' => 'تعذّر فتح الرابط في المتصفح.',
			'about.checkForUpdates' => 'التحقق من التحديثات',
			'about.checkingForUpdates' => 'جارٍ التحقق من إصدارات GitHub...',
			'about.upToDate' => 'أنت تستخدم أحدث إصدار بالفعل.',
			'about.updateCheckFailed' => 'تعذر التحقق من التحديثات حاليًا.',
			'productDetails.current' => 'الحالي',
			'productDetails.target' => 'المستهدف',
			'productDetails.notSet' => 'غير محدد',
			'productDetails.lowest' => ({required Object range}) => 'الأدنى (${range})',
			'productDetails.highest' => ({required Object range}) => 'الأعلى (${range})',
			'productDetails.priceHistory' => 'سجل الأسعار',
			'productDetails.watchLog' => 'سجل المراقبة',
			'productDetails.checkNow' => 'فحص الآن',
			'productDetails.clearLog' => 'مسح السجل',
			'productDetails.watchLogCleared' => 'تم مسح سجل المراقبة.',
			'update.title' => 'يتوفر تحديث',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'ما الجديد',
			'update.noReleaseNotes' => 'إصلاحات للأخطاء وتحسينات في الأداء.',
			'update.updateNow' => 'التحديث الآن',
			'update.downloadApk' => 'تنزيل APK',
			'update.downloading' => ({required Object percent}) => 'جارٍ تنزيل APK... ${percent}%',
			'update.verifyingSha256' => 'جارٍ التحقق من بصمة SHA-256...',
			'update.startingInstaller' => 'جارٍ فتح مثبّت أندرويد...',
			'update.savedToDownloads' => ({required Object path}) => 'تم الحفظ في ${path}',
			'update.installPermissionNeeded' => 'اسمح لتطبيق TrackUp بتثبيت التحديثات من إعدادات أندرويد، ثم اضغط «التحديث الآن» مجددًا.',
			'update.openSettings' => 'فتح الإعدادات',
			'update.skipVersion' => 'تخطي هذا الإصدار',
			'update.viewOnGithub' => 'عرض على GitHub',
			'update.cancelDownload' => 'إلغاء',
			'update.downloadFailed' => ({required Object error}) => 'فشل التحديث: ${error}',
			'alarm.title' => 'منبه عالي الأولوية',
			'alarm.subtitleDefault' => 'إطلاق تنبيه على شكل منبه (يحترم ساعات الهدوء)',
			'alarm.subtitlePrice' => 'تنبيه منبه عند تغير السعر (يحترم ساعات الهدوء)',
			'alarm.subtitleVisual' => 'تنبيه منبه عند تغير مرئي كبير (يحترم ساعات الهدوء)',
			'alarm.badge' => 'منبه',
			'alarm.permissionSnackBar' => 'اسمح بـ "المنبهات والتذكيرات" لتطبيق TrackUp لتعمل التنبيهات عالية الأولوية بشكل موثوق.',
			'visual.pickPrice' => 'تحديد السعر',
			'visual.trackVisual' => 'تتبع بصري',
			'visual.badge' => 'بصري',
			'visual.visualWatch' => 'مراقبة بصرية',
			'visual.fullView' => 'عرض كامل',
			'visual.cropRegion' => 'تحديد منطقة',
			'visual.cropHint' => 'اسحب المربع أو الزوايا لتحديد المنطقة المراد مراقبتها.',
			'visual.scrollHint' => 'مرّر إلى الجزء الذي تريد مراقبته ثم التقط.',
			'visual.capturing' => 'جارٍ الالتقاط...',
			'visual.captureAndTrack' => 'التقاط وتتبع',
			'visual.captureFailed' => 'تعذر التقاط لقطة الشاشة. حاول مجددًا.',
			'visual.confirmTitle' => 'تتبع التغييرات البصرية',
			'visual.watchName' => 'اسم المراقبة',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'حد التنبيه: تغير بصري بنسبة ${percent}%',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'أرسل تنبيهًا عند تغير ${percent}% على الأقل من المنطقة.',
			'visual.thresholdLabel' => 'حد التغيير البصري',
			'visual.updateBaseline' => 'تحديث خط الأساس',
			'visual.saveVisualWatch' => 'حفظ المراقبة البصرية',
			'visual.recaptureArea' => 'إعادة التقاط الصفحة / المنطقة',
			'visual.recaptureShort' => 'إعادة التقاط',
			'visual.baseline' => 'خط الأساس',
			'visual.changedStatus' => ({required Object percent}) => 'تغيّر · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'لا تغيير · ${percent}%',
			'visual.modeLabel' => 'الوضع',
			'visual.lastDiffLabel' => 'آخر فرق',
			'visual.thresholdMetric' => 'الحد',
			'visual.statusLabel' => 'الحالة',
			'visual.statusChanged' => 'متغيّر',
			'visual.statusUnchanged' => 'دون تغيير',
			'visual.diffTab' => 'الفرق البصري',
			'visual.comparisonTitle' => 'المقارنة البصرية',
			'visual.viewOriginal' => 'الأصلية',
			'visual.viewLatest' => 'الأحدث',
			'visual.viewBefore' => 'قبل',
			'visual.viewDiff' => 'الفرق',
			'visual.noScreenshotYet' => 'لم تُلتقط أي لقطة شاشة بعد.',
			'visual.noVisualChangeYet' => 'لم يُسجل أي تغيير بصري بعد.',
			'visual.setAsBaseline' => 'تعيين كخط أساس',
			'visual.baselineUpdated' => 'تم تحديث لقطة الأساس.',
			'visual.logChanged' => 'تم رصد تغيير بصري',
			'visual.logNoChangeSingle' => 'لا تغيير بصري',
			'visual.logNoChangeMany' => ({required Object count}) => 'لا تغيير بصري · ${count} فحوصات',
			'visual.notifBadge' => 'بصري',
			'visual.notifDetail' => ({required Object percent}) => 'تغيير بصري (+${percent}%)',
			_ => null,
		};
	}
}
