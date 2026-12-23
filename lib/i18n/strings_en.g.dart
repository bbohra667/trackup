///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$languagePicker$en languagePicker = Translations$languagePicker$en.internal(_root);
	late final Translations$onboarding$en onboarding = Translations$onboarding$en.internal(_root);
	late final Translations$home$en home = Translations$home$en.internal(_root);
	late final Translations$trackSheet$en trackSheet = Translations$trackSheet$en.internal(_root);
	late final Translations$settings$en settings = Translations$settings$en.internal(_root);
	late final Translations$permissions$en permissions = Translations$permissions$en.internal(_root);
	late final Translations$about$en about = Translations$about$en.internal(_root);
	late final Translations$productDetails$en productDetails = Translations$productDetails$en.internal(_root);
	late final Translations$update$en update = Translations$update$en.internal(_root);
	late final Translations$alarm$en alarm = Translations$alarm$en.internal(_root);
	late final Translations$visual$en visual = Translations$visual$en.internal(_root);
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Continue'
	String get continueLabel => 'Continue';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Clear'
	String get clear => 'Clear';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Reset'
	String get reset => 'Reset';

	/// en: 'Paste'
	String get paste => 'Paste';
}

// Path: languagePicker
class Translations$languagePicker$en {
	Translations$languagePicker$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Select Language'
	String get title => 'Select Language';

	/// en: 'Search language or region...'
	String get searchHint => 'Search language or region...';

	/// en: 'Default'
	String get defaultBadge => 'Default';
}

// Path: onboarding
class Translations$onboarding$en {
	Translations$onboarding$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Get Started'
	String get getStarted => 'Get Started';

	/// en: 'Choose Your Language'
	String get languageTitle => 'Choose Your Language';

	/// en: 'Select your preferred language for TrackUp. English is set by default, and you can switch anytime in Settings.'
	String get languageBody => 'Select your preferred language for TrackUp. English is set by default, and you can switch anytime in Settings.';

	/// en: 'Change Language'
	String get chooseLanguage => 'Change Language';

	/// en: 'Private by Design'
	String get privateTitle => 'Private by Design';

	/// en: 'All price extraction, anomaly detection, and price history stay strictly on your device — no accounts or external servers.'
	String get privateBody => 'All price extraction, anomaly detection, and price history stay strictly on your device — no accounts or external servers.';

	/// en: 'Tap Any Price on Any Store'
	String get pickerTitle => 'Tap Any Price on Any Store';

	/// en: 'Browse directly inside TrackUp, dismiss cookie popups automatically, and tap the price tag to capture its resilient selector.'
	String get pickerBody => 'Browse directly inside TrackUp, dismiss cookie popups automatically, and tap the price tag to capture its resilient selector.';

	/// en: 'Smart Charts & Quarantine Protection'
	String get chartsTitle => 'Smart Charts & Quarantine Protection';

	/// en: 'Explore 365-day price trends and target thresholds while suspicious drops are verified automatically before alerting you.'
	String get chartsBody => 'Explore 365-day price trends and target thresholds while suspicious drops are verified automatically before alerting you.';

	/// en: 'Instant Alerts with Quiet Hours'
	String get alertsTitle => 'Instant Alerts with Quiet Hours';

	/// en: 'Get notified when prices drop, hit your target, or restock — with configurable quiet hours and visual PNG deal card sharing.'
	String get alertsBody => 'Get notified when prices drop, hit your target, or restock — with configurable quiet hours and visual PNG deal card sharing.';

	/// en: '100% Open Source & Unlimited'
	String get openSourceTitle => '100% Open Source & Unlimited';

	/// en: 'No subscriptions, no paywalls, no ads, and no item limits. Every feature in TrackUp is completely free for everyone.'
	String get openSourceBody => 'No subscriptions, no paywalls, no ads, and no item limits. Every feature in TrackUp is completely free for everyone.';

	/// en: 'Allow Price Drop Alerts'
	String get notificationsTitle => 'Allow Price Drop Alerts';

	/// en: 'Enable notifications so TrackUp can alert you the moment a tracked price drops, hits your target, or comes back in stock.'
	String get notificationsBody => 'Enable notifications so TrackUp can alert you the moment a tracked price drops, hits your target, or comes back in stock.';

	/// en: 'Allow Notifications'
	String get allowNotifications => 'Allow Notifications';

	/// en: 'Notifications Enabled'
	String get notificationsEnabled => 'Notifications Enabled';

	/// en: 'Unrestricted Background Checks'
	String get batteryTitle => 'Unrestricted Background Checks';

	/// en: 'Set TrackUp to Unrestricted in Android Battery Optimization so scheduled price checks keep running reliably in the background.'
	String get batteryBody => 'Set TrackUp to Unrestricted in Android Battery Optimization so scheduled price checks keep running reliably in the background.';

	/// en: 'Open Battery Settings'
	String get openBatterySettings => 'Open Battery Settings';

