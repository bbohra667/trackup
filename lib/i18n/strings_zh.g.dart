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
class TranslationsZh extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsZh({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.zh,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsZh _root = this; // ignore: unused_field

	@override 
	TranslationsZh $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZh(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$zh common = _Translations$common$zh._(_root);
	@override late final _Translations$languagePicker$zh languagePicker = _Translations$languagePicker$zh._(_root);
	@override late final _Translations$onboarding$zh onboarding = _Translations$onboarding$zh._(_root);
	@override late final _Translations$home$zh home = _Translations$home$zh._(_root);
	@override late final _Translations$trackSheet$zh trackSheet = _Translations$trackSheet$zh._(_root);
	@override late final _Translations$settings$zh settings = _Translations$settings$zh._(_root);
	@override late final _Translations$permissions$zh permissions = _Translations$permissions$zh._(_root);
	@override late final _Translations$about$zh about = _Translations$about$zh._(_root);
	@override late final _Translations$productDetails$zh productDetails = _Translations$productDetails$zh._(_root);
	@override late final _Translations$update$zh update = _Translations$update$zh._(_root);
	@override late final _Translations$alarm$zh alarm = _Translations$alarm$zh._(_root);
	@override late final _Translations$visual$zh visual = _Translations$visual$zh._(_root);
}

// Path: common
class _Translations$common$zh extends Translations$common$en {
	_Translations$common$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get cancel => '取消';
	@override String get save => '保存';
	@override String get continueLabel => '继续';
	@override String get close => '关闭';
	@override String get search => '搜索';
	@override String get clear => '清除';
	@override String get done => '完成';
	@override String get reset => '重置';
	@override String get paste => '粘贴';
}

// Path: languagePicker
class _Translations$languagePicker$zh extends Translations$languagePicker$en {
	_Translations$languagePicker$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '选择语言';
	@override String get searchHint => '搜索语言或地区...';
	@override String get defaultBadge => '默认';
}

// Path: onboarding
class _Translations$onboarding$zh extends Translations$onboarding$en {
	_Translations$onboarding$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get skip => '跳过';
	@override String get next => '下一步';
	@override String get getStarted => '开始使用';
	@override String get languageTitle => '选择您的语言';
	@override String get languageBody => '为 TrackUp 选择首选语言。默认使用英语，您可随时在设置中更改。';
	@override String get chooseLanguage => '更改语言';
	@override String get privateTitle => '隐私优先设计';
	@override String get privateBody => '所有价格提取、异常检测与历史记录均严格保留在本地设备，无需账号或外部服务器。';
	@override String get pickerTitle => '在任意商店轻点选择价格';
	@override String get pickerBody => '直接在 TrackUp 内浏览商品页，自动关闭 Cookie 弹窗，轻点价格即可精准追踪。';
	@override String get chartsTitle => '智能图表与异常隔离保护';
	@override String get chartsBody => '查看 365 天价格趋势并设置目标价，异常降价会在提醒前自动复核。';
	@override String get alertsTitle => '即时降价提醒与勿扰时段';
	@override String get alertsBody => '降价、到达目标价或补货时立即收到通知，支持自定义勿扰时段与分享优惠卡片。';
	@override String get openSourceTitle => '100% 开源且无限制';
	@override String get openSourceBody => '无订阅、无付费墙、无广告、无数量限制。TrackUp 的全部功能面向所有人免费开放。';
	@override String get notificationsTitle => '允许价格变动通知';
	@override String get notificationsBody => '开启通知权限，在商品降价、达到目标价或重新有货时第一时间提醒您。';
	@override String get allowNotifications => '允许通知';
	@override String get notificationsEnabled => '通知已开启';
	@override String get batteryTitle => '无限制后台检测';
	@override String get batteryBody => '在 Android 电池优化中将 TrackUp 设为“无限制”，确保定时价格检测在后台稳定运行。';
	@override String get openBatterySettings => '打开电池设置';
	@override String get batteryUnrestricted => '电池已设为无限制';
}

// Path: home
class _Translations$home$zh extends Translations$home$en {
	_Translations$home$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => '文件夹视图';
	@override String get listView => '列表视图';
	@override String get sortWatchlist => '排序列表';
	@override String get notifications => '通知';
	@override String get settings => '设置';
	@override String get search => '搜索';
	@override String get clearSelection => '清除选择';
	@override String get backToFolders => '返回文件夹';
	@override String get selectAll => '全选';
	@override String get pauseSelected => '暂停所选';
	@override String get resumeSelected => '恢复所选';
	@override String get deleteSelected => '删除所选';
	@override String get totalSaved => '累计节省';
	@override String get checkAll => '全部检测';
	@override String get tracked => '追踪中';
	@override String get priceDrops => '已降价';
	@override String get lastCheck => '上次检测';
	@override String get filterAll => '全部';
	@override String get filterActive => '追踪中';
	@override String get filterPriceDropped => '已降价';
	@override String get filterTargetHit => '达到目标';
	@override String get filterErrors => '异常';
	@override String get filterPaused => '已暂停';
	@override String get trackProduct => '追踪商品';
	@override String get trackFirstProduct => '追踪首个商品';
	@override String get resetFilters => '重置筛选';
	@override String get emptyTitle => '监控列表已就绪';
	@override String get emptyBody => '添加任意商店链接并在页面中轻点价格，即可在本地开启私密价格监控。';
	@override String get noMatchTitle => '没有匹配项';
	@override String get noMatchBody => '请尝试切换筛选条件或清除当前选择。';
	@override String get checking => '检测中...';
}

// Path: trackSheet
class _Translations$trackSheet$zh extends Translations$trackSheet$en {
	_Translations$trackSheet$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '追踪商品';
	@override String get subtitle => '输入或粘贴任意商店商品链接，加载页面并点选价格。';
	@override String get urlLabel => '商品链接';
	@override String get pasteFromClipboard => '从剪贴板粘贴';
	@override String get continueLabel => '继续';
	@override String get clearUrl => '清除链接';
	@override String get invalidUrl => '请输入有效的 http:// 或 https:// 商品链接';
	@override String get emptyClipboard => '剪贴板中没有链接。';
}

// Path: settings
class _Translations$settings$zh extends Translations$settings$en {
	_Translations$settings$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '设置';
	@override String get appearance => '外观';
	@override String get theme => '主题';
	@override String get themeSystem => '跟随系统';
	@override String get themeLight => '浅色';
	@override String get themeDark => '深色';
	@override String get dynamicColors => '动态配色';
	@override String get dynamicColorsSubtitle => '支持时匹配壁纸色调';
	@override String get accentTone => '强调色';
	@override String get language => '语言';
	@override String get displaySize => '显示大小 (DPI)';
	@override String get displaySizeSubtitle => '调整整个应用界面缩放比例';
	@override String get trackingNotifications => '追踪与通知';
	@override String get checkInterval => '检测间隔';
	@override String get defaultCurrency => '默认货币';
	@override String get lastBackgroundSweep => '上次后台巡检';
	@override String get noSweepYet => '尚无后台巡检记录';
	@override String get headsUpPriceRises => '涨价横幅提醒';
	@override String get headsUpSubtitle => '显示高优先级弹出通知';
	@override String get desktopWebView => '默认桌面版网页';
	@override String get desktopWebViewSubtitle => '使用桌面版 Chrome UA';
	@override String get adBlocker => '广告拦截器';
	@override String get quietHours => '勿扰时段';
	@override String get organizationApp => '管理与应用';
	@override String get manageTags => '管理标签';
	@override String get backupRestore => '备份与恢复';
	@override String get recentlyDeleted => '最近删除';
	@override String get permissions => '权限';
	@override String get aboutTrackUp => '关于 TrackUp';
	@override String get autoCheckUpdates => '自动检查更新';
	@override String get autoCheckUpdatesSubtitle => '打开应用时检查 GitHub Releases';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '在 ${start} 至 ${end} 期间静音所有提醒';
	@override String get quietHoursSheetDesc => '在此时间段内静音所有通知和高优先级闹钟。';
	@override String get quietHoursStart => '开始时间';
	@override String get quietHoursEnd => '结束时间';
	@override String get saveQuietHours => '保存勿扰时段';
	@override String get quietHoursAllowAlarms => '允许高优先级闹钟';
	@override String get quietHoursAllowAlarmsSubtitle => '在勿扰时段内仍响起全屏闹钟';
}

// Path: permissions
class _Translations$permissions$zh extends Translations$permissions$en {
	_Translations$permissions$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '权限';
	@override String get refreshStatus => '刷新状态';
	@override String get priceDropNotifications => '降价通知权限';
	@override String get priceDropNotificationsDesc => '允许 TrackUp 在商品降价或达到目标价时显示横幅通知。';
	@override String get enableNotifications => '开启通知';
	@override String get granted => '已授予';
	@override String get unrestrictedBackgroundChecks => '无限制后台检测';
	@override String get unrestrictedBackgroundChecksDesc => '打开 Android 电池优化设置以将 TrackUp 设为无限制。';
	@override String get openBatterySettings => '打开电池设置';
	@override String get unrestricted => '无限制';
	@override String get lastBackgroundSweep => '上次后台巡检';
	@override String get openSystemSettings => '打开系统设置';
	@override String get alarmsReminders => '闹钟与提醒';
	@override String get alarmsRemindersDesc => '允许高优先级商品立即触发闹钟提醒（遵守勿扰时段）。';
	@override String get allowed => '已允许';
	@override String get openAlarmSettings => '打开闹钟设置';
	@override String get fullScreenAlarms => '全屏闹钟提醒';
	@override String get fullScreenAlarmsDesc => '允许高优先级提醒在锁屏界面和其他应用上方全屏弹出。';
	@override String get openFullScreenAlarmSettings => '打开全屏提醒设置';
}

// Path: about
class _Translations$about$zh extends Translations$about$en {
	_Translations$about$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '关于 TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => '完全开源的私密价格追踪器，100% 本地运行。无账号、无广告、无付费墙、无数据收集。';
	@override String get builtBy => '由 Burhanuddin Bohra 开发';
	@override String get version => '版本';
	@override String get diagnosticsDebug => '诊断与调试工具';
	@override String get sourceCode => '源代码';
	@override String get releasesUpdates => '版本与更新';
	@override String get releasesSubtitle => '前往 GitHub Releases 获取最新 APK';
	@override String get reportBug => '反馈问题或建议功能';
	@override String get reportBugSubtitle => '在 GitHub 上提交 Issue';
	@override String get license => '开源许可';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => '第三方开源许可';
	@override String get openSourceLicensesSubtitle => '查看依赖包许可声明';
	@override String get openLinkError => '无法在浏览器中打开链接。';
	@override String get checkForUpdates => '检查更新';
	@override String get checkingForUpdates => '正在检查 GitHub Releases...';
	@override String get upToDate => '当前已是最新版本。';
	@override String get updateCheckFailed => '暂时无法检查更新。';
}

// Path: productDetails
class _Translations$productDetails$zh extends Translations$productDetails$en {
	_Translations$productDetails$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get current => '当前';
	@override String get target => '目标';
	@override String get notSet => '未设置';
	@override String lowest({required Object range}) => '最低 (${range})';
	@override String highest({required Object range}) => '最高 (${range})';
	@override String get priceHistory => '价格趋势';
	@override String get watchLog => '监控日志';
	@override String get checkNow => '立即检测';
	@override String get clearLog => '清空日志';
	@override String get watchLogCleared => '监控日志已清空。';
}

// Path: update
class _Translations$update$zh extends Translations$update$en {
	_Translations$update$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '发现新版本';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => '更新内容';
	@override String get noReleaseNotes => '问题修复与性能改进。';
	@override String get updateNow => '立即更新';
	@override String get downloadApk => '下载 APK';
	@override String downloading({required Object percent}) => '正在下载 APK... ${percent}%';
	@override String get verifyingSha256 => '正在校验 SHA-256...';
	@override String get startingInstaller => '正在打开 Android 安装程序...';
	@override String savedToDownloads({required Object path}) => '已保存至 ${path}';
	@override String get installPermissionNeeded => '请在 Android 设置中允许 TrackUp 安装更新，然后再次点击「立即更新」。';
	@override String get openSettings => '打开设置';
	@override String get skipVersion => '跳过此版本';
	@override String get viewOnGithub => '在 GitHub 查看';
	@override String get cancelDownload => '取消';
	@override String downloadFailed({required Object error}) => '更新失败：${error}';
}

// Path: alarm
class _Translations$alarm$zh extends Translations$alarm$en {
	_Translations$alarm$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '高优先级闹钟';
	@override String get subtitleDefault => '触发闹钟样式提醒（遵守勿扰时段）';
	@override String get subtitlePrice => '价格变化时闹钟提醒（遵守勿扰时段）';
	@override String get subtitleVisual => '画面大幅变化时闹钟提醒（遵守勿扰时段）';
	@override String get badge => '闹钟';
	@override String get permissionSnackBar => '请为 TrackUp 开启“闹钟和提醒”权限，以确保高优先级闹钟可靠响铃。';
}

// Path: visual
class _Translations$visual$zh extends Translations$visual$en {
	_Translations$visual$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => '选择价格';
	@override String get trackVisual => '画面追踪';
	@override String get badge => '画面';
	@override String get visualWatch => '画面监控';
	@override String get fullView => '完整视图';
	@override String get cropRegion => '裁剪区域';
	@override String get cropHint => '拖动边框或四角以框选需要监控的区域。';
	@override String get scrollHint => '滚动到需要监控的位置后截图。';
	@override String get capturing => '正在截图...';
	@override String get captureAndTrack => '截图并追踪';
	@override String get captureFailed => '无法截取屏幕，请重试。';
	@override String get confirmTitle => '追踪画面变化';
	@override String get watchName => '名称';
	@override String alertThresholdTitle({required Object percent}) => '提醒阈值：${percent}% 画面变化';
	@override String alertThresholdSubtitle({required Object percent}) => '当至少 ${percent}% 的区域发生变化时通知。';
	@override String get thresholdLabel => '画面变化阈值';
	@override String get updateBaseline => '更新基准图';
	@override String get saveVisualWatch => '保存画面监控';
	@override String get recaptureArea => '重新截取页面 / 区域';
	@override String get recaptureShort => '重新截图';
	@override String get baseline => '基准';
	@override String changedStatus({required Object percent}) => '已变化 · ${percent}%';
	@override String noChangeStatus({required Object percent}) => '无变化 · ${percent}%';
	@override String get modeLabel => '模式';
	@override String get lastDiffLabel => '上次差异';
	@override String get thresholdMetric => '阈值';
	@override String get statusLabel => '状态';
	@override String get statusChanged => '已变化';
	@override String get statusUnchanged => '未变化';
	@override String get diffTab => '画面差异';
	@override String get comparisonTitle => '画面对比';
	@override String get viewOriginal => '原图';
	@override String get viewLatest => '最新';
	@override String get viewBefore => '变化前';
	@override String get viewDiff => '差异';
	@override String get noScreenshotYet => '尚未截取任何画面。';
	@override String get noVisualChangeYet => '尚未记录到画面变化。';
	@override String get setAsBaseline => '设为基准图';
	@override String get baselineUpdated => '基准截图已更新。';
	@override String get logChanged => '检测到画面变化';
	@override String get logNoChangeSingle => '无画面变化';
	@override String logNoChangeMany({required Object count}) => '无画面变化 · ${count} 次检查';
	@override String get notifBadge => '画面';
	@override String notifDetail({required Object percent}) => '画面变化 (+${percent}%)';
}

/// The flat map containing all translations for locale <zh>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsZh {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => '取消',
			'common.save' => '保存',
			'common.continueLabel' => '继续',
			'common.close' => '关闭',
			'common.search' => '搜索',
			'common.clear' => '清除',
			'common.done' => '完成',
			'common.reset' => '重置',
			'common.paste' => '粘贴',
			'languagePicker.title' => '选择语言',
			'languagePicker.searchHint' => '搜索语言或地区...',
			'languagePicker.defaultBadge' => '默认',
			'onboarding.skip' => '跳过',
			'onboarding.next' => '下一步',
			'onboarding.getStarted' => '开始使用',
			'onboarding.languageTitle' => '选择您的语言',
			'onboarding.languageBody' => '为 TrackUp 选择首选语言。默认使用英语，您可随时在设置中更改。',
			'onboarding.chooseLanguage' => '更改语言',
			'onboarding.privateTitle' => '隐私优先设计',
			'onboarding.privateBody' => '所有价格提取、异常检测与历史记录均严格保留在本地设备，无需账号或外部服务器。',
			'onboarding.pickerTitle' => '在任意商店轻点选择价格',
			'onboarding.pickerBody' => '直接在 TrackUp 内浏览商品页，自动关闭 Cookie 弹窗，轻点价格即可精准追踪。',
			'onboarding.chartsTitle' => '智能图表与异常隔离保护',
			'onboarding.chartsBody' => '查看 365 天价格趋势并设置目标价，异常降价会在提醒前自动复核。',
			'onboarding.alertsTitle' => '即时降价提醒与勿扰时段',
			'onboarding.alertsBody' => '降价、到达目标价或补货时立即收到通知，支持自定义勿扰时段与分享优惠卡片。',
			'onboarding.openSourceTitle' => '100% 开源且无限制',
			'onboarding.openSourceBody' => '无订阅、无付费墙、无广告、无数量限制。TrackUp 的全部功能面向所有人免费开放。',
			'onboarding.notificationsTitle' => '允许价格变动通知',
			'onboarding.notificationsBody' => '开启通知权限，在商品降价、达到目标价或重新有货时第一时间提醒您。',
			'onboarding.allowNotifications' => '允许通知',
			'onboarding.notificationsEnabled' => '通知已开启',
			'onboarding.batteryTitle' => '无限制后台检测',
			'onboarding.batteryBody' => '在 Android 电池优化中将 TrackUp 设为“无限制”，确保定时价格检测在后台稳定运行。',
			'onboarding.openBatterySettings' => '打开电池设置',
			'onboarding.batteryUnrestricted' => '电池已设为无限制',
			'home.title' => 'TrackUp',
			'home.folderView' => '文件夹视图',
			'home.listView' => '列表视图',
			'home.sortWatchlist' => '排序列表',
			'home.notifications' => '通知',
			'home.settings' => '设置',
			'home.search' => '搜索',
			'home.clearSelection' => '清除选择',
			'home.backToFolders' => '返回文件夹',
			'home.selectAll' => '全选',
			'home.pauseSelected' => '暂停所选',
			'home.resumeSelected' => '恢复所选',
			'home.deleteSelected' => '删除所选',
			'home.totalSaved' => '累计节省',
			'home.checkAll' => '全部检测',
			'home.tracked' => '追踪中',
			'home.priceDrops' => '已降价',
			'home.lastCheck' => '上次检测',
			'home.filterAll' => '全部',
			'home.filterActive' => '追踪中',
			'home.filterPriceDropped' => '已降价',
			'home.filterTargetHit' => '达到目标',
			'home.filterErrors' => '异常',
			'home.filterPaused' => '已暂停',
			'home.trackProduct' => '追踪商品',
			'home.trackFirstProduct' => '追踪首个商品',
			'home.resetFilters' => '重置筛选',
			'home.emptyTitle' => '监控列表已就绪',
			'home.emptyBody' => '添加任意商店链接并在页面中轻点价格，即可在本地开启私密价格监控。',
			'home.noMatchTitle' => '没有匹配项',
			'home.noMatchBody' => '请尝试切换筛选条件或清除当前选择。',
			'home.checking' => '检测中...',
			'trackSheet.title' => '追踪商品',
			'trackSheet.subtitle' => '输入或粘贴任意商店商品链接，加载页面并点选价格。',
			'trackSheet.urlLabel' => '商品链接',
			'trackSheet.pasteFromClipboard' => '从剪贴板粘贴',
			'trackSheet.continueLabel' => '继续',
			'trackSheet.clearUrl' => '清除链接',
			'trackSheet.invalidUrl' => '请输入有效的 http:// 或 https:// 商品链接',
			'trackSheet.emptyClipboard' => '剪贴板中没有链接。',
			'settings.title' => '设置',
			'settings.appearance' => '外观',
			'settings.theme' => '主题',
			'settings.themeSystem' => '跟随系统',
			'settings.themeLight' => '浅色',
			'settings.themeDark' => '深色',
			'settings.dynamicColors' => '动态配色',
			'settings.dynamicColorsSubtitle' => '支持时匹配壁纸色调',
			'settings.accentTone' => '强调色',
			'settings.language' => '语言',
			'settings.displaySize' => '显示大小 (DPI)',
			'settings.displaySizeSubtitle' => '调整整个应用界面缩放比例',
			'settings.trackingNotifications' => '追踪与通知',
			'settings.checkInterval' => '检测间隔',
			'settings.defaultCurrency' => '默认货币',
			'settings.lastBackgroundSweep' => '上次后台巡检',
			'settings.noSweepYet' => '尚无后台巡检记录',
			'settings.headsUpPriceRises' => '涨价横幅提醒',
			'settings.headsUpSubtitle' => '显示高优先级弹出通知',
			'settings.desktopWebView' => '默认桌面版网页',
			'settings.desktopWebViewSubtitle' => '使用桌面版 Chrome UA',
			'settings.adBlocker' => '广告拦截器',
			'settings.quietHours' => '勿扰时段',
			'settings.organizationApp' => '管理与应用',
			'settings.manageTags' => '管理标签',
			'settings.backupRestore' => '备份与恢复',
			'settings.recentlyDeleted' => '最近删除',
			'settings.permissions' => '权限',
			'settings.aboutTrackUp' => '关于 TrackUp',
			'settings.autoCheckUpdates' => '自动检查更新',
			'settings.autoCheckUpdatesSubtitle' => '打开应用时检查 GitHub Releases',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '在 ${start} 至 ${end} 期间静音所有提醒',
			'settings.quietHoursSheetDesc' => '在此时间段内静音所有通知和高优先级闹钟。',
			'settings.quietHoursStart' => '开始时间',
			'settings.quietHoursEnd' => '结束时间',
			'settings.saveQuietHours' => '保存勿扰时段',
			'settings.quietHoursAllowAlarms' => '允许高优先级闹钟',
			'settings.quietHoursAllowAlarmsSubtitle' => '在勿扰时段内仍响起全屏闹钟',
			'permissions.title' => '权限',
			'permissions.refreshStatus' => '刷新状态',
			'permissions.priceDropNotifications' => '降价通知权限',
			'permissions.priceDropNotificationsDesc' => '允许 TrackUp 在商品降价或达到目标价时显示横幅通知。',
			'permissions.enableNotifications' => '开启通知',
			'permissions.granted' => '已授予',
			'permissions.unrestrictedBackgroundChecks' => '无限制后台检测',
			'permissions.unrestrictedBackgroundChecksDesc' => '打开 Android 电池优化设置以将 TrackUp 设为无限制。',
			'permissions.openBatterySettings' => '打开电池设置',
			'permissions.unrestricted' => '无限制',
			'permissions.lastBackgroundSweep' => '上次后台巡检',
			'permissions.openSystemSettings' => '打开系统设置',
			'permissions.alarmsReminders' => '闹钟与提醒',
			'permissions.alarmsRemindersDesc' => '允许高优先级商品立即触发闹钟提醒（遵守勿扰时段）。',
			'permissions.allowed' => '已允许',
			'permissions.openAlarmSettings' => '打开闹钟设置',
			'permissions.fullScreenAlarms' => '全屏闹钟提醒',
			'permissions.fullScreenAlarmsDesc' => '允许高优先级提醒在锁屏界面和其他应用上方全屏弹出。',
			'permissions.openFullScreenAlarmSettings' => '打开全屏提醒设置',
			'about.title' => '关于 TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => '完全开源的私密价格追踪器，100% 本地运行。无账号、无广告、无付费墙、无数据收集。',
			'about.builtBy' => '由 Burhanuddin Bohra 开发',
			'about.version' => '版本',
			'about.diagnosticsDebug' => '诊断与调试工具',
			'about.sourceCode' => '源代码',
			'about.releasesUpdates' => '版本与更新',
			'about.releasesSubtitle' => '前往 GitHub Releases 获取最新 APK',
			'about.reportBug' => '反馈问题或建议功能',
			'about.reportBugSubtitle' => '在 GitHub 上提交 Issue',
			'about.license' => '开源许可',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => '第三方开源许可',
			'about.openSourceLicensesSubtitle' => '查看依赖包许可声明',
			'about.openLinkError' => '无法在浏览器中打开链接。',
			'about.checkForUpdates' => '检查更新',
			'about.checkingForUpdates' => '正在检查 GitHub Releases...',
			'about.upToDate' => '当前已是最新版本。',
			'about.updateCheckFailed' => '暂时无法检查更新。',
			'productDetails.current' => '当前',
			'productDetails.target' => '目标',
			'productDetails.notSet' => '未设置',
			'productDetails.lowest' => ({required Object range}) => '最低 (${range})',
			'productDetails.highest' => ({required Object range}) => '最高 (${range})',
			'productDetails.priceHistory' => '价格趋势',
			'productDetails.watchLog' => '监控日志',
			'productDetails.checkNow' => '立即检测',
			'productDetails.clearLog' => '清空日志',
			'productDetails.watchLogCleared' => '监控日志已清空。',
			'update.title' => '发现新版本',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => '更新内容',
			'update.noReleaseNotes' => '问题修复与性能改进。',
			'update.updateNow' => '立即更新',
			'update.downloadApk' => '下载 APK',
			'update.downloading' => ({required Object percent}) => '正在下载 APK... ${percent}%',
			'update.verifyingSha256' => '正在校验 SHA-256...',
			'update.startingInstaller' => '正在打开 Android 安装程序...',
			'update.savedToDownloads' => ({required Object path}) => '已保存至 ${path}',
			'update.installPermissionNeeded' => '请在 Android 设置中允许 TrackUp 安装更新，然后再次点击「立即更新」。',
			'update.openSettings' => '打开设置',
			'update.skipVersion' => '跳过此版本',
			'update.viewOnGithub' => '在 GitHub 查看',
			'update.cancelDownload' => '取消',
			'update.downloadFailed' => ({required Object error}) => '更新失败：${error}',
			'alarm.title' => '高优先级闹钟',
			'alarm.subtitleDefault' => '触发闹钟样式提醒（遵守勿扰时段）',
			'alarm.subtitlePrice' => '价格变化时闹钟提醒（遵守勿扰时段）',
			'alarm.subtitleVisual' => '画面大幅变化时闹钟提醒（遵守勿扰时段）',
			'alarm.badge' => '闹钟',
			'alarm.permissionSnackBar' => '请为 TrackUp 开启“闹钟和提醒”权限，以确保高优先级闹钟可靠响铃。',
			'visual.pickPrice' => '选择价格',
			'visual.trackVisual' => '画面追踪',
			'visual.badge' => '画面',
			'visual.visualWatch' => '画面监控',
			'visual.fullView' => '完整视图',
			'visual.cropRegion' => '裁剪区域',
			'visual.cropHint' => '拖动边框或四角以框选需要监控的区域。',
			'visual.scrollHint' => '滚动到需要监控的位置后截图。',
			'visual.capturing' => '正在截图...',
			'visual.captureAndTrack' => '截图并追踪',
			'visual.captureFailed' => '无法截取屏幕，请重试。',
			'visual.confirmTitle' => '追踪画面变化',
			'visual.watchName' => '名称',
			'visual.alertThresholdTitle' => ({required Object percent}) => '提醒阈值：${percent}% 画面变化',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => '当至少 ${percent}% 的区域发生变化时通知。',
			'visual.thresholdLabel' => '画面变化阈值',
			'visual.updateBaseline' => '更新基准图',
			'visual.saveVisualWatch' => '保存画面监控',
			'visual.recaptureArea' => '重新截取页面 / 区域',
			'visual.recaptureShort' => '重新截图',
			'visual.baseline' => '基准',
			'visual.changedStatus' => ({required Object percent}) => '已变化 · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => '无变化 · ${percent}%',
			'visual.modeLabel' => '模式',
			'visual.lastDiffLabel' => '上次差异',
			'visual.thresholdMetric' => '阈值',
			'visual.statusLabel' => '状态',
			'visual.statusChanged' => '已变化',
			'visual.statusUnchanged' => '未变化',
			'visual.diffTab' => '画面差异',
			'visual.comparisonTitle' => '画面对比',
			'visual.viewOriginal' => '原图',
			'visual.viewLatest' => '最新',
			'visual.viewBefore' => '变化前',
			'visual.viewDiff' => '差异',
			'visual.noScreenshotYet' => '尚未截取任何画面。',
			'visual.noVisualChangeYet' => '尚未记录到画面变化。',
			'visual.setAsBaseline' => '设为基准图',
			'visual.baselineUpdated' => '基准截图已更新。',
			'visual.logChanged' => '检测到画面变化',
			'visual.logNoChangeSingle' => '无画面变化',
			'visual.logNoChangeMany' => ({required Object count}) => '无画面变化 · ${count} 次检查',
			'visual.notifBadge' => '画面',
			'visual.notifDetail' => ({required Object percent}) => '画面变化 (+${percent}%)',
			_ => null,
		};
	}
}
