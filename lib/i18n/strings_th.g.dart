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
class TranslationsTh extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTh({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.th,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <th>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsTh _root = this; // ignore: unused_field

	@override 
	TranslationsTh $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTh(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$th common = _Translations$common$th._(_root);
	@override late final _Translations$languagePicker$th languagePicker = _Translations$languagePicker$th._(_root);
	@override late final _Translations$onboarding$th onboarding = _Translations$onboarding$th._(_root);
	@override late final _Translations$home$th home = _Translations$home$th._(_root);
	@override late final _Translations$trackSheet$th trackSheet = _Translations$trackSheet$th._(_root);
	@override late final _Translations$settings$th settings = _Translations$settings$th._(_root);
	@override late final _Translations$permissions$th permissions = _Translations$permissions$th._(_root);
	@override late final _Translations$about$th about = _Translations$about$th._(_root);
	@override late final _Translations$productDetails$th productDetails = _Translations$productDetails$th._(_root);
	@override late final _Translations$update$th update = _Translations$update$th._(_root);
	@override late final _Translations$alarm$th alarm = _Translations$alarm$th._(_root);
	@override late final _Translations$visual$th visual = _Translations$visual$th._(_root);
}

// Path: common
class _Translations$common$th extends Translations$common$en {
	_Translations$common$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'ยกเลิก';
	@override String get save => 'บันทึก';
	@override String get continueLabel => 'ดำเนินการต่อ';
	@override String get close => 'ปิด';
	@override String get search => 'ค้นหา';
	@override String get clear => 'ล้าง';
	@override String get done => 'เสร็จสิ้น';
	@override String get reset => 'รีเซ็ต';
	@override String get paste => 'วาง';
}

// Path: languagePicker
class _Translations$languagePicker$th extends Translations$languagePicker$en {
	_Translations$languagePicker$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'เลือกภาษา';
	@override String get searchHint => 'ค้นหาภาษาหรือภูมิภาค...';
	@override String get defaultBadge => 'ค่าเริ่มต้น';
}

// Path: onboarding
class _Translations$onboarding$th extends Translations$onboarding$en {
	_Translations$onboarding$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get skip => 'ข้าม';
	@override String get next => 'ถัดไป';
	@override String get getStarted => 'เริ่มต้นใช้งาน';
	@override String get languageTitle => 'เลือกภาษาของคุณ';
	@override String get languageBody => 'เลือกภาษาที่ต้องการสำหรับ TrackUp ค่าเริ่มต้นคือภาษาอังกฤษ และสามารถเปลี่ยนได้ทุกเมื่อในการตั้งค่า';
	@override String get chooseLanguage => 'เปลี่ยนภาษา';
	@override String get privateTitle => 'เป็นส่วนตัวตั้งแต่แรก';
	@override String get privateBody => 'การดึงราคา การตรวจจับความผิดปกติ และประวัติราคาทั้งหมดอยู่บนอุปกรณ์ของคุณเท่านั้น — ไม่มีบัญชีหรือเซิร์ฟเวอร์ภายนอก';
	@override String get pickerTitle => 'แตะราคาใดก็ได้ในทุกร้านค้า';
	@override String get pickerBody => 'เปิดร้านค้าใน TrackUp ได้โดยตรง ปิดป๊อปอัปคุกกี้อัตโนมัติ และแตะราคาที่ต้องการติดตามได้เลย';
	@override String get chartsTitle => 'กราฟอัจฉริยะและการป้องกัน';
	@override String get chartsBody => 'ดูแนวโน้มราคา 365 วันและราคาเป้าหมาย โดยการลดราคาที่น่าสงสัยจะถูกตรวจสอบอัตโนมัติก่อนแจ้งเตือน';
	@override String get alertsTitle => 'แจ้งเตือนทันทีพร้อมชั่วโมงเงียบ';
	@override String get alertsBody => 'รับการแจ้งเตือนทันทีเมื่อราคาลดลง ถึงเป้าหมาย หรือมีสินค้ากลับเข้าสต็อก พร้อมตั้งค่าชั่วโมงเงียบ';
	@override String get openSourceTitle => 'โอเพ่นซอร์ส 100% และไม่จำกัด';
	@override String get openSourceBody => 'ไม่มีค่าสมัคร ไม่มีโฆษณา และไม่จำกัดจำนวนสินค้า ทุกฟีเจอร์ใน TrackUp ใช้งานได้ฟรีทั้งหมด';
	@override String get notificationsTitle => 'อนุญาตการแจ้งเตือนราคาลดลง';
	@override String get notificationsBody => 'เปิดการแจ้งเตือนเพื่อให้ TrackUp แจ้งคุณทันทีเมื่อสินค้าลดราคา ถึงเป้าหมาย หรือกลับมามีสินค้า';
	@override String get allowNotifications => 'อนุญาตการแจ้งเตือน';
	@override String get notificationsEnabled => 'เปิดการแจ้งเตือนแล้ว';
	@override String get batteryTitle => 'ตรวจสอบเบื้องหลังแบบไม่จำกัด';
	@override String get batteryBody => 'ตั้งค่า TrackUp เป็น «ไม่มีข้อจำกัด» ในการเพิ่มประสิทธิภาพแบตเตอรี่ Android เพื่อให้ตรวจสอบราคาได้ต่อเนื่อง';
	@override String get openBatterySettings => 'เปิดการตั้งค่าแบตเตอรี่';
	@override String get batteryUnrestricted => 'แบตเตอรี่ไม่มีข้อจำกัดแล้ว';
}

// Path: home
class _Translations$home$th extends Translations$home$en {
	_Translations$home$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'มุมมองโฟลเดอร์';
	@override String get listView => 'มุมมองรายการ';
	@override String get sortWatchlist => 'เรียงลำดับ';
	@override String get notifications => 'การแจ้งเตือน';
	@override String get settings => 'การตั้งค่า';
	@override String get search => 'ค้นหา';
	@override String get clearSelection => 'ล้างที่เลือก';
	@override String get backToFolders => 'กลับไปโฟลเดอร์';
	@override String get selectAll => 'เลือกทั้งหมด';
	@override String get pauseSelected => 'หยุดชั่วคราวที่เลือก';
	@override String get resumeSelected => 'ทำต่อที่เลือก';
	@override String get deleteSelected => 'ลบที่เลือก';
	@override String get totalSaved => 'ประหยัดรวม';
	@override String get checkAll => 'ตรวจสอบทั้งหมด';
	@override String get tracked => 'กำลังติดตาม';
	@override String get priceDrops => 'ราคาลดลง';
	@override String get lastCheck => 'ตรวจล่าสุด';
	@override String get filterAll => 'ทั้งหมด';
	@override String get filterActive => 'ใช้งานอยู่';
	@override String get filterPriceDropped => 'ราคาลดลง';
	@override String get filterTargetHit => 'ถึงเป้าหมาย';
	@override String get filterErrors => 'ข้อผิดพลาด';
	@override String get filterPaused => 'หยุดชั่วคราว';
	@override String get trackProduct => 'ติดตามสินค้า';
	@override String get trackFirstProduct => 'ติดตามสินค้าชิ้นแรก';
	@override String get resetFilters => 'รีเซ็ตตัวกรอง';
	@override String get emptyTitle => 'รายการติดตามของคุณพร้อมแล้ว';
	@override String get emptyBody => 'เพิ่มลิงก์ร้านค้าแล้วแตะราคาบนหน้าเว็บเพื่อเริ่มติดตามราคาอย่างเป็นส่วนตัวบนอุปกรณ์ของคุณ';
	@override String get noMatchTitle => 'ไม่พบรายการที่ตรงกัน';
	@override String get noMatchBody => 'ลองเปลี่ยนตัวกรองหรือล้างรายการที่เลือก';
	@override String get checking => 'กำลังตรวจ...';
}

// Path: trackSheet
class _Translations$trackSheet$th extends Translations$trackSheet$en {
	_Translations$trackSheet$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'ติดตามสินค้า';
	@override String get subtitle => 'ป้อนหรือวางลิงก์สินค้าจากร้านค้าใดก็ได้เพื่อเปิดหน้าเว็บและเลือกราคา';
	@override String get urlLabel => 'URL สินค้า';
	@override String get pasteFromClipboard => 'วางจากคลิปบอร์ด';
	@override String get continueLabel => 'ดำเนินการต่อ';
	@override String get clearUrl => 'ล้าง URL';
	@override String get invalidUrl => 'กรุณาใส่ URL http:// หรือ https:// ที่ถูกต้อง';
	@override String get emptyClipboard => 'ไม่พบลิงก์ในคลิปบอร์ด';
}

// Path: settings
class _Translations$settings$th extends Translations$settings$en {
	_Translations$settings$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'การตั้งค่า';
	@override String get appearance => 'รูปลักษณ์';
	@override String get theme => 'ธีม';
	@override String get themeSystem => 'ตามระบบ';
	@override String get themeLight => 'สว่าง';
	@override String get themeDark => 'มืด';
	@override String get dynamicColors => 'สีไดนามิก';
	@override String get dynamicColorsSubtitle => 'ปรับสีให้เข้ากับวอลเปเปอร์เมื่อรองรับ';
	@override String get accentTone => 'สีเน้น';
	@override String get language => 'ภาษา';
	@override String get displaySize => 'ขนาดการแสดงผล (DPI)';
	@override String get displaySizeSubtitle => 'ปรับขนาดอินเทอร์เฟซของทั้งแอป';
	@override String get trackingNotifications => 'การติดตามและการแจ้งเตือน';
	@override String get checkInterval => 'ความถี่ในการตรวจ';
	@override String get defaultCurrency => 'สกุลเงินเริ่มต้น';
	@override String get lastBackgroundSweep => 'การตรวจเบื้องหลังล่าสุด';
	@override String get noSweepYet => 'ยังไม่มีประวัติการตรวจเบื้องหลัง';
	@override String get headsUpPriceRises => 'แจ้งเตือนป๊อปอัปเมื่อราคาขึ้น';
	@override String get headsUpSubtitle => 'แสดงแบนเนอร์แจ้งเตือนสำคัญ';
	@override String get desktopWebView => 'มุมมองเดสก์ท็อปเริ่มต้น';
	@override String get desktopWebViewSubtitle => 'ใช้ Chrome user-agent ของเดสก์ท็อป';
	@override String get adBlocker => 'ตัวบล็อกโฆษณา';
	@override String get quietHours => 'ชั่วโมงเงียบ';
	@override String get organizationApp => 'การจัดระเบียบและแอป';
	@override String get manageTags => 'จัดการแท็ก';
	@override String get backupRestore => 'สำรองและกู้คืนข้อมูล';
	@override String get recentlyDeleted => 'ที่เพิ่งลบ';
	@override String get permissions => 'สิทธิ์การใช้งาน';
	@override String get aboutTrackUp => 'เกี่ยวกับ TrackUp';
	@override String get autoCheckUpdates => 'ตรวจสอบอัปเดตอัตโนมัติ';
	@override String get autoCheckUpdatesSubtitle => 'ตรวจสอบ GitHub Releases เมื่อเปิดแอป';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'ปิดเสียงการแจ้งเตือนทั้งหมดตั้งแต่ ${start} ถึง ${end}';
	@override String get quietHoursSheetDesc => 'ปิดเสียงการแจ้งเตือนและการปลุกความสำคัญสูงทั้งหมดในช่วงเวลานี้';
	@override String get quietHoursStart => 'เวลาเริ่มต้น';
	@override String get quietHoursEnd => 'เวลาสิ้นสุด';
	@override String get saveQuietHours => 'บันทึกช่วงเวลาเงียบ';
	@override String get quietHoursAllowAlarms => 'อนุญาตนาฬิกาปลุกความสำคัญสูง';
	@override String get quietHoursAllowAlarmsSubtitle => 'ยังคงส่งเสียงปลุกเต็มหน้าจอในช่วงเวลาเงียบ';
}

// Path: permissions
class _Translations$permissions$th extends Translations$permissions$en {
	_Translations$permissions$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'สิทธิ์การใช้งาน';
	@override String get refreshStatus => 'รีเฟรชสถานะ';
	@override String get priceDropNotifications => 'การแจ้งเตือนราคาลดลง';
	@override String get priceDropNotificationsDesc => 'อนุญาตให้ TrackUp แสดงแจ้งเตือนเมื่อราคาลดลงหรือถึงเป้าหมาย';
	@override String get enableNotifications => 'เปิดการแจ้งเตือน';
	@override String get granted => 'อนุญาตแล้ว';
	@override String get unrestrictedBackgroundChecks => 'การตรวจเบื้องหลังแบบไม่จำกัด';
	@override String get unrestrictedBackgroundChecksDesc => 'เปิดการตั้งค่าแบตเตอรี่ Android เพื่อตั้ง TrackUp เป็นไม่มีข้อจำกัด';
	@override String get openBatterySettings => 'เปิดการตั้งค่าแบตเตอรี่';
	@override String get unrestricted => 'ไม่มีข้อจำกัด';
	@override String get lastBackgroundSweep => 'การตรวจเบื้องหลังล่าสุด';
	@override String get openSystemSettings => 'เปิดการตั้งค่าระบบ';
	@override String get alarmsReminders => 'นาฬิกาปลุกและการแจ้งเตือน';
	@override String get alarmsRemindersDesc => 'อนุญาตให้รายการสำคัญแจ้งเตือนแบบนาฬิกาปลุกทันที (เคารพช่วงเวลาเงียบ)';
	@override String get allowed => 'อนุญาตแล้ว';
	@override String get openAlarmSettings => 'เปิดการตั้งค่าน้ำเสียงปลุก';
	@override String get fullScreenAlarms => 'การแจ้งเตือนแบบเต็มหน้าจอ';
	@override String get fullScreenAlarmsDesc => 'อนุญาตให้การแจ้งเตือนสำคัญแสดงแบบเต็มหน้าจอบนหน้าจอล็อกและทับแอปอื่นที่เปิดอยู่';
	@override String get openFullScreenAlarmSettings => 'เปิดการตั้งค่าเต็มหน้าจอ';
}

// Path: about
class _Translations$about$th extends Translations$about$en {
	_Translations$about$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'เกี่ยวกับ TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'แอปติดตามราคาแบบโอเพ่นซอร์สและเป็นส่วนตัว ทำงานบนเครื่องของคุณ 100% ไม่มีบัญชี ไม่มีโฆษณา และไม่เก็บข้อมูล';
	@override String get builtBy => 'พัฒนาโดย Burhanuddin Bohra';
	@override String get version => 'เวอร์ชัน';
	@override String get diagnosticsDebug => 'เครื่องมือวินิจฉัยและดีบัก';
	@override String get sourceCode => 'ซอร์สโค้ด';
	@override String get releasesUpdates => 'เวอร์ชันและการอัปเดต';
	@override String get releasesSubtitle => 'ดู APK ล่าสุดได้ใน GitHub Releases';
	@override String get reportBug => 'แจ้งปัญหาหรือแนะนำฟีเจอร์';
	@override String get reportBugSubtitle => 'เปิด issue บน GitHub';
	@override String get license => 'สัญญาอนุญาต';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'สัญญาอนุญาตโอเพ่นซอร์ส';
	@override String get openSourceLicensesSubtitle => 'ดูรายละเอียดแพ็กเกจภายนอก';
	@override String get openLinkError => 'ไม่สามารถเปิดลิงก์ในเบราว์เซอร์ได้';
	@override String get checkForUpdates => 'ตรวจสอบการอัปเดต';
	@override String get checkingForUpdates => 'กำลังตรวจสอบ GitHub Releases...';
	@override String get upToDate => 'คุณใช้เวอร์ชันล่าสุดอยู่แล้ว';
	@override String get updateCheckFailed => 'ไม่สามารถตรวจสอบการอัปเดตได้ในขณะนี้';
}

// Path: productDetails
class _Translations$productDetails$th extends Translations$productDetails$en {
	_Translations$productDetails$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get current => 'ปัจจุบัน';
	@override String get target => 'เป้าหมาย';
	@override String get notSet => 'ยังไม่ตั้งค่า';
	@override String lowest({required Object range}) => 'ต่ำสุด (${range})';
	@override String highest({required Object range}) => 'สูงสุด (${range})';
	@override String get priceHistory => 'ประวัติราคา';
	@override String get watchLog => 'บันทึกการตรวจ';
	@override String get checkNow => 'ตรวจตอนนี้';
	@override String get clearLog => 'ล้างบันทึก';
	@override String get watchLogCleared => 'ล้างบันทึกการตรวจแล้ว';
}

// Path: update
class _Translations$update$th extends Translations$update$en {
	_Translations$update$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'มีอัปเดตใหม่';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'มีอะไรใหม่';
	@override String get noReleaseNotes => 'แก้ไขข้อบกพร่องและปรับปรุงประสิทธิภาพ';
	@override String get updateNow => 'อัปเดตทันที';
	@override String get downloadApk => 'ดาวน์โหลด APK';
	@override String downloading({required Object percent}) => 'กำลังดาวน์โหลด APK... ${percent}%';
	@override String get verifyingSha256 => 'กำลังตรวจสอบค่า SHA-256...';
	@override String get startingInstaller => 'กำลังเปิดตัวติดตั้ง Android...';
	@override String savedToDownloads({required Object path}) => 'บันทึกไปยัง ${path} แล้ว';
	@override String get installPermissionNeeded => 'อนุญาตให้ TrackUp ติดตั้งอัปเดตในการตั้งค่า Android จากนั้นแตะอัปเดตทันทีอีกครั้ง';
	@override String get openSettings => 'เปิดการตั้งค่า';
	@override String get skipVersion => 'ข้ามเวอร์ชันนี้';
	@override String get viewOnGithub => 'ดูบน GitHub';
	@override String get cancelDownload => 'ยกเลิก';
	@override String downloadFailed({required Object error}) => 'อัปเดตไม่สำเร็จ: ${error}';
}

// Path: alarm
class _Translations$alarm$th extends Translations$alarm$en {
	_Translations$alarm$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get title => 'นาฬิกาปลุกความสำคัญสูง';
	@override String get subtitleDefault => 'แจ้งเตือนแบบนาฬิกาปลุก (เคารพช่วงเวลาเงียบ)';
	@override String get subtitlePrice => 'ปลุกเมื่อราคาเปลี่ยนแปลง (เคารพช่วงเวลาเงียบ)';
	@override String get subtitleVisual => 'ปลุกเมื่อมีการเปลี่ยนแปลงภาพชัดเจน (เคารพช่วงเวลาเงียบ)';
	@override String get badge => 'ปลุก';
	@override String get permissionSnackBar => 'อนุญาต "นาฬิกาปลุกและการเตือนความจำ" สำหรับ TrackUp เพื่อให้ปลุกได้อย่างแม่นยำ';
}

// Path: visual
class _Translations$visual$th extends Translations$visual$en {
	_Translations$visual$th._(TranslationsTh root) : this._root = root, super.internal(root);

	final TranslationsTh _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'เลือกราคา';
	@override String get trackVisual => 'ติดตามภาพ';
	@override String get badge => 'ภาพ';
	@override String get visualWatch => 'ติดตามภาพหน้าเว็บ';
	@override String get fullView => 'เต็มหน้าจอ';
	@override String get cropRegion => 'ครอบตัดพื้นที่';
	@override String get cropHint => 'ลากกรอบหรือมุมเพื่อเลือกพื้นที่ที่ต้องการติดตาม';
	@override String get scrollHint => 'เลื่อนไปยังส่วนที่ต้องการแล้วจับภาพ';
	@override String get capturing => 'กำลังจับภาพ...';
	@override String get captureAndTrack => 'จับภาพและติดตาม';
	@override String get captureFailed => 'ไม่สามารถจับภาพหน้าจอได้ กรุณาลองใหม่';
	@override String get confirmTitle => 'ติดตามการเปลี่ยนแปลงของภาพ';
	@override String get watchName => 'ชื่อรายการ';
	@override String alertThresholdTitle({required Object percent}) => 'เกณฑ์แจ้งเตือน: ภาพเปลี่ยน ${percent}%';
	@override String alertThresholdSubtitle({required Object percent}) => 'แจ้งเตือนเมื่อพื้นที่เปลี่ยนแปลงอย่างน้อย ${percent}%';
	@override String get thresholdLabel => 'เกณฑ์การเปลี่ยนแปลงภาพ';
	@override String get updateBaseline => 'อัปเดตภาพตั้งต้น';
	@override String get saveVisualWatch => 'บันทึกการติดตามภาพ';
	@override String get recaptureArea => 'จับภาพหน้า / พื้นที่ใหม่';
	@override String get recaptureShort => 'จับภาพใหม่';
	@override String get baseline => 'ตั้งต้น';
	@override String changedStatus({required Object percent}) => 'เปลี่ยนแปลง · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'ไม่เปลี่ยนแปลง · ${percent}%';
	@override String get modeLabel => 'โหมด';
	@override String get lastDiffLabel => 'ความต่างล่าสุด';
	@override String get thresholdMetric => 'เกณฑ์';
	@override String get statusLabel => 'สถานะ';
	@override String get statusChanged => 'เปลี่ยนแปลง';
	@override String get statusUnchanged => 'ไม่เปลี่ยนแปลง';
	@override String get diffTab => 'เทียบความต่าง';
	@override String get comparisonTitle => 'เปรียบเทียบภาพ';
	@override String get viewOriginal => 'ต้นฉบับ';
	@override String get viewLatest => 'ล่าสุด';
	@override String get viewBefore => 'ก่อนหน้า';
	@override String get viewDiff => 'ความต่าง';
	@override String get noScreenshotYet => 'ยังไม่มีภาพหน้าจอ';
	@override String get noVisualChangeYet => 'ยังไม่มีการเปลี่ยนแปลงของภาพ';
	@override String get setAsBaseline => 'ตั้งเป็นภาพตั้งต้น';
	@override String get baselineUpdated => 'อัปเดตภาพตั้งต้นแล้ว';
	@override String get logChanged => 'พบการเปลี่ยนแปลงของภาพ';
	@override String get logNoChangeSingle => 'ไม่มีการเปลี่ยนแปลงของภาพ';
	@override String logNoChangeMany({required Object count}) => 'ไม่มีการเปลี่ยนแปลง · ${count} ครั้ง';
	@override String get notifBadge => 'ภาพ';
	@override String notifDetail({required Object percent}) => 'ภาพเปลี่ยน (+${percent}%)';
}

/// The flat map containing all translations for locale <th>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTh {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'ยกเลิก',
			'common.save' => 'บันทึก',
			'common.continueLabel' => 'ดำเนินการต่อ',
			'common.close' => 'ปิด',
			'common.search' => 'ค้นหา',
			'common.clear' => 'ล้าง',
			'common.done' => 'เสร็จสิ้น',
			'common.reset' => 'รีเซ็ต',
			'common.paste' => 'วาง',
			'languagePicker.title' => 'เลือกภาษา',
			'languagePicker.searchHint' => 'ค้นหาภาษาหรือภูมิภาค...',
			'languagePicker.defaultBadge' => 'ค่าเริ่มต้น',
			'onboarding.skip' => 'ข้าม',
			'onboarding.next' => 'ถัดไป',
			'onboarding.getStarted' => 'เริ่มต้นใช้งาน',
			'onboarding.languageTitle' => 'เลือกภาษาของคุณ',
			'onboarding.languageBody' => 'เลือกภาษาที่ต้องการสำหรับ TrackUp ค่าเริ่มต้นคือภาษาอังกฤษ และสามารถเปลี่ยนได้ทุกเมื่อในการตั้งค่า',
			'onboarding.chooseLanguage' => 'เปลี่ยนภาษา',
			'onboarding.privateTitle' => 'เป็นส่วนตัวตั้งแต่แรก',
			'onboarding.privateBody' => 'การดึงราคา การตรวจจับความผิดปกติ และประวัติราคาทั้งหมดอยู่บนอุปกรณ์ของคุณเท่านั้น — ไม่มีบัญชีหรือเซิร์ฟเวอร์ภายนอก',
			'onboarding.pickerTitle' => 'แตะราคาใดก็ได้ในทุกร้านค้า',
			'onboarding.pickerBody' => 'เปิดร้านค้าใน TrackUp ได้โดยตรง ปิดป๊อปอัปคุกกี้อัตโนมัติ และแตะราคาที่ต้องการติดตามได้เลย',
			'onboarding.chartsTitle' => 'กราฟอัจฉริยะและการป้องกัน',
			'onboarding.chartsBody' => 'ดูแนวโน้มราคา 365 วันและราคาเป้าหมาย โดยการลดราคาที่น่าสงสัยจะถูกตรวจสอบอัตโนมัติก่อนแจ้งเตือน',
			'onboarding.alertsTitle' => 'แจ้งเตือนทันทีพร้อมชั่วโมงเงียบ',
			'onboarding.alertsBody' => 'รับการแจ้งเตือนทันทีเมื่อราคาลดลง ถึงเป้าหมาย หรือมีสินค้ากลับเข้าสต็อก พร้อมตั้งค่าชั่วโมงเงียบ',
			'onboarding.openSourceTitle' => 'โอเพ่นซอร์ส 100% และไม่จำกัด',
			'onboarding.openSourceBody' => 'ไม่มีค่าสมัคร ไม่มีโฆษณา และไม่จำกัดจำนวนสินค้า ทุกฟีเจอร์ใน TrackUp ใช้งานได้ฟรีทั้งหมด',
			'onboarding.notificationsTitle' => 'อนุญาตการแจ้งเตือนราคาลดลง',
			'onboarding.notificationsBody' => 'เปิดการแจ้งเตือนเพื่อให้ TrackUp แจ้งคุณทันทีเมื่อสินค้าลดราคา ถึงเป้าหมาย หรือกลับมามีสินค้า',
			'onboarding.allowNotifications' => 'อนุญาตการแจ้งเตือน',
			'onboarding.notificationsEnabled' => 'เปิดการแจ้งเตือนแล้ว',
			'onboarding.batteryTitle' => 'ตรวจสอบเบื้องหลังแบบไม่จำกัด',
			'onboarding.batteryBody' => 'ตั้งค่า TrackUp เป็น «ไม่มีข้อจำกัด» ในการเพิ่มประสิทธิภาพแบตเตอรี่ Android เพื่อให้ตรวจสอบราคาได้ต่อเนื่อง',
			'onboarding.openBatterySettings' => 'เปิดการตั้งค่าแบตเตอรี่',
			'onboarding.batteryUnrestricted' => 'แบตเตอรี่ไม่มีข้อจำกัดแล้ว',
			'home.title' => 'TrackUp',
			'home.folderView' => 'มุมมองโฟลเดอร์',
			'home.listView' => 'มุมมองรายการ',
			'home.sortWatchlist' => 'เรียงลำดับ',
			'home.notifications' => 'การแจ้งเตือน',
			'home.settings' => 'การตั้งค่า',
			'home.search' => 'ค้นหา',
			'home.clearSelection' => 'ล้างที่เลือก',
			'home.backToFolders' => 'กลับไปโฟลเดอร์',
			'home.selectAll' => 'เลือกทั้งหมด',
			'home.pauseSelected' => 'หยุดชั่วคราวที่เลือก',
			'home.resumeSelected' => 'ทำต่อที่เลือก',
			'home.deleteSelected' => 'ลบที่เลือก',
			'home.totalSaved' => 'ประหยัดรวม',
			'home.checkAll' => 'ตรวจสอบทั้งหมด',
			'home.tracked' => 'กำลังติดตาม',
			'home.priceDrops' => 'ราคาลดลง',
			'home.lastCheck' => 'ตรวจล่าสุด',
			'home.filterAll' => 'ทั้งหมด',
			'home.filterActive' => 'ใช้งานอยู่',
			'home.filterPriceDropped' => 'ราคาลดลง',
			'home.filterTargetHit' => 'ถึงเป้าหมาย',
			'home.filterErrors' => 'ข้อผิดพลาด',
			'home.filterPaused' => 'หยุดชั่วคราว',
			'home.trackProduct' => 'ติดตามสินค้า',
			'home.trackFirstProduct' => 'ติดตามสินค้าชิ้นแรก',
			'home.resetFilters' => 'รีเซ็ตตัวกรอง',
			'home.emptyTitle' => 'รายการติดตามของคุณพร้อมแล้ว',
			'home.emptyBody' => 'เพิ่มลิงก์ร้านค้าแล้วแตะราคาบนหน้าเว็บเพื่อเริ่มติดตามราคาอย่างเป็นส่วนตัวบนอุปกรณ์ของคุณ',
			'home.noMatchTitle' => 'ไม่พบรายการที่ตรงกัน',
			'home.noMatchBody' => 'ลองเปลี่ยนตัวกรองหรือล้างรายการที่เลือก',
			'home.checking' => 'กำลังตรวจ...',
			'trackSheet.title' => 'ติดตามสินค้า',
			'trackSheet.subtitle' => 'ป้อนหรือวางลิงก์สินค้าจากร้านค้าใดก็ได้เพื่อเปิดหน้าเว็บและเลือกราคา',
			'trackSheet.urlLabel' => 'URL สินค้า',
			'trackSheet.pasteFromClipboard' => 'วางจากคลิปบอร์ด',
			'trackSheet.continueLabel' => 'ดำเนินการต่อ',
			'trackSheet.clearUrl' => 'ล้าง URL',
			'trackSheet.invalidUrl' => 'กรุณาใส่ URL http:// หรือ https:// ที่ถูกต้อง',
			'trackSheet.emptyClipboard' => 'ไม่พบลิงก์ในคลิปบอร์ด',
			'settings.title' => 'การตั้งค่า',
			'settings.appearance' => 'รูปลักษณ์',
			'settings.theme' => 'ธีม',
			'settings.themeSystem' => 'ตามระบบ',
			'settings.themeLight' => 'สว่าง',
			'settings.themeDark' => 'มืด',
			'settings.dynamicColors' => 'สีไดนามิก',
			'settings.dynamicColorsSubtitle' => 'ปรับสีให้เข้ากับวอลเปเปอร์เมื่อรองรับ',
			'settings.accentTone' => 'สีเน้น',
			'settings.language' => 'ภาษา',
			'settings.displaySize' => 'ขนาดการแสดงผล (DPI)',
			'settings.displaySizeSubtitle' => 'ปรับขนาดอินเทอร์เฟซของทั้งแอป',
			'settings.trackingNotifications' => 'การติดตามและการแจ้งเตือน',
			'settings.checkInterval' => 'ความถี่ในการตรวจ',
			'settings.defaultCurrency' => 'สกุลเงินเริ่มต้น',
			'settings.lastBackgroundSweep' => 'การตรวจเบื้องหลังล่าสุด',
			'settings.noSweepYet' => 'ยังไม่มีประวัติการตรวจเบื้องหลัง',
			'settings.headsUpPriceRises' => 'แจ้งเตือนป๊อปอัปเมื่อราคาขึ้น',
			'settings.headsUpSubtitle' => 'แสดงแบนเนอร์แจ้งเตือนสำคัญ',
			'settings.desktopWebView' => 'มุมมองเดสก์ท็อปเริ่มต้น',
			'settings.desktopWebViewSubtitle' => 'ใช้ Chrome user-agent ของเดสก์ท็อป',
			'settings.adBlocker' => 'ตัวบล็อกโฆษณา',
			'settings.quietHours' => 'ชั่วโมงเงียบ',
			'settings.organizationApp' => 'การจัดระเบียบและแอป',
			'settings.manageTags' => 'จัดการแท็ก',
			'settings.backupRestore' => 'สำรองและกู้คืนข้อมูล',
			'settings.recentlyDeleted' => 'ที่เพิ่งลบ',
			'settings.permissions' => 'สิทธิ์การใช้งาน',
			'settings.aboutTrackUp' => 'เกี่ยวกับ TrackUp',
			'settings.autoCheckUpdates' => 'ตรวจสอบอัปเดตอัตโนมัติ',
			'settings.autoCheckUpdatesSubtitle' => 'ตรวจสอบ GitHub Releases เมื่อเปิดแอป',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'ปิดเสียงการแจ้งเตือนทั้งหมดตั้งแต่ ${start} ถึง ${end}',
			'settings.quietHoursSheetDesc' => 'ปิดเสียงการแจ้งเตือนและการปลุกความสำคัญสูงทั้งหมดในช่วงเวลานี้',
			'settings.quietHoursStart' => 'เวลาเริ่มต้น',
			'settings.quietHoursEnd' => 'เวลาสิ้นสุด',
			'settings.saveQuietHours' => 'บันทึกช่วงเวลาเงียบ',
			'settings.quietHoursAllowAlarms' => 'อนุญาตนาฬิกาปลุกความสำคัญสูง',
			'settings.quietHoursAllowAlarmsSubtitle' => 'ยังคงส่งเสียงปลุกเต็มหน้าจอในช่วงเวลาเงียบ',
			'permissions.title' => 'สิทธิ์การใช้งาน',
			'permissions.refreshStatus' => 'รีเฟรชสถานะ',
			'permissions.priceDropNotifications' => 'การแจ้งเตือนราคาลดลง',
			'permissions.priceDropNotificationsDesc' => 'อนุญาตให้ TrackUp แสดงแจ้งเตือนเมื่อราคาลดลงหรือถึงเป้าหมาย',
			'permissions.enableNotifications' => 'เปิดการแจ้งเตือน',
			'permissions.granted' => 'อนุญาตแล้ว',
			'permissions.unrestrictedBackgroundChecks' => 'การตรวจเบื้องหลังแบบไม่จำกัด',
			'permissions.unrestrictedBackgroundChecksDesc' => 'เปิดการตั้งค่าแบตเตอรี่ Android เพื่อตั้ง TrackUp เป็นไม่มีข้อจำกัด',
			'permissions.openBatterySettings' => 'เปิดการตั้งค่าแบตเตอรี่',
			'permissions.unrestricted' => 'ไม่มีข้อจำกัด',
			'permissions.lastBackgroundSweep' => 'การตรวจเบื้องหลังล่าสุด',
			'permissions.openSystemSettings' => 'เปิดการตั้งค่าระบบ',
			'permissions.alarmsReminders' => 'นาฬิกาปลุกและการแจ้งเตือน',
			'permissions.alarmsRemindersDesc' => 'อนุญาตให้รายการสำคัญแจ้งเตือนแบบนาฬิกาปลุกทันที (เคารพช่วงเวลาเงียบ)',
			'permissions.allowed' => 'อนุญาตแล้ว',
			'permissions.openAlarmSettings' => 'เปิดการตั้งค่าน้ำเสียงปลุก',
			'permissions.fullScreenAlarms' => 'การแจ้งเตือนแบบเต็มหน้าจอ',
			'permissions.fullScreenAlarmsDesc' => 'อนุญาตให้การแจ้งเตือนสำคัญแสดงแบบเต็มหน้าจอบนหน้าจอล็อกและทับแอปอื่นที่เปิดอยู่',
			'permissions.openFullScreenAlarmSettings' => 'เปิดการตั้งค่าเต็มหน้าจอ',
			'about.title' => 'เกี่ยวกับ TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'แอปติดตามราคาแบบโอเพ่นซอร์สและเป็นส่วนตัว ทำงานบนเครื่องของคุณ 100% ไม่มีบัญชี ไม่มีโฆษณา และไม่เก็บข้อมูล',
			'about.builtBy' => 'พัฒนาโดย Burhanuddin Bohra',
			'about.version' => 'เวอร์ชัน',
			'about.diagnosticsDebug' => 'เครื่องมือวินิจฉัยและดีบัก',
			'about.sourceCode' => 'ซอร์สโค้ด',
			'about.releasesUpdates' => 'เวอร์ชันและการอัปเดต',
			'about.releasesSubtitle' => 'ดู APK ล่าสุดได้ใน GitHub Releases',
			'about.reportBug' => 'แจ้งปัญหาหรือแนะนำฟีเจอร์',
			'about.reportBugSubtitle' => 'เปิด issue บน GitHub',
			'about.license' => 'สัญญาอนุญาต',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'สัญญาอนุญาตโอเพ่นซอร์ส',
			'about.openSourceLicensesSubtitle' => 'ดูรายละเอียดแพ็กเกจภายนอก',
			'about.openLinkError' => 'ไม่สามารถเปิดลิงก์ในเบราว์เซอร์ได้',
			'about.checkForUpdates' => 'ตรวจสอบการอัปเดต',
			'about.checkingForUpdates' => 'กำลังตรวจสอบ GitHub Releases...',
			'about.upToDate' => 'คุณใช้เวอร์ชันล่าสุดอยู่แล้ว',
			'about.updateCheckFailed' => 'ไม่สามารถตรวจสอบการอัปเดตได้ในขณะนี้',
			'productDetails.current' => 'ปัจจุบัน',
			'productDetails.target' => 'เป้าหมาย',
			'productDetails.notSet' => 'ยังไม่ตั้งค่า',
			'productDetails.lowest' => ({required Object range}) => 'ต่ำสุด (${range})',
			'productDetails.highest' => ({required Object range}) => 'สูงสุด (${range})',
			'productDetails.priceHistory' => 'ประวัติราคา',
			'productDetails.watchLog' => 'บันทึกการตรวจ',
			'productDetails.checkNow' => 'ตรวจตอนนี้',
			'productDetails.clearLog' => 'ล้างบันทึก',
			'productDetails.watchLogCleared' => 'ล้างบันทึกการตรวจแล้ว',
			'update.title' => 'มีอัปเดตใหม่',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'มีอะไรใหม่',
			'update.noReleaseNotes' => 'แก้ไขข้อบกพร่องและปรับปรุงประสิทธิภาพ',
			'update.updateNow' => 'อัปเดตทันที',
			'update.downloadApk' => 'ดาวน์โหลด APK',
			'update.downloading' => ({required Object percent}) => 'กำลังดาวน์โหลด APK... ${percent}%',
			'update.verifyingSha256' => 'กำลังตรวจสอบค่า SHA-256...',
			'update.startingInstaller' => 'กำลังเปิดตัวติดตั้ง Android...',
			'update.savedToDownloads' => ({required Object path}) => 'บันทึกไปยัง ${path} แล้ว',
			'update.installPermissionNeeded' => 'อนุญาตให้ TrackUp ติดตั้งอัปเดตในการตั้งค่า Android จากนั้นแตะอัปเดตทันทีอีกครั้ง',
			'update.openSettings' => 'เปิดการตั้งค่า',
			'update.skipVersion' => 'ข้ามเวอร์ชันนี้',
			'update.viewOnGithub' => 'ดูบน GitHub',
			'update.cancelDownload' => 'ยกเลิก',
			'update.downloadFailed' => ({required Object error}) => 'อัปเดตไม่สำเร็จ: ${error}',
			'alarm.title' => 'นาฬิกาปลุกความสำคัญสูง',
			'alarm.subtitleDefault' => 'แจ้งเตือนแบบนาฬิกาปลุก (เคารพช่วงเวลาเงียบ)',
			'alarm.subtitlePrice' => 'ปลุกเมื่อราคาเปลี่ยนแปลง (เคารพช่วงเวลาเงียบ)',
			'alarm.subtitleVisual' => 'ปลุกเมื่อมีการเปลี่ยนแปลงภาพชัดเจน (เคารพช่วงเวลาเงียบ)',
			'alarm.badge' => 'ปลุก',
			'alarm.permissionSnackBar' => 'อนุญาต "นาฬิกาปลุกและการเตือนความจำ" สำหรับ TrackUp เพื่อให้ปลุกได้อย่างแม่นยำ',
			'visual.pickPrice' => 'เลือกราคา',
			'visual.trackVisual' => 'ติดตามภาพ',
			'visual.badge' => 'ภาพ',
			'visual.visualWatch' => 'ติดตามภาพหน้าเว็บ',
			'visual.fullView' => 'เต็มหน้าจอ',
			'visual.cropRegion' => 'ครอบตัดพื้นที่',
			'visual.cropHint' => 'ลากกรอบหรือมุมเพื่อเลือกพื้นที่ที่ต้องการติดตาม',
			'visual.scrollHint' => 'เลื่อนไปยังส่วนที่ต้องการแล้วจับภาพ',
			'visual.capturing' => 'กำลังจับภาพ...',
			'visual.captureAndTrack' => 'จับภาพและติดตาม',
			'visual.captureFailed' => 'ไม่สามารถจับภาพหน้าจอได้ กรุณาลองใหม่',
			'visual.confirmTitle' => 'ติดตามการเปลี่ยนแปลงของภาพ',
			'visual.watchName' => 'ชื่อรายการ',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'เกณฑ์แจ้งเตือน: ภาพเปลี่ยน ${percent}%',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'แจ้งเตือนเมื่อพื้นที่เปลี่ยนแปลงอย่างน้อย ${percent}%',
			'visual.thresholdLabel' => 'เกณฑ์การเปลี่ยนแปลงภาพ',
			'visual.updateBaseline' => 'อัปเดตภาพตั้งต้น',
			'visual.saveVisualWatch' => 'บันทึกการติดตามภาพ',
			'visual.recaptureArea' => 'จับภาพหน้า / พื้นที่ใหม่',
			'visual.recaptureShort' => 'จับภาพใหม่',
			'visual.baseline' => 'ตั้งต้น',
			'visual.changedStatus' => ({required Object percent}) => 'เปลี่ยนแปลง · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'ไม่เปลี่ยนแปลง · ${percent}%',
			'visual.modeLabel' => 'โหมด',
			'visual.lastDiffLabel' => 'ความต่างล่าสุด',
			'visual.thresholdMetric' => 'เกณฑ์',
			'visual.statusLabel' => 'สถานะ',
			'visual.statusChanged' => 'เปลี่ยนแปลง',
			'visual.statusUnchanged' => 'ไม่เปลี่ยนแปลง',
			'visual.diffTab' => 'เทียบความต่าง',
			'visual.comparisonTitle' => 'เปรียบเทียบภาพ',
			'visual.viewOriginal' => 'ต้นฉบับ',
			'visual.viewLatest' => 'ล่าสุด',
			'visual.viewBefore' => 'ก่อนหน้า',
			'visual.viewDiff' => 'ความต่าง',
			'visual.noScreenshotYet' => 'ยังไม่มีภาพหน้าจอ',
			'visual.noVisualChangeYet' => 'ยังไม่มีการเปลี่ยนแปลงของภาพ',
			'visual.setAsBaseline' => 'ตั้งเป็นภาพตั้งต้น',
			'visual.baselineUpdated' => 'อัปเดตภาพตั้งต้นแล้ว',
			'visual.logChanged' => 'พบการเปลี่ยนแปลงของภาพ',
			'visual.logNoChangeSingle' => 'ไม่มีการเปลี่ยนแปลงของภาพ',
			'visual.logNoChangeMany' => ({required Object count}) => 'ไม่มีการเปลี่ยนแปลง · ${count} ครั้ง',
			'visual.notifBadge' => 'ภาพ',
			'visual.notifDetail' => ({required Object percent}) => 'ภาพเปลี่ยน (+${percent}%)',
			_ => null,
		};
	}
}