	/// en: 'Battery Unrestricted'
	String get batteryUnrestricted => 'Battery Unrestricted';
}

// Path: home
class Translations$home$en {
	Translations$home$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'TrackUp'
	String get title => 'TrackUp';

	/// en: 'Folder View'
	String get folderView => 'Folder View';

	/// en: 'List View'
	String get listView => 'List View';

	/// en: 'Sort Watchlist'
	String get sortWatchlist => 'Sort Watchlist';

	/// en: 'Notifications'
	String get notifications => 'Notifications';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Clear Selection'
	String get clearSelection => 'Clear Selection';

	/// en: 'Back to Folders'
	String get backToFolders => 'Back to Folders';

	/// en: 'Select All'
	String get selectAll => 'Select All';

	/// en: 'Pause Selected'
	String get pauseSelected => 'Pause Selected';

	/// en: 'Resume Selected'
	String get resumeSelected => 'Resume Selected';

	/// en: 'Delete Selected'
	String get deleteSelected => 'Delete Selected';

	/// en: 'Total Saved'
	String get totalSaved => 'Total Saved';

	/// en: 'Check All'
	String get checkAll => 'Check All';

	/// en: 'Tracked'
	String get tracked => 'Tracked';

	/// en: 'Price Drops'
	String get priceDrops => 'Price Drops';

	/// en: 'Last Check'
	String get lastCheck => 'Last Check';

	/// en: 'All'
	String get filterAll => 'All';

	/// en: 'Active'
	String get filterActive => 'Active';

	/// en: 'Price Dropped'
	String get filterPriceDropped => 'Price Dropped';

	/// en: 'Target Hit'
	String get filterTargetHit => 'Target Hit';

	/// en: 'Errors'
	String get filterErrors => 'Errors';

	/// en: 'Paused'
	String get filterPaused => 'Paused';

	/// en: 'Track Product'
	String get trackProduct => 'Track Product';

	/// en: 'Track First Product'
	String get trackFirstProduct => 'Track First Product';

	/// en: 'Reset Filters'
	String get resetFilters => 'Reset Filters';

	/// en: 'Your watchlist is ready'
	String get emptyTitle => 'Your watchlist is ready';

	/// en: 'Add any store link and tap the price on the page to start private, on-device price monitoring.'
	String get emptyBody => 'Add any store link and tap the price on the page to start private, on-device price monitoring.';

	/// en: 'No matching items'
	String get noMatchTitle => 'No matching items';

	/// en: 'Try switching filters or clearing your active selection.'
	String get noMatchBody => 'Try switching filters or clearing your active selection.';

	/// en: 'Checking...'
	String get checking => 'Checking...';
}

// Path: trackSheet
class Translations$trackSheet$en {
	Translations$trackSheet$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Track Product'
	String get title => 'Track Product';

	/// en: 'Enter or paste any store product link to load the page and pick the price.'
	String get subtitle => 'Enter or paste any store product link to load the page and pick the price.';

	/// en: 'Product URL'
	String get urlLabel => 'Product URL';

	/// en: 'Paste from Clipboard'
	String get pasteFromClipboard => 'Paste from Clipboard';

	/// en: 'Continue'
	String get continueLabel => 'Continue';

	/// en: 'Clear URL'
	String get clearUrl => 'Clear URL';

	/// en: 'Enter a valid http:// or https:// product URL'
	String get invalidUrl => 'Enter a valid http:// or https:// product URL';

	/// en: 'Clipboard does not contain a link.'
	String get emptyClipboard => 'Clipboard does not contain a link.';
}

// Path: settings
class Translations$settings$en {
	Translations$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settings'
	String get title => 'Settings';

	/// en: 'Appearance'
	String get appearance => 'Appearance';

	/// en: 'Theme'
	String get theme => 'Theme';

	/// en: 'System'
	String get themeSystem => 'System';

	/// en: 'Light'
	String get themeLight => 'Light';

	/// en: 'Dark'
	String get themeDark => 'Dark';

	/// en: 'Dynamic Colors'
	String get dynamicColors => 'Dynamic Colors';

	/// en: 'Match wallpaper palette when supported'
	String get dynamicColorsSubtitle => 'Match wallpaper palette when supported';

	/// en: 'Accent Tone'
	String get accentTone => 'Accent Tone';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'Display Size (DPI)'
	String get displaySize => 'Display Size (DPI)';

	/// en: 'Resize the entire app interface'
	String get displaySizeSubtitle => 'Resize the entire app interface';

	/// en: 'Tracking & Notifications'
	String get trackingNotifications => 'Tracking & Notifications';

	/// en: 'Check Interval'
	String get checkInterval => 'Check Interval';

	/// en: 'Default Currency'
	String get defaultCurrency => 'Default Currency';

	/// en: 'Last Background Sweep'
	String get lastBackgroundSweep => 'Last Background Sweep';

