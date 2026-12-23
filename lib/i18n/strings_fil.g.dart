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
class TranslationsFil extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFil({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fil,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fil>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsFil _root = this; // ignore: unused_field

	@override 
	TranslationsFil $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFil(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$fil common = _Translations$common$fil._(_root);
	@override late final _Translations$languagePicker$fil languagePicker = _Translations$languagePicker$fil._(_root);
	@override late final _Translations$onboarding$fil onboarding = _Translations$onboarding$fil._(_root);
	@override late final _Translations$home$fil home = _Translations$home$fil._(_root);
	@override late final _Translations$trackSheet$fil trackSheet = _Translations$trackSheet$fil._(_root);
	@override late final _Translations$settings$fil settings = _Translations$settings$fil._(_root);
	@override late final _Translations$permissions$fil permissions = _Translations$permissions$fil._(_root);
	@override late final _Translations$about$fil about = _Translations$about$fil._(_root);
	@override late final _Translations$productDetails$fil productDetails = _Translations$productDetails$fil._(_root);
	@override late final _Translations$update$fil update = _Translations$update$fil._(_root);
	@override late final _Translations$alarm$fil alarm = _Translations$alarm$fil._(_root);
	@override late final _Translations$visual$fil visual = _Translations$visual$fil._(_root);
}

// Path: common
class _Translations$common$fil extends Translations$common$en {
	_Translations$common$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Kanselahin';
	@override String get save => 'I-save';
	@override String get continueLabel => 'Magpatuloy';
	@override String get close => 'Isara';
	@override String get search => 'Maghanap';
	@override String get clear => 'I-clear';
	@override String get done => 'Tapos na';
	@override String get reset => 'I-reset';
	@override String get paste => 'I-paste';
}

// Path: languagePicker
class _Translations$languagePicker$fil extends Translations$languagePicker$en {
	_Translations$languagePicker$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pumili ng Wika';
	@override String get searchHint => 'Maghanap ng wika o rehiyon...';
	@override String get defaultBadge => 'Default';
}

// Path: onboarding
class _Translations$onboarding$fil extends Translations$onboarding$en {
	_Translations$onboarding$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Laktawan';
	@override String get next => 'Susunod';
	@override String get getStarted => 'Magsimula';
	@override String get languageTitle => 'Piliin ang Iyong Wika';
	@override String get languageBody => 'Piliin ang gusto mong wika para sa TrackUp. Naka-set sa English bilang default at maaari mong palitan ito anumang oras sa Settings.';
	@override String get chooseLanguage => 'Palitan ang Wika';
	@override String get privateTitle => 'Pribado ayon sa Disenyo';
	@override String get privateBody => 'Lahat ng pagkuha ng presyo, pagsusuri ng anomalya, at kasaysayan ng presyo ay nananatili lamang sa iyong device — walang account o server.';
	@override String get pickerTitle => 'I-tap ang Kahit Anong Presyo';
	@override String get pickerBody => 'Mag-browse direkta sa loob ng TrackUp, awtomatikong isara ang mga cookie popup, at i-tap ang presyo upang masubaybayan ito.';
	@override String get chartsTitle => 'Matalinong Chart at Proteksyon';
	@override String get chartsBody => 'Suriin ang 365-araw na trend ng presyo at target habang awtomatikong biniberipika ang mga kahina-hinalang pagbaba.';
	@override String get alertsTitle => 'Agad na Alerto at Tahimik na Oras';
	@override String get alertsBody => 'Maabisuhan agad kapag bumaba ang presyo, naabot ang target, o nag-restock — may tahimik na oras at deal card sharing.';
	@override String get openSourceTitle => '100% Open Source at Walang Limit';
	@override String get openSourceBody => 'Walang subscription, walang paywall, walang ads, at walang limit sa bilang ng produkto. Libre ang lahat sa TrackUp.';
	@override String get notificationsTitle => 'Payagan ang mga Price Alert';
	@override String get notificationsBody => 'I-on ang mga notification upang maabisuhan ka ng TrackUp agad kapag bumaba ang presyo o nagkaroon ulit ng stock.';
	@override String get allowNotifications => 'Payagan ang Notifications';
	@override String get notificationsEnabled => 'Naka-on ang Notifications';
	@override String get batteryTitle => 'Walang Limit na Pag-check sa Background';
	@override String get batteryBody => 'I-set ang TrackUp sa Unrestricted sa Android Battery Optimization upang tuloy-tuloy at maaasahan ang pag-check ng presyo.';
	@override String get openBatterySettings => 'Buksan ang Battery Settings';
	@override String get batteryUnrestricted => 'Unrestricted ang Battery';
}

// Path: home
class _Translations$home$fil extends Translations$home$en {
	_Translations$home$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Folder View';
	@override String get listView => 'List View';
	@override String get sortWatchlist => 'Ayusin ang Watchlist';
	@override String get notifications => 'Notifications';
	@override String get settings => 'Settings';
	@override String get search => 'Maghanap';
	@override String get clearSelection => 'Alisin ang Pinili';
	@override String get backToFolders => 'Bumalik sa Folders';
	@override String get selectAll => 'Piliin Lahat';
	@override String get pauseSelected => 'I-pause ang Pinili';
	@override String get resumeSelected => 'Ipagpatuloy ang Pinili';
	@override String get deleteSelected => 'Burahin ang Pinili';
	@override String get totalSaved => 'Kabuuang Natipid';
	@override String get checkAll => 'I-check Lahat';
	@override String get tracked => 'Binabantayan';
	@override String get priceDrops => 'Bumaba ang Presyo';
	@override String get lastCheck => 'Huling Check';
	@override String get filterAll => 'Lahat';
	@override String get filterActive => 'Aktibo';
	@override String get filterPriceDropped => 'Bumaba';
	@override String get filterTargetHit => 'Naabot ang Target';
	@override String get filterErrors => 'May Error';
	@override String get filterPaused => 'Naka-pause';
	@override String get trackProduct => 'Subaybayan ang Produkto';
	@override String get trackFirstProduct => 'Subaybayan ang Unang Produkto';
	@override String get resetFilters => 'I-reset ang Filters';
	@override String get emptyTitle => 'Handa na ang iyong watchlist';
	@override String get emptyBody => 'Magdagdag ng link ng tindahan at i-tap ang presyo sa page upang simulan ang pribadong pagbabantay sa device.';
	@override String get noMatchTitle => 'Walang tugmang item';
	@override String get noMatchBody => 'Subukang palitan ang filter o i-clear ang kasalukuyang pinili.';
	@override String get checking => 'Sine-check...';
}

// Path: trackSheet
class _Translations$trackSheet$fil extends Translations$trackSheet$en {
	_Translations$trackSheet$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get title => 'Subaybayan ang Produkto';
	@override String get subtitle => 'Ilagay o i-paste ang link ng produkto upang buksan ang page at piliin ang presyo.';
	@override String get urlLabel => 'URL ng Produkto';
	@override String get pasteFromClipboard => 'I-paste mula sa Clipboard';
	@override String get continueLabel => 'Magpatuloy';
	@override String get clearUrl => 'I-clear ang URL';
	@override String get invalidUrl => 'Maglagay ng wastong http:// o https:// na URL';
	@override String get emptyClipboard => 'Walang link sa clipboard.';
}

// Path: settings
class _Translations$settings$fil extends Translations$settings$en {
	_Translations$settings$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get title => 'Settings';
	@override String get appearance => 'Hitsura';
	@override String get theme => 'Tema';
	@override String get themeSystem => 'System';
	@override String get themeLight => 'Maliwanag';
	@override String get themeDark => 'Madilim';
	@override String get dynamicColors => 'Dynamic Colors';
	@override String get dynamicColorsSubtitle => 'Itugma sa kulay ng wallpaper kung suportado';
	@override String get accentTone => 'Accent Tone';
	@override String get language => 'Wika';
	@override String get displaySize => 'Laki ng Display (DPI)';
	@override String get displaySizeSubtitle => 'Baguhin ang sukat ng buong interface ng app';
	@override String get trackingNotifications => 'Pagbabantay at Notifications';
	@override String get checkInterval => 'Dalas ng Pag-check';
	@override String get defaultCurrency => 'Default na Salapi';
	@override String get lastBackgroundSweep => 'Huling Background Check';
	@override String get noSweepYet => 'Wala pang naitalang background check';
	@override String get headsUpPriceRises => 'Alarma kapag Tumaas ang Presyo';
	@override String get headsUpSubtitle => 'Magpakita ng priority pop-up banners';
	@override String get desktopWebView => 'Default na Desktop WebView';
	@override String get desktopWebViewSubtitle => 'Gamitin ang desktop Chrome user-agent';
	@override String get adBlocker => 'Ad Blocker';
	@override String get quietHours => 'Tahimik na Oras';
	@override String get organizationApp => 'Organisasyon at App';
	@override String get manageTags => 'Pamahalaan ang Tags';
	@override String get backupRestore => 'Backup at Restore';
	@override String get recentlyDeleted => 'Kamakailang Binura';
	@override String get permissions => 'Mga Pahintulot';
	@override String get aboutTrackUp => 'Tungkol sa TrackUp';
	@override String get autoCheckUpdates => 'Awtomatikong suriin ang mga update';
	@override String get autoCheckUpdatesSubtitle => 'Tingnan ang GitHub Releases kapag binuksan ang app';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'I-mute ang lahat ng alerto mula ${start} hanggang ${end}';
	@override String get quietHoursSheetDesc => 'I-mute ang lahat ng notification at high-priority na alarm sa oras na ito.';
	@override String get quietHoursStart => 'Oras ng Simula';
	@override String get quietHoursEnd => 'Oras ng Tapos';
	@override String get saveQuietHours => 'I-save ang Tahimik na Oras';
	@override String get quietHoursAllowAlarms => 'Payagan ang High-Priority Alarms';
	@override String get quietHoursAllowAlarmsSubtitle => 'Magpatunog pa rin ng full-screen alarm sa Tahimik na Oras';
}

// Path: permissions
class _Translations$permissions$fil extends Translations$permissions$en {
	_Translations$permissions$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mga Pahintulot';
	@override String get refreshStatus => 'I-refresh ang Status';
	@override String get priceDropNotifications => 'Price Drop Notifications';
	@override String get priceDropNotificationsDesc => 'Pinapayagan ang TrackUp na magpakita ng alerto kapag bumaba ang presyo o naabot ang target.';
	@override String get enableNotifications => 'I-enable ang Notifications';
	@override String get granted => 'Pinayagan';
	@override String get unrestrictedBackgroundChecks => 'Unrestricted Background Checks';
	@override String get unrestrictedBackgroundChecksDesc => 'Binubuksan ang Android Battery Optimization upang mai-set ang TrackUp sa Unrestricted.';
	@override String get openBatterySettings => 'Buksan ang Battery Settings';
	@override String get unrestricted => 'Unrestricted';
	@override String get lastBackgroundSweep => 'Huling Background Check';
	@override String get openSystemSettings => 'Buksan ang System Settings';
	@override String get alarmsReminders => 'Mga Alarm at Paalala';
	@override String get alarmsRemindersDesc => 'Pinapayagan ang mga high-priority item na magpatunog agad ng alarm (sumusunod sa Tahimik na Oras).';
	@override String get allowed => 'Pinapayagan';
	@override String get openAlarmSettings => 'Buksan ang Settings ng Alarm';
	@override String get fullScreenAlarms => 'Mga Full-Screen na Alarm';
	@override String get fullScreenAlarmsDesc => 'Pinapayagan ang mga high-priority na alarm na lumabas nang full-screen sa lock screen at sa ibabaw ng ibang app.';
	@override String get openFullScreenAlarmSettings => 'Buksan ang Settings ng Full-Screen';
}

// Path: about
class _Translations$about$fil extends Translations$about$en {
	_Translations$about$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tungkol sa TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Isang open-source at pribadong price tracker na tumatakbo nang 100% sa iyong device. Walang account, walang ads, at walang pangongolekta ng data.';
	@override String get builtBy => 'Ginawa ni Burhanuddin Bohra';
	@override String get version => 'Bersyon';
	@override String get diagnosticsDebug => 'Diagnostics at Debug Tools';
	@override String get sourceCode => 'Source Code';
	@override String get releasesUpdates => 'Mga Release at Update';
	@override String get releasesSubtitle => 'Tingnan ang GitHub Releases para sa bagong APK';
	@override String get reportBug => 'Mag-report ng Bug o Humiling ng Feature';
	@override String get reportBugSubtitle => 'Magbukas ng issue sa GitHub';
	@override String get license => 'Lisensya';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'Mga Open-Source License';
	@override String get openSourceLicensesSubtitle => 'Tingnan ang mga abiso ng third-party packages';
	@override String get openLinkError => 'Hindi mabuksan ang link sa browser.';
	@override String get checkForUpdates => 'Maghanap ng mga Update';
	@override String get checkingForUpdates => 'Sinusuri ang GitHub Releases...';
	@override String get upToDate => 'Ginagamit mo na ang pinakabagong bersyon.';
	@override String get updateCheckFailed => 'Hindi masuri ang mga update sa ngayon.';
}

// Path: productDetails
class _Translations$productDetails$fil extends Translations$productDetails$en {
	_Translations$productDetails$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get current => 'Kasalukuyan';
	@override String get target => 'Target';
	@override String get notSet => 'Hindi naka-set';
	@override String lowest({required Object range}) => 'Pinakamababa (${range})';
	@override String highest({required Object range}) => 'Pinakamataas (${range})';
	@override String get priceHistory => 'Kasaysayan ng Presyo';
	@override String get watchLog => 'Watch Log';
	@override String get checkNow => 'I-check Ngayon';
	@override String get clearLog => 'I-clear ang Log';
	@override String get watchLogCleared => 'Na-clear na ang watch log.';
}

// Path: update
class _Translations$update$fil extends Translations$update$en {
	_Translations$update$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get title => 'May Bagong Update';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Ano ang Bago';
	@override String get noReleaseNotes => 'Mga pag-aayos ng bug at pagpapabuti ng bilis.';
	@override String get updateNow => 'I-update Ngayon';
	@override String get downloadApk => 'I-download ang APK';
	@override String downloading({required Object percent}) => 'Dina-download ang APK... ${percent}%';
	@override String get verifyingSha256 => 'Bine-verify ang SHA-256 checksum...';
	@override String get startingInstaller => 'Binubuksan ang Android installer...';
	@override String savedToDownloads({required Object path}) => 'Nai-save sa ${path}';
	@override String get installPermissionNeeded => 'Payagan ang TrackUp na mag-install ng mga update sa mga setting ng Android, pagkatapos ay i-tap muli ang I-update Ngayon.';
	@override String get openSettings => 'Buksan ang Mga Setting';
	@override String get skipVersion => 'Laktawan ang bersyong ito';
	@override String get viewOnGithub => 'Tingnan sa GitHub';
	@override String get cancelDownload => 'Kanselahin';
	@override String downloadFailed({required Object error}) => 'Nabigo ang update: ${error}';
}

// Path: alarm
class _Translations$alarm$fil extends Translations$alarm$en {
	_Translations$alarm$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get title => 'High-Priority na Alarm';
	@override String get subtitleDefault => 'Maglabas ng alarm alert (sumusunod sa Tahimik na Oras)';
	@override String get subtitlePrice => 'Alarm kapag nagbago ang presyo (sumusunod sa Tahimik na Oras)';
	@override String get subtitleVisual => 'Alarm sa malaking pagbabago ng larawan (sumusunod sa Tahimik na Oras)';
	@override String get badge => 'Alarm';
	@override String get permissionSnackBar => 'Payagan ang "Alarms and reminders" para sa TrackUp upang tumunog nang maayos ang mga alarm.';
}

// Path: visual
class _Translations$visual$fil extends Translations$visual$en {
	_Translations$visual$fil._(TranslationsFil root) : this._root = root, super.internal(root);

	final TranslationsFil _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Pumili ng Presyo';
	@override String get trackVisual => 'Subaybayan ang Visual';
	@override String get badge => 'Visual';
	@override String get visualWatch => 'Visual watch';
	@override String get fullView => 'Buong View';
	@override String get cropRegion => 'Pumili ng Bahagi';
	@override String get cropHint => 'I-drag ang kahon o mga sulok upang piliin ang babantayang bahagi.';
	@override String get scrollHint => 'Mag-scroll sa bahaging gusto mong bantayan at i-capture.';
	@override String get capturing => 'Kinukuha...';
	@override String get captureAndTrack => 'I-capture at I-track';
	@override String get captureFailed => 'Hindi makuha ang screenshot. Subukan muli.';
	@override String get confirmTitle => 'Subaybayan ang Pagbabago ng Visual';
	@override String get watchName => 'Pangalan';
	@override String alertThresholdTitle({required Object percent}) => 'Threshold ng Alert: ${percent}% pagbabago';
	@override String alertThresholdSubtitle({required Object percent}) => 'Mag-abiso kapag nagbago nang hindi bababa sa ${percent}% ang larawan.';
	@override String get thresholdLabel => 'Threshold ng Visual Change';
	@override String get updateBaseline => 'I-update ang Baseline';
	@override String get saveVisualWatch => 'I-save ang Visual Watch';
	@override String get recaptureArea => 'I-recapture ang Pahina / Bahagi';
	@override String get recaptureShort => 'I-recapture';
	@override String get baseline => 'Baseline';
	@override String changedStatus({required Object percent}) => 'Nagbago · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Walang pagbabago · ${percent}%';
	@override String get modeLabel => 'Mode';
	@override String get lastDiffLabel => 'Huling Diff';
	@override String get thresholdMetric => 'Threshold';
	@override String get statusLabel => 'Status';
	@override String get statusChanged => 'Nagbago';
	@override String get statusUnchanged => 'Walang pagbabago';
	@override String get diffTab => 'Visual Diff';
	@override String get comparisonTitle => 'Paghahambing ng Visual';
	@override String get viewOriginal => 'Orihinal';
	@override String get viewLatest => 'Pinakabago';
	@override String get viewBefore => 'Dati';
	@override String get viewDiff => 'Diff';
	@override String get noScreenshotYet => 'Wala pang nakuhang screenshot.';
	@override String get noVisualChangeYet => 'Wala pang naitalang pagbabago ng visual.';
	@override String get setAsBaseline => 'Itakda bilang Baseline';
	@override String get baselineUpdated => 'Na-update na ang baseline screenshot.';
	@override String get logChanged => 'May nakitang pagbabago sa visual';
	@override String get logNoChangeSingle => 'Walang pagbabago sa visual';
	@override String logNoChangeMany({required Object count}) => 'Walang pagbabago sa visual · ${count} check';
	@override String get notifBadge => 'VISUAL';
	@override String notifDetail({required Object percent}) => 'Pagbabago sa visual (+${percent}%)';
}

/// The flat map containing all translations for locale <fil>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFil {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Kanselahin',
			'common.save' => 'I-save',
			'common.continueLabel' => 'Magpatuloy',
			'common.close' => 'Isara',
			'common.search' => 'Maghanap',
			'common.clear' => 'I-clear',
			'common.done' => 'Tapos na',
			'common.reset' => 'I-reset',
			'common.paste' => 'I-paste',
			'languagePicker.title' => 'Pumili ng Wika',
			'languagePicker.searchHint' => 'Maghanap ng wika o rehiyon...',
			'languagePicker.defaultBadge' => 'Default',
			'onboarding.skip' => 'Laktawan',
			'onboarding.next' => 'Susunod',
			'onboarding.getStarted' => 'Magsimula',
			'onboarding.languageTitle' => 'Piliin ang Iyong Wika',
			'onboarding.languageBody' => 'Piliin ang gusto mong wika para sa TrackUp. Naka-set sa English bilang default at maaari mong palitan ito anumang oras sa Settings.',
			'onboarding.chooseLanguage' => 'Palitan ang Wika',
			'onboarding.privateTitle' => 'Pribado ayon sa Disenyo',
			'onboarding.privateBody' => 'Lahat ng pagkuha ng presyo, pagsusuri ng anomalya, at kasaysayan ng presyo ay nananatili lamang sa iyong device — walang account o server.',
			'onboarding.pickerTitle' => 'I-tap ang Kahit Anong Presyo',
			'onboarding.pickerBody' => 'Mag-browse direkta sa loob ng TrackUp, awtomatikong isara ang mga cookie popup, at i-tap ang presyo upang masubaybayan ito.',
			'onboarding.chartsTitle' => 'Matalinong Chart at Proteksyon',
			'onboarding.chartsBody' => 'Suriin ang 365-araw na trend ng presyo at target habang awtomatikong biniberipika ang mga kahina-hinalang pagbaba.',
			'onboarding.alertsTitle' => 'Agad na Alerto at Tahimik na Oras',
			'onboarding.alertsBody' => 'Maabisuhan agad kapag bumaba ang presyo, naabot ang target, o nag-restock — may tahimik na oras at deal card sharing.',
			'onboarding.openSourceTitle' => '100% Open Source at Walang Limit',
			'onboarding.openSourceBody' => 'Walang subscription, walang paywall, walang ads, at walang limit sa bilang ng produkto. Libre ang lahat sa TrackUp.',
			'onboarding.notificationsTitle' => 'Payagan ang mga Price Alert',
			'onboarding.notificationsBody' => 'I-on ang mga notification upang maabisuhan ka ng TrackUp agad kapag bumaba ang presyo o nagkaroon ulit ng stock.',
			'onboarding.allowNotifications' => 'Payagan ang Notifications',
			'onboarding.notificationsEnabled' => 'Naka-on ang Notifications',
			'onboarding.batteryTitle' => 'Walang Limit na Pag-check sa Background',
			'onboarding.batteryBody' => 'I-set ang TrackUp sa Unrestricted sa Android Battery Optimization upang tuloy-tuloy at maaasahan ang pag-check ng presyo.',
			'onboarding.openBatterySettings' => 'Buksan ang Battery Settings',
			'onboarding.batteryUnrestricted' => 'Unrestricted ang Battery',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Folder View',
			'home.listView' => 'List View',
			'home.sortWatchlist' => 'Ayusin ang Watchlist',
			'home.notifications' => 'Notifications',
			'home.settings' => 'Settings',
			'home.search' => 'Maghanap',
			'home.clearSelection' => 'Alisin ang Pinili',
			'home.backToFolders' => 'Bumalik sa Folders',
			'home.selectAll' => 'Piliin Lahat',
			'home.pauseSelected' => 'I-pause ang Pinili',
			'home.resumeSelected' => 'Ipagpatuloy ang Pinili',
			'home.deleteSelected' => 'Burahin ang Pinili',
			'home.totalSaved' => 'Kabuuang Natipid',
			'home.checkAll' => 'I-check Lahat',
			'home.tracked' => 'Binabantayan',
			'home.priceDrops' => 'Bumaba ang Presyo',
			'home.lastCheck' => 'Huling Check',
			'home.filterAll' => 'Lahat',
			'home.filterActive' => 'Aktibo',
			'home.filterPriceDropped' => 'Bumaba',
			'home.filterTargetHit' => 'Naabot ang Target',
			'home.filterErrors' => 'May Error',
			'home.filterPaused' => 'Naka-pause',
			'home.trackProduct' => 'Subaybayan ang Produkto',
			'home.trackFirstProduct' => 'Subaybayan ang Unang Produkto',
			'home.resetFilters' => 'I-reset ang Filters',
			'home.emptyTitle' => 'Handa na ang iyong watchlist',
			'home.emptyBody' => 'Magdagdag ng link ng tindahan at i-tap ang presyo sa page upang simulan ang pribadong pagbabantay sa device.',
			'home.noMatchTitle' => 'Walang tugmang item',
			'home.noMatchBody' => 'Subukang palitan ang filter o i-clear ang kasalukuyang pinili.',
			'home.checking' => 'Sine-check...',
			'trackSheet.title' => 'Subaybayan ang Produkto',
			'trackSheet.subtitle' => 'Ilagay o i-paste ang link ng produkto upang buksan ang page at piliin ang presyo.',
			'trackSheet.urlLabel' => 'URL ng Produkto',
			'trackSheet.pasteFromClipboard' => 'I-paste mula sa Clipboard',
			'trackSheet.continueLabel' => 'Magpatuloy',
			'trackSheet.clearUrl' => 'I-clear ang URL',
			'trackSheet.invalidUrl' => 'Maglagay ng wastong http:// o https:// na URL',
			'trackSheet.emptyClipboard' => 'Walang link sa clipboard.',
			'settings.title' => 'Settings',
			'settings.appearance' => 'Hitsura',
			'settings.theme' => 'Tema',
			'settings.themeSystem' => 'System',
			'settings.themeLight' => 'Maliwanag',
			'settings.themeDark' => 'Madilim',
			'settings.dynamicColors' => 'Dynamic Colors',
			'settings.dynamicColorsSubtitle' => 'Itugma sa kulay ng wallpaper kung suportado',
			'settings.accentTone' => 'Accent Tone',
			'settings.language' => 'Wika',
			'settings.displaySize' => 'Laki ng Display (DPI)',
			'settings.displaySizeSubtitle' => 'Baguhin ang sukat ng buong interface ng app',
			'settings.trackingNotifications' => 'Pagbabantay at Notifications',
			'settings.checkInterval' => 'Dalas ng Pag-check',
			'settings.defaultCurrency' => 'Default na Salapi',
			'settings.lastBackgroundSweep' => 'Huling Background Check',
			'settings.noSweepYet' => 'Wala pang naitalang background check',
			'settings.headsUpPriceRises' => 'Alarma kapag Tumaas ang Presyo',
			'settings.headsUpSubtitle' => 'Magpakita ng priority pop-up banners',
			'settings.desktopWebView' => 'Default na Desktop WebView',
			'settings.desktopWebViewSubtitle' => 'Gamitin ang desktop Chrome user-agent',
			'settings.adBlocker' => 'Ad Blocker',
			'settings.quietHours' => 'Tahimik na Oras',
			'settings.organizationApp' => 'Organisasyon at App',
			'settings.manageTags' => 'Pamahalaan ang Tags',
			'settings.backupRestore' => 'Backup at Restore',
			'settings.recentlyDeleted' => 'Kamakailang Binura',
			'settings.permissions' => 'Mga Pahintulot',
			'settings.aboutTrackUp' => 'Tungkol sa TrackUp',
			'settings.autoCheckUpdates' => 'Awtomatikong suriin ang mga update',
			'settings.autoCheckUpdatesSubtitle' => 'Tingnan ang GitHub Releases kapag binuksan ang app',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'I-mute ang lahat ng alerto mula ${start} hanggang ${end}',
			'settings.quietHoursSheetDesc' => 'I-mute ang lahat ng notification at high-priority na alarm sa oras na ito.',
			'settings.quietHoursStart' => 'Oras ng Simula',
			'settings.quietHoursEnd' => 'Oras ng Tapos',
			'settings.saveQuietHours' => 'I-save ang Tahimik na Oras',
			'settings.quietHoursAllowAlarms' => 'Payagan ang High-Priority Alarms',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Magpatunog pa rin ng full-screen alarm sa Tahimik na Oras',
			'permissions.title' => 'Mga Pahintulot',
			'permissions.refreshStatus' => 'I-refresh ang Status',
			'permissions.priceDropNotifications' => 'Price Drop Notifications',
			'permissions.priceDropNotificationsDesc' => 'Pinapayagan ang TrackUp na magpakita ng alerto kapag bumaba ang presyo o naabot ang target.',
			'permissions.enableNotifications' => 'I-enable ang Notifications',
			'permissions.granted' => 'Pinayagan',
			'permissions.unrestrictedBackgroundChecks' => 'Unrestricted Background Checks',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Binubuksan ang Android Battery Optimization upang mai-set ang TrackUp sa Unrestricted.',
			'permissions.openBatterySettings' => 'Buksan ang Battery Settings',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'Huling Background Check',
			'permissions.openSystemSettings' => 'Buksan ang System Settings',
			'permissions.alarmsReminders' => 'Mga Alarm at Paalala',
			'permissions.alarmsRemindersDesc' => 'Pinapayagan ang mga high-priority item na magpatunog agad ng alarm (sumusunod sa Tahimik na Oras).',
			'permissions.allowed' => 'Pinapayagan',
			'permissions.openAlarmSettings' => 'Buksan ang Settings ng Alarm',
			'permissions.fullScreenAlarms' => 'Mga Full-Screen na Alarm',
			'permissions.fullScreenAlarmsDesc' => 'Pinapayagan ang mga high-priority na alarm na lumabas nang full-screen sa lock screen at sa ibabaw ng ibang app.',
			'permissions.openFullScreenAlarmSettings' => 'Buksan ang Settings ng Full-Screen',
			'about.title' => 'Tungkol sa TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Isang open-source at pribadong price tracker na tumatakbo nang 100% sa iyong device. Walang account, walang ads, at walang pangongolekta ng data.',
			'about.builtBy' => 'Ginawa ni Burhanuddin Bohra',
			'about.version' => 'Bersyon',
			'about.diagnosticsDebug' => 'Diagnostics at Debug Tools',
			'about.sourceCode' => 'Source Code',
			'about.releasesUpdates' => 'Mga Release at Update',
			'about.releasesSubtitle' => 'Tingnan ang GitHub Releases para sa bagong APK',
			'about.reportBug' => 'Mag-report ng Bug o Humiling ng Feature',
			'about.reportBugSubtitle' => 'Magbukas ng issue sa GitHub',
			'about.license' => 'Lisensya',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'Mga Open-Source License',
			'about.openSourceLicensesSubtitle' => 'Tingnan ang mga abiso ng third-party packages',
			'about.openLinkError' => 'Hindi mabuksan ang link sa browser.',
			'about.checkForUpdates' => 'Maghanap ng mga Update',
			'about.checkingForUpdates' => 'Sinusuri ang GitHub Releases...',
			'about.upToDate' => 'Ginagamit mo na ang pinakabagong bersyon.',
			'about.updateCheckFailed' => 'Hindi masuri ang mga update sa ngayon.',
			'productDetails.current' => 'Kasalukuyan',
			'productDetails.target' => 'Target',
			'productDetails.notSet' => 'Hindi naka-set',
			'productDetails.lowest' => ({required Object range}) => 'Pinakamababa (${range})',
			'productDetails.highest' => ({required Object range}) => 'Pinakamataas (${range})',
			'productDetails.priceHistory' => 'Kasaysayan ng Presyo',
			'productDetails.watchLog' => 'Watch Log',
			'productDetails.checkNow' => 'I-check Ngayon',
			'productDetails.clearLog' => 'I-clear ang Log',
			'productDetails.watchLogCleared' => 'Na-clear na ang watch log.',
			'update.title' => 'May Bagong Update',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Ano ang Bago',
			'update.noReleaseNotes' => 'Mga pag-aayos ng bug at pagpapabuti ng bilis.',
			'update.updateNow' => 'I-update Ngayon',
			'update.downloadApk' => 'I-download ang APK',
			'update.downloading' => ({required Object percent}) => 'Dina-download ang APK... ${percent}%',
			'update.verifyingSha256' => 'Bine-verify ang SHA-256 checksum...',
			'update.startingInstaller' => 'Binubuksan ang Android installer...',
			'update.savedToDownloads' => ({required Object path}) => 'Nai-save sa ${path}',
			'update.installPermissionNeeded' => 'Payagan ang TrackUp na mag-install ng mga update sa mga setting ng Android, pagkatapos ay i-tap muli ang I-update Ngayon.',
			'update.openSettings' => 'Buksan ang Mga Setting',
			'update.skipVersion' => 'Laktawan ang bersyong ito',
			'update.viewOnGithub' => 'Tingnan sa GitHub',
			'update.cancelDownload' => 'Kanselahin',
			'update.downloadFailed' => ({required Object error}) => 'Nabigo ang update: ${error}',
			'alarm.title' => 'High-Priority na Alarm',
			'alarm.subtitleDefault' => 'Maglabas ng alarm alert (sumusunod sa Tahimik na Oras)',
			'alarm.subtitlePrice' => 'Alarm kapag nagbago ang presyo (sumusunod sa Tahimik na Oras)',
			'alarm.subtitleVisual' => 'Alarm sa malaking pagbabago ng larawan (sumusunod sa Tahimik na Oras)',
			'alarm.badge' => 'Alarm',
			'alarm.permissionSnackBar' => 'Payagan ang "Alarms and reminders" para sa TrackUp upang tumunog nang maayos ang mga alarm.',
			'visual.pickPrice' => 'Pumili ng Presyo',
			'visual.trackVisual' => 'Subaybayan ang Visual',
			'visual.badge' => 'Visual',
			'visual.visualWatch' => 'Visual watch',
			'visual.fullView' => 'Buong View',
			'visual.cropRegion' => 'Pumili ng Bahagi',
			'visual.cropHint' => 'I-drag ang kahon o mga sulok upang piliin ang babantayang bahagi.',
			'visual.scrollHint' => 'Mag-scroll sa bahaging gusto mong bantayan at i-capture.',
			'visual.capturing' => 'Kinukuha...',
			'visual.captureAndTrack' => 'I-capture at I-track',
			'visual.captureFailed' => 'Hindi makuha ang screenshot. Subukan muli.',
			'visual.confirmTitle' => 'Subaybayan ang Pagbabago ng Visual',
			'visual.watchName' => 'Pangalan',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Threshold ng Alert: ${percent}% pagbabago',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Mag-abiso kapag nagbago nang hindi bababa sa ${percent}% ang larawan.',
			'visual.thresholdLabel' => 'Threshold ng Visual Change',
			'visual.updateBaseline' => 'I-update ang Baseline',
			'visual.saveVisualWatch' => 'I-save ang Visual Watch',
			'visual.recaptureArea' => 'I-recapture ang Pahina / Bahagi',
			'visual.recaptureShort' => 'I-recapture',
			'visual.baseline' => 'Baseline',
			'visual.changedStatus' => ({required Object percent}) => 'Nagbago · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Walang pagbabago · ${percent}%',
			'visual.modeLabel' => 'Mode',
			'visual.lastDiffLabel' => 'Huling Diff',
			'visual.thresholdMetric' => 'Threshold',
			'visual.statusLabel' => 'Status',
			'visual.statusChanged' => 'Nagbago',
			'visual.statusUnchanged' => 'Walang pagbabago',
			'visual.diffTab' => 'Visual Diff',
			'visual.comparisonTitle' => 'Paghahambing ng Visual',
			'visual.viewOriginal' => 'Orihinal',
			'visual.viewLatest' => 'Pinakabago',
			'visual.viewBefore' => 'Dati',
			'visual.viewDiff' => 'Diff',
			'visual.noScreenshotYet' => 'Wala pang nakuhang screenshot.',
			'visual.noVisualChangeYet' => 'Wala pang naitalang pagbabago ng visual.',
			'visual.setAsBaseline' => 'Itakda bilang Baseline',
			'visual.baselineUpdated' => 'Na-update na ang baseline screenshot.',
			'visual.logChanged' => 'May nakitang pagbabago sa visual',
			'visual.logNoChangeSingle' => 'Walang pagbabago sa visual',
			'visual.logNoChangeMany' => ({required Object count}) => 'Walang pagbabago sa visual · ${count} check',
			'visual.notifBadge' => 'VISUAL',
			'visual.notifDetail' => ({required Object percent}) => 'Pagbabago sa visual (+${percent}%)',
			_ => null,
		};
	}
}
