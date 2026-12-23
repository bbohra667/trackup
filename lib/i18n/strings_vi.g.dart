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
class TranslationsVi extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsVi({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.vi,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <vi>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsVi _root = this; // ignore: unused_field

	@override 
	TranslationsVi $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsVi(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$vi common = _Translations$common$vi._(_root);
	@override late final _Translations$languagePicker$vi languagePicker = _Translations$languagePicker$vi._(_root);
	@override late final _Translations$onboarding$vi onboarding = _Translations$onboarding$vi._(_root);
	@override late final _Translations$home$vi home = _Translations$home$vi._(_root);
	@override late final _Translations$trackSheet$vi trackSheet = _Translations$trackSheet$vi._(_root);
	@override late final _Translations$settings$vi settings = _Translations$settings$vi._(_root);
	@override late final _Translations$permissions$vi permissions = _Translations$permissions$vi._(_root);
	@override late final _Translations$about$vi about = _Translations$about$vi._(_root);
	@override late final _Translations$productDetails$vi productDetails = _Translations$productDetails$vi._(_root);
	@override late final _Translations$update$vi update = _Translations$update$vi._(_root);
	@override late final _Translations$alarm$vi alarm = _Translations$alarm$vi._(_root);
	@override late final _Translations$visual$vi visual = _Translations$visual$vi._(_root);
}

// Path: common
class _Translations$common$vi extends Translations$common$en {
	_Translations$common$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Hủy';
	@override String get save => 'Lưu';
	@override String get continueLabel => 'Tiếp tục';
	@override String get close => 'Đóng';
	@override String get search => 'Tìm kiếm';
	@override String get clear => 'Xóa';
	@override String get done => 'Xong';
	@override String get reset => 'Đặt lại';
	@override String get paste => 'Dán';
}

// Path: languagePicker
class _Translations$languagePicker$vi extends Translations$languagePicker$en {
	_Translations$languagePicker$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Chọn Ngôn Ngữ';
	@override String get searchHint => 'Tìm ngôn ngữ hoặc quốc gia...';
	@override String get defaultBadge => 'Mặc định';
}

// Path: onboarding
class _Translations$onboarding$vi extends Translations$onboarding$en {
	_Translations$onboarding$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Bỏ qua';
	@override String get next => 'Tiếp theo';
	@override String get getStarted => 'Bắt đầu';
	@override String get languageTitle => 'Chọn Ngôn Ngữ Của Bạn';
	@override String get languageBody => 'Chọn ngôn ngữ bạn muốn dùng cho TrackUp. Tiếng Anh là mặc định và bạn có thể đổi bất cứ lúc nào trong Cài đặt.';
	@override String get chooseLanguage => 'Đổi ngôn ngữ';
	@override String get privateTitle => 'Riêng tư từ thiết kế';
	@override String get privateBody => 'Mọi dữ liệu giá, phát hiện bất thường và lịch sử giá chỉ lưu trên thiết bị của bạn — không tài khoản hay máy chủ ngoài.';
	@override String get pickerTitle => 'Chạm vào bất kỳ giá nào';
	@override String get pickerBody => 'Duyệt web trực tiếp trong TrackUp, tự động đóng hộp thoại cookie và chạm vào giá để theo dõi ngay.';
	@override String get chartsTitle => 'Biểu đồ thông minh & bảo vệ';
	@override String get chartsBody => 'Xem xu hướng giá 365 ngày và giá mục tiêu, đồng thời các mức giảm bất thường được kiểm tra lại trước khi báo.';
	@override String get alertsTitle => 'Cảnh báo tức thì & giờ yên lặng';
	@override String get alertsBody => 'Nhận thông báo ngay khi giá giảm, chạm mục tiêu hoặc có hàng trở lại — hỗ trợ giờ yên lặng & thẻ chia sẻ.';
	@override String get openSourceTitle => '100% Mã nguồn mở & Không giới hạn';
	@override String get openSourceBody => 'Không gói trả phí, không quảng cáo và không giới hạn sản phẩm. Mọi tính năng của TrackUp đều miễn phí.';
	@override String get notificationsTitle => 'Cho phép thông báo giảm giá';
	@override String get notificationsBody => 'Bật thông báo để TrackUp báo ngay cho bạn khi giá sản phẩm giảm hoặc đạt mức mục tiêu.';
	@override String get allowNotifications => 'Cho phép thông báo';
	@override String get notificationsEnabled => 'Đã bật thông báo';
	@override String get batteryTitle => 'Kiểm tra nền không giới hạn';
	@override String get batteryBody => 'Đặt TrackUp ở chế độ Không hạn chế trong Tối ưu hóa pin Android để lịch kiểm tra giá chạy ổn định.';
	@override String get openBatterySettings => 'Mở cài đặt pin';
	@override String get batteryUnrestricted => 'Pin không hạn chế';
}

// Path: home
class _Translations$home$vi extends Translations$home$en {
	_Translations$home$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Xem thư mục';
	@override String get listView => 'Xem danh sách';
	@override String get sortWatchlist => 'Sắp xếp danh sách';
	@override String get notifications => 'Thông báo';
	@override String get settings => 'Cài đặt';
	@override String get search => 'Tìm kiếm';
	@override String get clearSelection => 'Bỏ chọn';
	@override String get backToFolders => 'Quay lại thư mục';
	@override String get selectAll => 'Chọn tất cả';
	@override String get pauseSelected => 'Tạm dừng mục chọn';
	@override String get resumeSelected => 'Tiếp tục mục chọn';
	@override String get deleteSelected => 'Xóa mục chọn';
	@override String get totalSaved => 'Tổng tiết kiệm';
	@override String get checkAll => 'Kiểm tra tất cả';
	@override String get tracked => 'Đang theo dõi';
	@override String get priceDrops => 'Giảm giá';
	@override String get lastCheck => 'Lần cuối';
	@override String get filterAll => 'Tất cả';
	@override String get filterActive => 'Đang chạy';
	@override String get filterPriceDropped => 'Đã giảm giá';
	@override String get filterTargetHit => 'Đạt mục tiêu';
	@override String get filterErrors => 'Lỗi';
	@override String get filterPaused => 'Tạm dừng';
	@override String get trackProduct => 'Theo dõi sản phẩm';
	@override String get trackFirstProduct => 'Theo dõi sản phẩm đầu tiên';
	@override String get resetFilters => 'Đặt lại bộ lọc';
	@override String get emptyTitle => 'Danh sách theo dõi đã sẵn sàng';
	@override String get emptyBody => 'Thêm liên kết cửa hàng bất kỳ và chạm vào giá trên trang để bắt đầu theo dõi riêng tư ngay trên thiết bị.';
	@override String get noMatchTitle => 'Không có mục phù hợp';
	@override String get noMatchBody => 'Thử chuyển bộ lọc hoặc xóa lựa chọn hiện tại.';
	@override String get checking => 'Đang kiểm tra...';
}

// Path: trackSheet
class _Translations$trackSheet$vi extends Translations$trackSheet$en {
	_Translations$trackSheet$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Theo dõi sản phẩm';
	@override String get subtitle => 'Nhập hoặc dán liên kết sản phẩm để tải trang và chọn mức giá cần theo dõi.';
	@override String get urlLabel => 'URL sản phẩm';
	@override String get pasteFromClipboard => 'Dán từ khay nhớ tạm';
	@override String get continueLabel => 'Tiếp tục';
	@override String get clearUrl => 'Xóa URL';
	@override String get invalidUrl => 'Nhập URL http:// hoặc https:// hợp lệ';
	@override String get emptyClipboard => 'Khay nhớ tạm không có liên kết.';
}

// Path: settings
class _Translations$settings$vi extends Translations$settings$en {
	_Translations$settings$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cài đặt';
	@override String get appearance => 'Giao diện';
	@override String get theme => 'Chủ đề';
	@override String get themeSystem => 'Hệ thống';
	@override String get themeLight => 'Sáng';
	@override String get themeDark => 'Tối';
	@override String get dynamicColors => 'Màu động';
	@override String get dynamicColorsSubtitle => 'Đồng bộ theo bảng màu hình nền nếu hỗ trợ';
	@override String get accentTone => 'Màu nhấn';
	@override String get language => 'Ngôn ngữ';
	@override String get displaySize => 'Cỡ hiển thị (DPI)';
	@override String get displaySizeSubtitle => 'Thu phóng toàn bộ giao diện ứng dụng';
	@override String get trackingNotifications => 'Theo dõi & Thông báo';
	@override String get checkInterval => 'Chu kỳ kiểm tra';
	@override String get defaultCurrency => 'Tiền tệ mặc định';
	@override String get lastBackgroundSweep => 'Lần quét nền gần nhất';
	@override String get noSweepYet => 'Chưa có lần quét nền nào';
	@override String get headsUpPriceRises => 'Thông báo nổi khi tăng giá';
	@override String get headsUpSubtitle => 'Hiển thị biểu ngữ ưu tiên';
	@override String get desktopWebView => 'Mặc định WebView máy tính';
	@override String get desktopWebViewSubtitle => 'Dùng user-agent Chrome máy tính';
	@override String get adBlocker => 'Trình chặn quảng cáo';
	@override String get quietHours => 'Giờ yên lặng';
	@override String get organizationApp => 'Quản lý & Ứng dụng';
	@override String get manageTags => 'Quản lý thẻ';
	@override String get backupRestore => 'Sao lưu & Khôi phục';
	@override String get recentlyDeleted => 'Đã xóa gần đây';
	@override String get permissions => 'Quyền';
	@override String get aboutTrackUp => 'Giới thiệu TrackUp';
	@override String get autoCheckUpdates => 'Tự động kiểm tra cập nhật';
	@override String get autoCheckUpdatesSubtitle => 'Kiểm tra GitHub Releases khi mở ứng dụng';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Tắt tiếng mọi cảnh báo từ ${start} đến ${end}';
	@override String get quietHoursSheetDesc => 'Tắt tiếng mọi thông báo và báo thức ưu tiên cao trong khung giờ này.';
	@override String get quietHoursStart => 'Giờ bắt đầu';
	@override String get quietHoursEnd => 'Giờ kết thúc';
	@override String get saveQuietHours => 'Lưu giờ yên lặng';
	@override String get quietHoursAllowAlarms => 'Cho phép báo thức ưu tiên cao';
	@override String get quietHoursAllowAlarmsSubtitle => 'Vẫn đổ chuông báo thức toàn màn hình trong Giờ yên lặng';
}

// Path: permissions
class _Translations$permissions$vi extends Translations$permissions$en {
	_Translations$permissions$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Quyền';
	@override String get refreshStatus => 'Làm mới trạng thái';
	@override String get priceDropNotifications => 'Thông báo giảm giá';
	@override String get priceDropNotificationsDesc => 'Cho phép TrackUp hiển thị thông báo nổi khi giá giảm hoặc đạt mục tiêu.';
	@override String get enableNotifications => 'Bật thông báo';
	@override String get granted => 'Đã cấp';
	@override String get unrestrictedBackgroundChecks => 'Kiểm tra nền không giới hạn';
	@override String get unrestrictedBackgroundChecksDesc => 'Mở Tối ưu hóa pin Android để đặt TrackUp sang Không hạn chế.';
	@override String get openBatterySettings => 'Mở cài đặt pin';
	@override String get unrestricted => 'Không hạn chế';
	@override String get lastBackgroundSweep => 'Lần quét nền gần nhất';
	@override String get openSystemSettings => 'Mở cài đặt hệ thống';
	@override String get alarmsReminders => 'Báo thức & Lời nhắc';
	@override String get alarmsRemindersDesc => 'Cho phép mục ưu tiên cao phát báo thức ngay lập tức (tuân thủ Giờ yên lặng).';
	@override String get allowed => 'Đã cho phép';
	@override String get openAlarmSettings => 'Mở cài đặt báo thức';
	@override String get fullScreenAlarms => 'Báo thức toàn màn hình';
	@override String get fullScreenAlarmsDesc => 'Cho phép báo thức ưu tiên cao hiển thị toàn màn hình trên màn hình khóa và đè lên ứng dụng khác.';
	@override String get openFullScreenAlarmSettings => 'Mở cài đặt toàn màn hình';
}

// Path: about
class _Translations$about$vi extends Translations$about$en {
	_Translations$about$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Giới thiệu TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Trình theo dõi giá mã nguồn mở, riêng tư chạy 100% trên thiết bị của bạn. Không tài khoản, quảng cáo hay thu thập dữ liệu.';
	@override String get builtBy => 'Phát triển bởi Burhanuddin Bohra';
	@override String get version => 'Phiên bản';
	@override String get diagnosticsDebug => 'Chẩn đoán & Công cụ gỡ lỗi';
	@override String get sourceCode => 'Mã nguồn';
	@override String get releasesUpdates => 'Bản phát hành & Cập nhật';
	@override String get releasesSubtitle => 'Xem các tệp APK mới trên GitHub Releases';
	@override String get reportBug => 'Báo lỗi hoặc đề xuất tính năng';
	@override String get reportBugSubtitle => 'Mở issue trên GitHub';
	@override String get license => 'Giấy phép';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'Giấy phép mã nguồn mở';
	@override String get openSourceLicensesSubtitle => 'Xem thông báo các gói bên thứ ba';
	@override String get openLinkError => 'Không thể mở liên kết trong trình duyệt.';
	@override String get checkForUpdates => 'Kiểm tra cập nhật';
	@override String get checkingForUpdates => 'Đang kiểm tra GitHub Releases...';
	@override String get upToDate => 'Bạn đang dùng phiên bản mới nhất.';
	@override String get updateCheckFailed => 'Hiện không thể kiểm tra cập nhật.';
}

// Path: productDetails
class _Translations$productDetails$vi extends Translations$productDetails$en {
	_Translations$productDetails$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get current => 'Hiện tại';
	@override String get target => 'Mục tiêu';
	@override String get notSet => 'Chưa đặt';
	@override String lowest({required Object range}) => 'Thấp nhất (${range})';
	@override String highest({required Object range}) => 'Cao nhất (${range})';
	@override String get priceHistory => 'Lịch sử giá';
	@override String get watchLog => 'Nhật ký theo dõi';
	@override String get checkNow => 'Kiểm tra ngay';
	@override String get clearLog => 'Xóa nhật ký';
	@override String get watchLogCleared => 'Đã xóa nhật ký theo dõi.';
}

// Path: update
class _Translations$update$vi extends Translations$update$en {
	_Translations$update$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Có bản cập nhật mới';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Điểm mới';
	@override String get noReleaseNotes => 'Sửa lỗi và cải thiện hiệu năng.';
	@override String get updateNow => 'Cập nhật ngay';
	@override String get downloadApk => 'Tải APK';
	@override String downloading({required Object percent}) => 'Đang tải APK... ${percent}%';
	@override String get verifyingSha256 => 'Đang xác minh mã SHA-256...';
	@override String get startingInstaller => 'Đang mở trình cài đặt Android...';
	@override String savedToDownloads({required Object path}) => 'Đã lưu vào ${path}';
	@override String get installPermissionNeeded => 'Cho phép TrackUp cài đặt bản cập nhật trong cài đặt Android, rồi chạm lại Cập nhật ngay.';
	@override String get openSettings => 'Mở cài đặt';
	@override String get skipVersion => 'Bỏ qua phiên bản này';
	@override String get viewOnGithub => 'Xem trên GitHub';
	@override String get cancelDownload => 'Hủy';
	@override String downloadFailed({required Object error}) => 'Cập nhật thất bại: ${error}';
}

// Path: alarm
class _Translations$alarm$vi extends Translations$alarm$en {
	_Translations$alarm$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get title => 'Báo thức ưu tiên cao';
	@override String get subtitleDefault => 'Phát cảnh báo dạng báo thức (tuân thủ Giờ yên lặng)';
	@override String get subtitlePrice => 'Báo thức khi giá thay đổi (tuân thủ Giờ yên lặng)';
	@override String get subtitleVisual => 'Báo thức khi thay đổi hình ảnh đáng kể (tuân thủ Giờ yên lặng)';
	@override String get badge => 'Báo thức';
	@override String get permissionSnackBar => 'Hãy cho phép "Báo thức và lời nhắc" cho TrackUp để báo thức hoạt động ổn định.';
}

// Path: visual
class _Translations$visual$vi extends Translations$visual$en {
	_Translations$visual$vi._(TranslationsVi root) : this._root = root, super.internal(root);

	final TranslationsVi _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Chọn giá';
	@override String get trackVisual => 'Theo dõi hình ảnh';
	@override String get badge => 'Hình ảnh';
	@override String get visualWatch => 'Theo dõi ảnh';
	@override String get fullView => 'Toàn màn hình';
	@override String get cropRegion => 'Cắt vùng chọn';
	@override String get cropHint => 'Kéo khung hoặc các góc để chọn vùng cần theo dõi.';
	@override String get scrollHint => 'Cuộn tới phần muốn theo dõi rồi chụp lại.';
	@override String get capturing => 'Đang chụp...';
	@override String get captureAndTrack => 'Chụp & theo dõi';
	@override String get captureFailed => 'Không thể chụp ảnh màn hình. Hãy thử lại.';
	@override String get confirmTitle => 'Theo dõi thay đổi hình ảnh';
	@override String get watchName => 'Tên theo dõi';
	@override String alertThresholdTitle({required Object percent}) => 'Ngưỡng báo: ${percent}% thay đổi';
	@override String alertThresholdSubtitle({required Object percent}) => 'Thông báo khi ít nhất ${percent}% vùng chọn thay đổi.';
	@override String get thresholdLabel => 'Ngưỡng thay đổi hình ảnh';
	@override String get updateBaseline => 'Cập nhật ảnh gốc';
	@override String get saveVisualWatch => 'Lưu theo dõi ảnh';
	@override String get recaptureArea => 'Chụp lại trang / vùng chọn';
	@override String get recaptureShort => 'Chụp lại';
	@override String get baseline => 'Ảnh gốc';
	@override String changedStatus({required Object percent}) => 'Đã đổi · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Không đổi · ${percent}%';
	@override String get modeLabel => 'Chế độ';
	@override String get lastDiffLabel => 'Chênh lệch';
	@override String get thresholdMetric => 'Ngưỡng';
	@override String get statusLabel => 'Trạng thái';
	@override String get statusChanged => 'Đã đổi';
	@override String get statusUnchanged => 'Không đổi';
	@override String get diffTab => 'So sánh ảnh';
	@override String get comparisonTitle => 'Đối chiếu hình ảnh';
	@override String get viewOriginal => 'Bản gốc';
	@override String get viewLatest => 'Mới nhất';
	@override String get viewBefore => 'Trước đó';
	@override String get viewDiff => 'Khác biệt';
	@override String get noScreenshotYet => 'Chưa có ảnh chụp nào.';
	@override String get noVisualChangeYet => 'Chưa ghi nhận thay đổi hình ảnh nào.';
	@override String get setAsBaseline => 'Đặt làm ảnh gốc';
	@override String get baselineUpdated => 'Đã cập nhật ảnh gốc.';
	@override String get logChanged => 'Phát hiện thay đổi hình ảnh';
	@override String get logNoChangeSingle => 'Không đổi hình ảnh';
	@override String logNoChangeMany({required Object count}) => 'Không đổi hình ảnh · ${count} lần kiểm tra';
	@override String get notifBadge => 'HÌNH ẢNH';
	@override String notifDetail({required Object percent}) => 'Thay đổi hình ảnh (+${percent}%)';
}

/// The flat map containing all translations for locale <vi>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsVi {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Hủy',
			'common.save' => 'Lưu',
			'common.continueLabel' => 'Tiếp tục',
			'common.close' => 'Đóng',
			'common.search' => 'Tìm kiếm',
			'common.clear' => 'Xóa',
			'common.done' => 'Xong',
			'common.reset' => 'Đặt lại',
			'common.paste' => 'Dán',
			'languagePicker.title' => 'Chọn Ngôn Ngữ',
			'languagePicker.searchHint' => 'Tìm ngôn ngữ hoặc quốc gia...',
			'languagePicker.defaultBadge' => 'Mặc định',
			'onboarding.skip' => 'Bỏ qua',
			'onboarding.next' => 'Tiếp theo',
			'onboarding.getStarted' => 'Bắt đầu',
			'onboarding.languageTitle' => 'Chọn Ngôn Ngữ Của Bạn',
			'onboarding.languageBody' => 'Chọn ngôn ngữ bạn muốn dùng cho TrackUp. Tiếng Anh là mặc định và bạn có thể đổi bất cứ lúc nào trong Cài đặt.',
			'onboarding.chooseLanguage' => 'Đổi ngôn ngữ',
			'onboarding.privateTitle' => 'Riêng tư từ thiết kế',
			'onboarding.privateBody' => 'Mọi dữ liệu giá, phát hiện bất thường và lịch sử giá chỉ lưu trên thiết bị của bạn — không tài khoản hay máy chủ ngoài.',
			'onboarding.pickerTitle' => 'Chạm vào bất kỳ giá nào',
			'onboarding.pickerBody' => 'Duyệt web trực tiếp trong TrackUp, tự động đóng hộp thoại cookie và chạm vào giá để theo dõi ngay.',
			'onboarding.chartsTitle' => 'Biểu đồ thông minh & bảo vệ',
			'onboarding.chartsBody' => 'Xem xu hướng giá 365 ngày và giá mục tiêu, đồng thời các mức giảm bất thường được kiểm tra lại trước khi báo.',
			'onboarding.alertsTitle' => 'Cảnh báo tức thì & giờ yên lặng',
			'onboarding.alertsBody' => 'Nhận thông báo ngay khi giá giảm, chạm mục tiêu hoặc có hàng trở lại — hỗ trợ giờ yên lặng & thẻ chia sẻ.',
			'onboarding.openSourceTitle' => '100% Mã nguồn mở & Không giới hạn',
			'onboarding.openSourceBody' => 'Không gói trả phí, không quảng cáo và không giới hạn sản phẩm. Mọi tính năng của TrackUp đều miễn phí.',
			'onboarding.notificationsTitle' => 'Cho phép thông báo giảm giá',
			'onboarding.notificationsBody' => 'Bật thông báo để TrackUp báo ngay cho bạn khi giá sản phẩm giảm hoặc đạt mức mục tiêu.',
			'onboarding.allowNotifications' => 'Cho phép thông báo',
			'onboarding.notificationsEnabled' => 'Đã bật thông báo',
			'onboarding.batteryTitle' => 'Kiểm tra nền không giới hạn',
			'onboarding.batteryBody' => 'Đặt TrackUp ở chế độ Không hạn chế trong Tối ưu hóa pin Android để lịch kiểm tra giá chạy ổn định.',
			'onboarding.openBatterySettings' => 'Mở cài đặt pin',
			'onboarding.batteryUnrestricted' => 'Pin không hạn chế',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Xem thư mục',
			'home.listView' => 'Xem danh sách',
			'home.sortWatchlist' => 'Sắp xếp danh sách',
			'home.notifications' => 'Thông báo',
			'home.settings' => 'Cài đặt',
			'home.search' => 'Tìm kiếm',
			'home.clearSelection' => 'Bỏ chọn',
			'home.backToFolders' => 'Quay lại thư mục',
			'home.selectAll' => 'Chọn tất cả',
			'home.pauseSelected' => 'Tạm dừng mục chọn',
			'home.resumeSelected' => 'Tiếp tục mục chọn',
			'home.deleteSelected' => 'Xóa mục chọn',
			'home.totalSaved' => 'Tổng tiết kiệm',
			'home.checkAll' => 'Kiểm tra tất cả',
			'home.tracked' => 'Đang theo dõi',
			'home.priceDrops' => 'Giảm giá',
			'home.lastCheck' => 'Lần cuối',
			'home.filterAll' => 'Tất cả',
			'home.filterActive' => 'Đang chạy',
			'home.filterPriceDropped' => 'Đã giảm giá',
			'home.filterTargetHit' => 'Đạt mục tiêu',
			'home.filterErrors' => 'Lỗi',
			'home.filterPaused' => 'Tạm dừng',
			'home.trackProduct' => 'Theo dõi sản phẩm',
			'home.trackFirstProduct' => 'Theo dõi sản phẩm đầu tiên',
			'home.resetFilters' => 'Đặt lại bộ lọc',
			'home.emptyTitle' => 'Danh sách theo dõi đã sẵn sàng',
			'home.emptyBody' => 'Thêm liên kết cửa hàng bất kỳ và chạm vào giá trên trang để bắt đầu theo dõi riêng tư ngay trên thiết bị.',
			'home.noMatchTitle' => 'Không có mục phù hợp',
			'home.noMatchBody' => 'Thử chuyển bộ lọc hoặc xóa lựa chọn hiện tại.',
			'home.checking' => 'Đang kiểm tra...',
			'trackSheet.title' => 'Theo dõi sản phẩm',
			'trackSheet.subtitle' => 'Nhập hoặc dán liên kết sản phẩm để tải trang và chọn mức giá cần theo dõi.',
			'trackSheet.urlLabel' => 'URL sản phẩm',
			'trackSheet.pasteFromClipboard' => 'Dán từ khay nhớ tạm',
			'trackSheet.continueLabel' => 'Tiếp tục',
			'trackSheet.clearUrl' => 'Xóa URL',
			'trackSheet.invalidUrl' => 'Nhập URL http:// hoặc https:// hợp lệ',
			'trackSheet.emptyClipboard' => 'Khay nhớ tạm không có liên kết.',
			'settings.title' => 'Cài đặt',
			'settings.appearance' => 'Giao diện',
			'settings.theme' => 'Chủ đề',
			'settings.themeSystem' => 'Hệ thống',
			'settings.themeLight' => 'Sáng',
			'settings.themeDark' => 'Tối',
			'settings.dynamicColors' => 'Màu động',
			'settings.dynamicColorsSubtitle' => 'Đồng bộ theo bảng màu hình nền nếu hỗ trợ',
			'settings.accentTone' => 'Màu nhấn',
			'settings.language' => 'Ngôn ngữ',
			'settings.displaySize' => 'Cỡ hiển thị (DPI)',
			'settings.displaySizeSubtitle' => 'Thu phóng toàn bộ giao diện ứng dụng',
			'settings.trackingNotifications' => 'Theo dõi & Thông báo',
			'settings.checkInterval' => 'Chu kỳ kiểm tra',
			'settings.defaultCurrency' => 'Tiền tệ mặc định',
			'settings.lastBackgroundSweep' => 'Lần quét nền gần nhất',
			'settings.noSweepYet' => 'Chưa có lần quét nền nào',
			'settings.headsUpPriceRises' => 'Thông báo nổi khi tăng giá',
			'settings.headsUpSubtitle' => 'Hiển thị biểu ngữ ưu tiên',
			'settings.desktopWebView' => 'Mặc định WebView máy tính',
			'settings.desktopWebViewSubtitle' => 'Dùng user-agent Chrome máy tính',
			'settings.adBlocker' => 'Trình chặn quảng cáo',
			'settings.quietHours' => 'Giờ yên lặng',
			'settings.organizationApp' => 'Quản lý & Ứng dụng',
			'settings.manageTags' => 'Quản lý thẻ',
			'settings.backupRestore' => 'Sao lưu & Khôi phục',
			'settings.recentlyDeleted' => 'Đã xóa gần đây',
			'settings.permissions' => 'Quyền',
			'settings.aboutTrackUp' => 'Giới thiệu TrackUp',
			'settings.autoCheckUpdates' => 'Tự động kiểm tra cập nhật',
			'settings.autoCheckUpdatesSubtitle' => 'Kiểm tra GitHub Releases khi mở ứng dụng',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Tắt tiếng mọi cảnh báo từ ${start} đến ${end}',
			'settings.quietHoursSheetDesc' => 'Tắt tiếng mọi thông báo và báo thức ưu tiên cao trong khung giờ này.',
			'settings.quietHoursStart' => 'Giờ bắt đầu',
			'settings.quietHoursEnd' => 'Giờ kết thúc',
			'settings.saveQuietHours' => 'Lưu giờ yên lặng',
			'settings.quietHoursAllowAlarms' => 'Cho phép báo thức ưu tiên cao',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Vẫn đổ chuông báo thức toàn màn hình trong Giờ yên lặng',
			'permissions.title' => 'Quyền',
			'permissions.refreshStatus' => 'Làm mới trạng thái',
			'permissions.priceDropNotifications' => 'Thông báo giảm giá',
			'permissions.priceDropNotificationsDesc' => 'Cho phép TrackUp hiển thị thông báo nổi khi giá giảm hoặc đạt mục tiêu.',
			'permissions.enableNotifications' => 'Bật thông báo',
			'permissions.granted' => 'Đã cấp',
			'permissions.unrestrictedBackgroundChecks' => 'Kiểm tra nền không giới hạn',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Mở Tối ưu hóa pin Android để đặt TrackUp sang Không hạn chế.',
			'permissions.openBatterySettings' => 'Mở cài đặt pin',
			'permissions.unrestricted' => 'Không hạn chế',
			'permissions.lastBackgroundSweep' => 'Lần quét nền gần nhất',
			'permissions.openSystemSettings' => 'Mở cài đặt hệ thống',
			'permissions.alarmsReminders' => 'Báo thức & Lời nhắc',
			'permissions.alarmsRemindersDesc' => 'Cho phép mục ưu tiên cao phát báo thức ngay lập tức (tuân thủ Giờ yên lặng).',
			'permissions.allowed' => 'Đã cho phép',
			'permissions.openAlarmSettings' => 'Mở cài đặt báo thức',
			'permissions.fullScreenAlarms' => 'Báo thức toàn màn hình',
			'permissions.fullScreenAlarmsDesc' => 'Cho phép báo thức ưu tiên cao hiển thị toàn màn hình trên màn hình khóa và đè lên ứng dụng khác.',
			'permissions.openFullScreenAlarmSettings' => 'Mở cài đặt toàn màn hình',
			'about.title' => 'Giới thiệu TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Trình theo dõi giá mã nguồn mở, riêng tư chạy 100% trên thiết bị của bạn. Không tài khoản, quảng cáo hay thu thập dữ liệu.',
			'about.builtBy' => 'Phát triển bởi Burhanuddin Bohra',
			'about.version' => 'Phiên bản',
			'about.diagnosticsDebug' => 'Chẩn đoán & Công cụ gỡ lỗi',
			'about.sourceCode' => 'Mã nguồn',
			'about.releasesUpdates' => 'Bản phát hành & Cập nhật',
			'about.releasesSubtitle' => 'Xem các tệp APK mới trên GitHub Releases',
			'about.reportBug' => 'Báo lỗi hoặc đề xuất tính năng',
			'about.reportBugSubtitle' => 'Mở issue trên GitHub',
			'about.license' => 'Giấy phép',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'Giấy phép mã nguồn mở',
			'about.openSourceLicensesSubtitle' => 'Xem thông báo các gói bên thứ ba',
			'about.openLinkError' => 'Không thể mở liên kết trong trình duyệt.',
			'about.checkForUpdates' => 'Kiểm tra cập nhật',
			'about.checkingForUpdates' => 'Đang kiểm tra GitHub Releases...',
			'about.upToDate' => 'Bạn đang dùng phiên bản mới nhất.',
			'about.updateCheckFailed' => 'Hiện không thể kiểm tra cập nhật.',
			'productDetails.current' => 'Hiện tại',
			'productDetails.target' => 'Mục tiêu',
			'productDetails.notSet' => 'Chưa đặt',
			'productDetails.lowest' => ({required Object range}) => 'Thấp nhất (${range})',
			'productDetails.highest' => ({required Object range}) => 'Cao nhất (${range})',
			'productDetails.priceHistory' => 'Lịch sử giá',
			'productDetails.watchLog' => 'Nhật ký theo dõi',
			'productDetails.checkNow' => 'Kiểm tra ngay',
			'productDetails.clearLog' => 'Xóa nhật ký',
			'productDetails.watchLogCleared' => 'Đã xóa nhật ký theo dõi.',
			'update.title' => 'Có bản cập nhật mới',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Điểm mới',
			'update.noReleaseNotes' => 'Sửa lỗi và cải thiện hiệu năng.',
			'update.updateNow' => 'Cập nhật ngay',
			'update.downloadApk' => 'Tải APK',
			'update.downloading' => ({required Object percent}) => 'Đang tải APK... ${percent}%',
			'update.verifyingSha256' => 'Đang xác minh mã SHA-256...',
			'update.startingInstaller' => 'Đang mở trình cài đặt Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Đã lưu vào ${path}',
			'update.installPermissionNeeded' => 'Cho phép TrackUp cài đặt bản cập nhật trong cài đặt Android, rồi chạm lại Cập nhật ngay.',
			'update.openSettings' => 'Mở cài đặt',
			'update.skipVersion' => 'Bỏ qua phiên bản này',
			'update.viewOnGithub' => 'Xem trên GitHub',
			'update.cancelDownload' => 'Hủy',
			'update.downloadFailed' => ({required Object error}) => 'Cập nhật thất bại: ${error}',
			'alarm.title' => 'Báo thức ưu tiên cao',
			'alarm.subtitleDefault' => 'Phát cảnh báo dạng báo thức (tuân thủ Giờ yên lặng)',
			'alarm.subtitlePrice' => 'Báo thức khi giá thay đổi (tuân thủ Giờ yên lặng)',
			'alarm.subtitleVisual' => 'Báo thức khi thay đổi hình ảnh đáng kể (tuân thủ Giờ yên lặng)',
			'alarm.badge' => 'Báo thức',
			'alarm.permissionSnackBar' => 'Hãy cho phép "Báo thức và lời nhắc" cho TrackUp để báo thức hoạt động ổn định.',
			'visual.pickPrice' => 'Chọn giá',
			'visual.trackVisual' => 'Theo dõi hình ảnh',
			'visual.badge' => 'Hình ảnh',
			'visual.visualWatch' => 'Theo dõi ảnh',
			'visual.fullView' => 'Toàn màn hình',
			'visual.cropRegion' => 'Cắt vùng chọn',
			'visual.cropHint' => 'Kéo khung hoặc các góc để chọn vùng cần theo dõi.',
			'visual.scrollHint' => 'Cuộn tới phần muốn theo dõi rồi chụp lại.',
			'visual.capturing' => 'Đang chụp...',
			'visual.captureAndTrack' => 'Chụp & theo dõi',
			'visual.captureFailed' => 'Không thể chụp ảnh màn hình. Hãy thử lại.',
			'visual.confirmTitle' => 'Theo dõi thay đổi hình ảnh',
			'visual.watchName' => 'Tên theo dõi',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Ngưỡng báo: ${percent}% thay đổi',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Thông báo khi ít nhất ${percent}% vùng chọn thay đổi.',
			'visual.thresholdLabel' => 'Ngưỡng thay đổi hình ảnh',
			'visual.updateBaseline' => 'Cập nhật ảnh gốc',
			'visual.saveVisualWatch' => 'Lưu theo dõi ảnh',
			'visual.recaptureArea' => 'Chụp lại trang / vùng chọn',
			'visual.recaptureShort' => 'Chụp lại',
			'visual.baseline' => 'Ảnh gốc',
			'visual.changedStatus' => ({required Object percent}) => 'Đã đổi · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Không đổi · ${percent}%',
			'visual.modeLabel' => 'Chế độ',
			'visual.lastDiffLabel' => 'Chênh lệch',
			'visual.thresholdMetric' => 'Ngưỡng',
			'visual.statusLabel' => 'Trạng thái',
			'visual.statusChanged' => 'Đã đổi',
			'visual.statusUnchanged' => 'Không đổi',
			'visual.diffTab' => 'So sánh ảnh',
			'visual.comparisonTitle' => 'Đối chiếu hình ảnh',
			'visual.viewOriginal' => 'Bản gốc',
			'visual.viewLatest' => 'Mới nhất',
			'visual.viewBefore' => 'Trước đó',
			'visual.viewDiff' => 'Khác biệt',
			'visual.noScreenshotYet' => 'Chưa có ảnh chụp nào.',
			'visual.noVisualChangeYet' => 'Chưa ghi nhận thay đổi hình ảnh nào.',
			'visual.setAsBaseline' => 'Đặt làm ảnh gốc',
			'visual.baselineUpdated' => 'Đã cập nhật ảnh gốc.',
			'visual.logChanged' => 'Phát hiện thay đổi hình ảnh',
			'visual.logNoChangeSingle' => 'Không đổi hình ảnh',
			'visual.logNoChangeMany' => ({required Object count}) => 'Không đổi hình ảnh · ${count} lần kiểm tra',
			'visual.notifBadge' => 'HÌNH ẢNH',
			'visual.notifDetail' => ({required Object percent}) => 'Thay đổi hình ảnh (+${percent}%)',
			_ => null,
		};
	}
}