	/// en: 'No background sweep recorded yet'
	String get noSweepYet => 'No background sweep recorded yet';

	/// en: 'Heads-Up for Price Rises'
	String get headsUpPriceRises => 'Heads-Up for Price Rises';

	/// en: 'Show priority pop-up banners'
	String get headsUpSubtitle => 'Show priority pop-up banners';

	/// en: 'Desktop WebView Default'
	String get desktopWebView => 'Desktop WebView Default';

	/// en: 'Use desktop Chrome user-agent'
	String get desktopWebViewSubtitle => 'Use desktop Chrome user-agent';

	/// en: 'Ad Blocker'
	String get adBlocker => 'Ad Blocker';

	/// en: 'Quiet Hours'
	String get quietHours => 'Quiet Hours';

	/// en: 'Organization & App'
	String get organizationApp => 'Organization & App';

	/// en: 'Manage Tags'
	String get manageTags => 'Manage Tags';

	/// en: 'Backup & Restore'
	String get backupRestore => 'Backup & Restore';

	/// en: 'Recently Deleted'
	String get recentlyDeleted => 'Recently Deleted';

	/// en: 'Permissions'
	String get permissions => 'Permissions';

	/// en: 'About TrackUp'
	String get aboutTrackUp => 'About TrackUp';

	/// en: 'Auto-Check for Updates'
	String get autoCheckUpdates => 'Auto-Check for Updates';

	/// en: 'Check GitHub Releases when opening the app'
	String get autoCheckUpdatesSubtitle => 'Check GitHub Releases when opening the app';

	/// en: 'Silence all alerts from $start to $end'
	String quietHoursSubtitle({required Object start, required Object end}) => 'Silence all alerts from ${start} to ${end}';

	/// en: 'Mute all notifications and high-priority alarms during this window.'
	String get quietHoursSheetDesc => 'Mute all notifications and high-priority alarms during this window.';

	/// en: 'Start Time'
	String get quietHoursStart => 'Start Time';

	/// en: 'End Time'
	String get quietHoursEnd => 'End Time';

	/// en: 'Save Quiet Hours'
	String get saveQuietHours => 'Save Quiet Hours';

	/// en: 'Allow High-Priority Alarms'
	String get quietHoursAllowAlarms => 'Allow High-Priority Alarms';

	/// en: 'Still ring full-screen alarms during Quiet Hours'
	String get quietHoursAllowAlarmsSubtitle => 'Still ring full-screen alarms during Quiet Hours';
}

// Path: permissions
class Translations$permissions$en {
	Translations$permissions$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Permissions'
	String get title => 'Permissions';

	/// en: 'Refresh Status'
	String get refreshStatus => 'Refresh Status';

	/// en: 'Price Drop Notifications'
	String get priceDropNotifications => 'Price Drop Notifications';

	/// en: 'Allows TrackUp to pop heads-up banners when prices drop or reach your target.'
	String get priceDropNotificationsDesc => 'Allows TrackUp to pop heads-up banners when prices drop or reach your target.';

	/// en: 'Enable Notifications'
	String get enableNotifications => 'Enable Notifications';

	/// en: 'Granted'
	String get granted => 'Granted';

	/// en: 'Unrestricted Background Checks'
	String get unrestrictedBackgroundChecks => 'Unrestricted Background Checks';

	/// en: 'Opens Android Battery Optimization settings so you can set TrackUp to Unrestricted.'
	String get unrestrictedBackgroundChecksDesc => 'Opens Android Battery Optimization settings so you can set TrackUp to Unrestricted.';

	/// en: 'Open Battery Settings'
	String get openBatterySettings => 'Open Battery Settings';

	/// en: 'Unrestricted'
	String get unrestricted => 'Unrestricted';

	/// en: 'Last Background Sweep'
	String get lastBackgroundSweep => 'Last Background Sweep';

	/// en: 'Open System Settings'
	String get openSystemSettings => 'Open System Settings';

	/// en: 'Alarms & Reminders'
	String get alarmsReminders => 'Alarms & Reminders';

	/// en: 'Allows high-priority items to trigger alarm-style alerts immediately (respects Quiet Hours).'
	String get alarmsRemindersDesc => 'Allows high-priority items to trigger alarm-style alerts immediately (respects Quiet Hours).';

	/// en: 'Allowed'
	String get allowed => 'Allowed';

	/// en: 'Open Alarm Settings'
	String get openAlarmSettings => 'Open Alarm Settings';

	/// en: 'Full-Screen Alarms'
	String get fullScreenAlarms => 'Full-Screen Alarms';

	/// en: 'Allows high-priority alarms to appear full-screen on the lock screen and over other open apps.'
	String get fullScreenAlarmsDesc => 'Allows high-priority alarms to appear full-screen on the lock screen and over other open apps.';

	/// en: 'Open Full-Screen Settings'
	String get openFullScreenAlarmSettings => 'Open Full-Screen Settings';
}

// Path: about
class Translations$about$en {
	Translations$about$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'About TrackUp'
	String get title => 'About TrackUp';

	/// en: 'TrackUp'
	String get appName => 'TrackUp';

	/// en: 'A completely open-source, private price tracker running 100% on your device. No accounts, no ads, no paywalls, and no data collection.'
	String get description => 'A completely open-source, private price tracker running 100% on your device. No accounts, no ads, no paywalls, and no data collection.';

	/// en: 'Built by Burhanuddin Bohra'
	String get builtBy => 'Built by Burhanuddin Bohra';

	/// en: 'Version'
	String get version => 'Version';

	/// en: 'Diagnostics & Debug Tools'
	String get diagnosticsDebug => 'Diagnostics & Debug Tools';

	/// en: 'Source Code'
	String get sourceCode => 'Source Code';

	/// en: 'Releases & Updates'
	String get releasesUpdates => 'Releases & Updates';

	/// en: 'Check GitHub Releases for new APKs'
	String get releasesSubtitle => 'Check GitHub Releases for new APKs';

	/// en: 'Report a Bug or Request Feature'
	String get reportBug => 'Report a Bug or Request Feature';

	/// en: 'Open an issue on GitHub'
	String get reportBugSubtitle => 'Open an issue on GitHub';

	/// en: 'License'
	String get license => 'License';

	/// en: 'Apache License 2.0'
	String get licenseSubtitle => 'Apache License 2.0';

	/// en: 'Open-Source Licenses'
	String get openSourceLicenses => 'Open-Source Licenses';

	/// en: 'View third-party package notices'
	String get openSourceLicensesSubtitle => 'View third-party package notices';

	/// en: 'Could not open link in browser.'
	String get openLinkError => 'Could not open link in browser.';

	/// en: 'Check for Updates'
	String get checkForUpdates => 'Check for Updates';

	/// en: 'Checking GitHub Releases...'
	String get checkingForUpdates => 'Checking GitHub Releases...';

	/// en: 'You're already on the latest version.'
	String get upToDate => 'You\'re already on the latest version.';

	/// en: 'Could not check for updates right now.'
	String get updateCheckFailed => 'Could not check for updates right now.';
}

// Path: productDetails
class Translations$productDetails$en {
	Translations$productDetails$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Current'
	String get current => 'Current';

	/// en: 'Target'
	String get target => 'Target';

	/// en: 'Not set'
	String get notSet => 'Not set';

	/// en: 'Lowest ($range)'
	String lowest({required Object range}) => 'Lowest (${range})';

	/// en: 'Highest ($range)'
	String highest({required Object range}) => 'Highest (${range})';

	/// en: 'Price History'
	String get priceHistory => 'Price History';

	/// en: 'Watch Log'
	String get watchLog => 'Watch Log';

	/// en: 'Check Now'
	String get checkNow => 'Check Now';

	/// en: 'Clear Log'
	String get clearLog => 'Clear Log';

	/// en: 'Watch log cleared.'
	String get watchLogCleared => 'Watch log cleared.';
}

// Path: update
class Translations$update$en {
	Translations$update$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Update Available'
	String get title => 'Update Available';

	/// en: 'v$current → v$latest'
	String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';

	/// en: 'What's New'
	String get whatsNew => 'What\'s New';

	/// en: 'Bug fixes and performance improvements.'
	String get noReleaseNotes => 'Bug fixes and performance improvements.';

	/// en: 'Update Now'
	String get updateNow => 'Update Now';

	/// en: 'Download APK'
	String get downloadApk => 'Download APK';

	/// en: 'Downloading APK... $percent%'
	String downloading({required Object percent}) => 'Downloading APK... ${percent}%';

	/// en: 'Verifying SHA-256 checksum...'
	String get verifyingSha256 => 'Verifying SHA-256 checksum...';

	/// en: 'Opening Android installer...'
	String get startingInstaller => 'Opening Android installer...';

	/// en: 'Saved to $path'
	String savedToDownloads({required Object path}) => 'Saved to ${path}';

	/// en: 'Allow TrackUp to install updates in Android settings, then tap Update Now again.'
	String get installPermissionNeeded => 'Allow TrackUp to install updates in Android settings, then tap Update Now again.';

	/// en: 'Open Settings'
	String get openSettings => 'Open Settings';

	/// en: 'Skip this version'
	String get skipVersion => 'Skip this version';

	/// en: 'View on GitHub'
	String get viewOnGithub => 'View on GitHub';

	/// en: 'Cancel'
	String get cancelDownload => 'Cancel';

	/// en: 'Update failed: $error'
	String downloadFailed({required Object error}) => 'Update failed: ${error}';
}

// Path: alarm
class Translations$alarm$en {
	Translations$alarm$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'High-Priority Alarm'
	String get title => 'High-Priority Alarm';

	/// en: 'Trigger alarm-style alert (respects Quiet Hours)'
	String get subtitleDefault => 'Trigger alarm-style alert (respects Quiet Hours)';

	/// en: 'Alarm alert on price changes (respects Quiet Hours)'
	String get subtitlePrice => 'Alarm alert on price changes (respects Quiet Hours)';

	/// en: 'Alarm alert on significant visual change (respects Quiet Hours)'
	String get subtitleVisual => 'Alarm alert on significant visual change (respects Quiet Hours)';

	/// en: 'Alarm'
	String get badge => 'Alarm';

	/// en: 'Allow "Alarms and reminders" for TrackUp so high-priority alarms can ring reliably.'
	String get permissionSnackBar => 'Allow "Alarms and reminders" for TrackUp so high-priority alarms can ring reliably.';
}

// Path: visual
class Translations$visual$en {
	Translations$visual$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Pick Price'
	String get pickPrice => 'Pick Price';

	/// en: 'Track Visual'
	String get trackVisual => 'Track Visual';

	/// en: 'Visual'
	String get badge => 'Visual';

	/// en: 'Visual watch'
	String get visualWatch => 'Visual watch';

	/// en: 'Full View'
	String get fullView => 'Full View';

	/// en: 'Crop Region'
	String get cropRegion => 'Crop Region';

	/// en: 'Drag the box or corners to frame the area to watch.'
	String get cropHint => 'Drag the box or corners to frame the area to watch.';

	/// en: 'Scroll to the section you want to monitor, then capture.'
	String get scrollHint => 'Scroll to the section you want to monitor, then capture.';

	/// en: 'Capturing...'
	String get capturing => 'Capturing...';

	/// en: 'Capture & Track'
	String get captureAndTrack => 'Capture & Track';

	/// en: 'Could not capture screenshot. Try again.'
	String get captureFailed => 'Could not capture screenshot. Try again.';

	/// en: 'Track Visual Changes'
	String get confirmTitle => 'Track Visual Changes';

	/// en: 'Watch Name'
	String get watchName => 'Watch Name';

	/// en: 'Alert Threshold: $percent% visual change'
	String alertThresholdTitle({required Object percent}) => 'Alert Threshold: ${percent}% visual change';

	/// en: 'Notify when at least $percent% of the captured area changes.'
	String alertThresholdSubtitle({required Object percent}) => 'Notify when at least ${percent}% of the captured area changes.';

	/// en: 'Visual Change Threshold'
	String get thresholdLabel => 'Visual Change Threshold';

	/// en: 'Update Baseline'
	String get updateBaseline => 'Update Baseline';

	/// en: 'Save Visual Watch'
	String get saveVisualWatch => 'Save Visual Watch';

	/// en: 'Re-capture Page / Region'
	String get recaptureArea => 'Re-capture Page / Region';

	/// en: 'Re-capture'
	String get recaptureShort => 'Re-capture';

	/// en: 'Baseline'
	String get baseline => 'Baseline';

	/// en: 'Changed · $percent%'
	String changedStatus({required Object percent}) => 'Changed · ${percent}%';

	/// en: 'No change · $percent%'
	String noChangeStatus({required Object percent}) => 'No change · ${percent}%';

	/// en: 'Mode'
	String get modeLabel => 'Mode';

	/// en: 'Last Diff'
	String get lastDiffLabel => 'Last Diff';

	/// en: 'Threshold'
	String get thresholdMetric => 'Threshold';

	/// en: 'Status'
	String get statusLabel => 'Status';

	/// en: 'Changed'
	String get statusChanged => 'Changed';

	/// en: 'Unchanged'
	String get statusUnchanged => 'Unchanged';

	/// en: 'Visual Diff'
	String get diffTab => 'Visual Diff';

	/// en: 'Visual Comparison'
	String get comparisonTitle => 'Visual Comparison';

	/// en: 'Original'
	String get viewOriginal => 'Original';

	/// en: 'Latest'
	String get viewLatest => 'Latest';

	/// en: 'Before'
	String get viewBefore => 'Before';

	/// en: 'Diff'
	String get viewDiff => 'Diff';

	/// en: 'No screenshot captured yet.'
	String get noScreenshotYet => 'No screenshot captured yet.';

	/// en: 'No visual change recorded yet.'
	String get noVisualChangeYet => 'No visual change recorded yet.';

	/// en: 'Set as Baseline'
	String get setAsBaseline => 'Set as Baseline';

	/// en: 'Updated baseline screenshot.'
	String get baselineUpdated => 'Updated baseline screenshot.';

	/// en: 'Visual change detected'
	String get logChanged => 'Visual change detected';

	/// en: 'No visual change'
	String get logNoChangeSingle => 'No visual change';

	/// en: 'No visual change · $count checks'
	String logNoChangeMany({required Object count}) => 'No visual change · ${count} checks';

	/// en: 'VISUAL'
	String get notifBadge => 'VISUAL';

	/// en: 'Visual change (+$percent%)'
	String notifDetail({required Object percent}) => 'Visual change (+${percent}%)';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Cancel',
			'common.save' => 'Save',
			'common.continueLabel' => 'Continue',
			'common.close' => 'Close',
			'common.search' => 'Search',
			'common.clear' => 'Clear',
			'common.done' => 'Done',
			'common.reset' => 'Reset',
			'common.paste' => 'Paste',
			'languagePicker.title' => 'Select Language',
			'languagePicker.searchHint' => 'Search language or region...',
			'languagePicker.defaultBadge' => 'Default',
			'onboarding.skip' => 'Skip',
			'onboarding.next' => 'Next',
			'onboarding.getStarted' => 'Get Started',
			'onboarding.languageTitle' => 'Choose Your Language',
			'onboarding.languageBody' => 'Select your preferred language for TrackUp. English is set by default, and you can switch anytime in Settings.',
			'onboarding.chooseLanguage' => 'Change Language',
			'onboarding.privateTitle' => 'Private by Design',
			'onboarding.privateBody' => 'All price extraction, anomaly detection, and price history stay strictly on your device — no accounts or external servers.',
			'onboarding.pickerTitle' => 'Tap Any Price on Any Store',
			'onboarding.pickerBody' => 'Browse directly inside TrackUp, dismiss cookie popups automatically, and tap the price tag to capture its resilient selector.',
			'onboarding.chartsTitle' => 'Smart Charts & Quarantine Protection',
			'onboarding.chartsBody' => 'Explore 365-day price trends and target thresholds while suspicious drops are verified automatically before alerting you.',
			'onboarding.alertsTitle' => 'Instant Alerts with Quiet Hours',
			'onboarding.alertsBody' => 'Get notified when prices drop, hit your target, or restock — with configurable quiet hours and visual PNG deal card sharing.',
			'onboarding.openSourceTitle' => '100% Open Source & Unlimited',
			'onboarding.openSourceBody' => 'No subscriptions, no paywalls, no ads, and no item limits. Every feature in TrackUp is completely free for everyone.',
			'onboarding.notificationsTitle' => 'Allow Price Drop Alerts',
			'onboarding.notificationsBody' => 'Enable notifications so TrackUp can alert you the moment a tracked price drops, hits your target, or comes back in stock.',
			'onboarding.allowNotifications' => 'Allow Notifications',
			'onboarding.notificationsEnabled' => 'Notifications Enabled',
			'onboarding.batteryTitle' => 'Unrestricted Background Checks',
			'onboarding.batteryBody' => 'Set TrackUp to Unrestricted in Android Battery Optimization so scheduled price checks keep running reliably in the background.',
			'onboarding.openBatterySettings' => 'Open Battery Settings',
			'onboarding.batteryUnrestricted' => 'Battery Unrestricted',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Folder View',
			'home.listView' => 'List View',
			'home.sortWatchlist' => 'Sort Watchlist',
			'home.notifications' => 'Notifications',
			'home.settings' => 'Settings',
			'home.search' => 'Search',
			'home.clearSelection' => 'Clear Selection',
			'home.backToFolders' => 'Back to Folders',
			'home.selectAll' => 'Select All',
			'home.pauseSelected' => 'Pause Selected',
			'home.resumeSelected' => 'Resume Selected',
			'home.deleteSelected' => 'Delete Selected',
			'home.totalSaved' => 'Total Saved',
			'home.checkAll' => 'Check All',
			'home.tracked' => 'Tracked',
			'home.priceDrops' => 'Price Drops',
			'home.lastCheck' => 'Last Check',
			'home.filterAll' => 'All',
			'home.filterActive' => 'Active',
			'home.filterPriceDropped' => 'Price Dropped',
			'home.filterTargetHit' => 'Target Hit',
			'home.filterErrors' => 'Errors',
			'home.filterPaused' => 'Paused',
			'home.trackProduct' => 'Track Product',
			'home.trackFirstProduct' => 'Track First Product',
			'home.resetFilters' => 'Reset Filters',
			'home.emptyTitle' => 'Your watchlist is ready',
			'home.emptyBody' => 'Add any store link and tap the price on the page to start private, on-device price monitoring.',
			'home.noMatchTitle' => 'No matching items',
			'home.noMatchBody' => 'Try switching filters or clearing your active selection.',
			'home.checking' => 'Checking...',
			'trackSheet.title' => 'Track Product',
			'trackSheet.subtitle' => 'Enter or paste any store product link to load the page and pick the price.',
			'trackSheet.urlLabel' => 'Product URL',
			'trackSheet.pasteFromClipboard' => 'Paste from Clipboard',
			'trackSheet.continueLabel' => 'Continue',
			'trackSheet.clearUrl' => 'Clear URL',
			'trackSheet.invalidUrl' => 'Enter a valid http:// or https:// product URL',
			'trackSheet.emptyClipboard' => 'Clipboard does not contain a link.',
			'settings.title' => 'Settings',
			'settings.appearance' => 'Appearance',
			'settings.theme' => 'Theme',
			'settings.themeSystem' => 'System',
			'settings.themeLight' => 'Light',
			'settings.themeDark' => 'Dark',
			'settings.dynamicColors' => 'Dynamic Colors',
			'settings.dynamicColorsSubtitle' => 'Match wallpaper palette when supported',
			'settings.accentTone' => 'Accent Tone',
			'settings.language' => 'Language',
			'settings.displaySize' => 'Display Size (DPI)',
			'settings.displaySizeSubtitle' => 'Resize the entire app interface',
			'settings.trackingNotifications' => 'Tracking & Notifications',
			'settings.checkInterval' => 'Check Interval',
			'settings.defaultCurrency' => 'Default Currency',
			'settings.lastBackgroundSweep' => 'Last Background Sweep',
			'settings.noSweepYet' => 'No background sweep recorded yet',
			'settings.headsUpPriceRises' => 'Heads-Up for Price Rises',
			'settings.headsUpSubtitle' => 'Show priority pop-up banners',
			'settings.desktopWebView' => 'Desktop WebView Default',
			'settings.desktopWebViewSubtitle' => 'Use desktop Chrome user-agent',
			'settings.adBlocker' => 'Ad Blocker',
			'settings.quietHours' => 'Quiet Hours',
			'settings.organizationApp' => 'Organization & App',
			'settings.manageTags' => 'Manage Tags',
			'settings.backupRestore' => 'Backup & Restore',
			'settings.recentlyDeleted' => 'Recently Deleted',
			'settings.permissions' => 'Permissions',
			'settings.aboutTrackUp' => 'About TrackUp',
			'settings.autoCheckUpdates' => 'Auto-Check for Updates',
			'settings.autoCheckUpdatesSubtitle' => 'Check GitHub Releases when opening the app',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Silence all alerts from ${start} to ${end}',
			'settings.quietHoursSheetDesc' => 'Mute all notifications and high-priority alarms during this window.',
			'settings.quietHoursStart' => 'Start Time',
			'settings.quietHoursEnd' => 'End Time',
			'settings.saveQuietHours' => 'Save Quiet Hours',
			'settings.quietHoursAllowAlarms' => 'Allow High-Priority Alarms',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Still ring full-screen alarms during Quiet Hours',
			'permissions.title' => 'Permissions',
			'permissions.refreshStatus' => 'Refresh Status',
			'permissions.priceDropNotifications' => 'Price Drop Notifications',
			'permissions.priceDropNotificationsDesc' => 'Allows TrackUp to pop heads-up banners when prices drop or reach your target.',
			'permissions.enableNotifications' => 'Enable Notifications',
			'permissions.granted' => 'Granted',
			'permissions.unrestrictedBackgroundChecks' => 'Unrestricted Background Checks',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Opens Android Battery Optimization settings so you can set TrackUp to Unrestricted.',
			'permissions.openBatterySettings' => 'Open Battery Settings',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'Last Background Sweep',
			'permissions.openSystemSettings' => 'Open System Settings',
			'permissions.alarmsReminders' => 'Alarms & Reminders',
			'permissions.alarmsRemindersDesc' => 'Allows high-priority items to trigger alarm-style alerts immediately (respects Quiet Hours).',
			'permissions.allowed' => 'Allowed',
			'permissions.openAlarmSettings' => 'Open Alarm Settings',
			'permissions.fullScreenAlarms' => 'Full-Screen Alarms',
			'permissions.fullScreenAlarmsDesc' => 'Allows high-priority alarms to appear full-screen on the lock screen and over other open apps.',
			'permissions.openFullScreenAlarmSettings' => 'Open Full-Screen Settings',
			'about.title' => 'About TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'A completely open-source, private price tracker running 100% on your device. No accounts, no ads, no paywalls, and no data collection.',
			'about.builtBy' => 'Built by Burhanuddin Bohra',
			'about.version' => 'Version',
			'about.diagnosticsDebug' => 'Diagnostics & Debug Tools',
			'about.sourceCode' => 'Source Code',
			'about.releasesUpdates' => 'Releases & Updates',
			'about.releasesSubtitle' => 'Check GitHub Releases for new APKs',
			'about.reportBug' => 'Report a Bug or Request Feature',
			'about.reportBugSubtitle' => 'Open an issue on GitHub',
			'about.license' => 'License',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'Open-Source Licenses',
			'about.openSourceLicensesSubtitle' => 'View third-party package notices',
			'about.openLinkError' => 'Could not open link in browser.',
			'about.checkForUpdates' => 'Check for Updates',
			'about.checkingForUpdates' => 'Checking GitHub Releases...',
			'about.upToDate' => 'You\'re already on the latest version.',
			'about.updateCheckFailed' => 'Could not check for updates right now.',
			'productDetails.current' => 'Current',
			'productDetails.target' => 'Target',
			'productDetails.notSet' => 'Not set',
			'productDetails.lowest' => ({required Object range}) => 'Lowest (${range})',
			'productDetails.highest' => ({required Object range}) => 'Highest (${range})',
			'productDetails.priceHistory' => 'Price History',
			'productDetails.watchLog' => 'Watch Log',
			'productDetails.checkNow' => 'Check Now',
			'productDetails.clearLog' => 'Clear Log',
			'productDetails.watchLogCleared' => 'Watch log cleared.',
			'update.title' => 'Update Available',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'What\'s New',
			'update.noReleaseNotes' => 'Bug fixes and performance improvements.',
			'update.updateNow' => 'Update Now',
			'update.downloadApk' => 'Download APK',
			'update.downloading' => ({required Object percent}) => 'Downloading APK... ${percent}%',
			'update.verifyingSha256' => 'Verifying SHA-256 checksum...',
			'update.startingInstaller' => 'Opening Android installer...',
			'update.savedToDownloads' => ({required Object path}) => 'Saved to ${path}',
			'update.installPermissionNeeded' => 'Allow TrackUp to install updates in Android settings, then tap Update Now again.',
			'update.openSettings' => 'Open Settings',
			'update.skipVersion' => 'Skip this version',
			'update.viewOnGithub' => 'View on GitHub',
			'update.cancelDownload' => 'Cancel',
			'update.downloadFailed' => ({required Object error}) => 'Update failed: ${error}',
			'alarm.title' => 'High-Priority Alarm',
			'alarm.subtitleDefault' => 'Trigger alarm-style alert (respects Quiet Hours)',
			'alarm.subtitlePrice' => 'Alarm alert on price changes (respects Quiet Hours)',
			'alarm.subtitleVisual' => 'Alarm alert on significant visual change (respects Quiet Hours)',
			'alarm.badge' => 'Alarm',
			'alarm.permissionSnackBar' => 'Allow "Alarms and reminders" for TrackUp so high-priority alarms can ring reliably.',
			'visual.pickPrice' => 'Pick Price',
			'visual.trackVisual' => 'Track Visual',
			'visual.badge' => 'Visual',
			'visual.visualWatch' => 'Visual watch',
			'visual.fullView' => 'Full View',
			'visual.cropRegion' => 'Crop Region',
			'visual.cropHint' => 'Drag the box or corners to frame the area to watch.',
			'visual.scrollHint' => 'Scroll to the section you want to monitor, then capture.',
			'visual.capturing' => 'Capturing...',
			'visual.captureAndTrack' => 'Capture & Track',
			'visual.captureFailed' => 'Could not capture screenshot. Try again.',
			'visual.confirmTitle' => 'Track Visual Changes',
			'visual.watchName' => 'Watch Name',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Alert Threshold: ${percent}% visual change',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Notify when at least ${percent}% of the captured area changes.',
			'visual.thresholdLabel' => 'Visual Change Threshold',
			'visual.updateBaseline' => 'Update Baseline',
			'visual.saveVisualWatch' => 'Save Visual Watch',
			'visual.recaptureArea' => 'Re-capture Page / Region',
			'visual.recaptureShort' => 'Re-capture',
			'visual.baseline' => 'Baseline',
			'visual.changedStatus' => ({required Object percent}) => 'Changed · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'No change · ${percent}%',
			'visual.modeLabel' => 'Mode',
			'visual.lastDiffLabel' => 'Last Diff',
			'visual.thresholdMetric' => 'Threshold',
			'visual.statusLabel' => 'Status',
			'visual.statusChanged' => 'Changed',
			'visual.statusUnchanged' => 'Unchanged',
			'visual.diffTab' => 'Visual Diff',
			'visual.comparisonTitle' => 'Visual Comparison',
			'visual.viewOriginal' => 'Original',
			'visual.viewLatest' => 'Latest',
			'visual.viewBefore' => 'Before',
			'visual.viewDiff' => 'Diff',
			'visual.noScreenshotYet' => 'No screenshot captured yet.',
			'visual.noVisualChangeYet' => 'No visual change recorded yet.',
			'visual.setAsBaseline' => 'Set as Baseline',
			'visual.baselineUpdated' => 'Updated baseline screenshot.',
			'visual.logChanged' => 'Visual change detected',
			'visual.logNoChangeSingle' => 'No visual change',
			'visual.logNoChangeMany' => ({required Object count}) => 'No visual change · ${count} checks',
			'visual.notifBadge' => 'VISUAL',
			'visual.notifDetail' => ({required Object percent}) => 'Visual change (+${percent}%)',
			_ => null,
		};
	}
}
