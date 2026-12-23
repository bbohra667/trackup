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
class TranslationsMl extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsMl({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ml,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ml>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsMl _root = this; // ignore: unused_field

	@override 
	TranslationsMl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsMl(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ml common = _Translations$common$ml._(_root);
	@override late final _Translations$languagePicker$ml languagePicker = _Translations$languagePicker$ml._(_root);
	@override late final _Translations$onboarding$ml onboarding = _Translations$onboarding$ml._(_root);
	@override late final _Translations$home$ml home = _Translations$home$ml._(_root);
	@override late final _Translations$trackSheet$ml trackSheet = _Translations$trackSheet$ml._(_root);
	@override late final _Translations$settings$ml settings = _Translations$settings$ml._(_root);
	@override late final _Translations$permissions$ml permissions = _Translations$permissions$ml._(_root);
	@override late final _Translations$about$ml about = _Translations$about$ml._(_root);
	@override late final _Translations$productDetails$ml productDetails = _Translations$productDetails$ml._(_root);
	@override late final _Translations$update$ml update = _Translations$update$ml._(_root);
	@override late final _Translations$alarm$ml alarm = _Translations$alarm$ml._(_root);
	@override late final _Translations$visual$ml visual = _Translations$visual$ml._(_root);
}

// Path: common
class _Translations$common$ml extends Translations$common$en {
	_Translations$common$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'റദ്ദാക്കുക';
	@override String get save => 'സേവ് ചെയ്യുക';
	@override String get continueLabel => 'തുടരുക';
	@override String get close => 'അടയ്ക്കുക';
	@override String get search => 'തിരയുക';
	@override String get clear => 'മായ്ക്കുക';
	@override String get done => 'പൂർത്തിയായി';
	@override String get reset => 'റീസെറ്റ്';
	@override String get paste => 'പേസ്റ്റ് ചെയ്യുക';
}

// Path: languagePicker
class _Translations$languagePicker$ml extends Translations$languagePicker$en {
	_Translations$languagePicker$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get title => 'ഭാഷ തിരഞ്ഞെടുക്കുക';
	@override String get searchHint => 'ഭാഷയോ പ്രദേശമോ തിരയുക...';
	@override String get defaultBadge => 'ഡിഫോൾട്ട്';
}

// Path: onboarding
class _Translations$onboarding$ml extends Translations$onboarding$en {
	_Translations$onboarding$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get skip => 'ഒഴിവാക്കുക';
	@override String get next => 'അടുത്തത്';
	@override String get getStarted => 'ആരംഭിക്കുക';
	@override String get languageTitle => 'നിങ്ങളുടെ ഭാഷ തിരഞ്ഞെടുക്കുക';
	@override String get languageBody => 'TrackUp-ന് ഇഷ്ടമുള്ള ഭാഷ തിരഞ്ഞെടുക്കുക. ഇംഗ്ലീഷ് ഡിഫോൾട്ടാണ്, സെറ്റിംഗ്‌സിൽ എപ്പോൾ വേണമെങ്കിലും മാറ്റാം.';
	@override String get chooseLanguage => 'ഭാഷ മാറ്റുക';
	@override String get privateTitle => 'സ്വകാര്യത മുൻനിർത്തിയുള്ള രൂപകൽപ്പന';
	@override String get privateBody => 'വില ശേഖരണവും മാറ്റങ്ങളുടെ ചരിത്രവും നിങ്ങളുടെ ഉപകരണത്തിൽ തന്നെ സുരക്ഷിതമായി സൂക്ഷിക്കുന്നു — അക്കൗണ്ടുകളോ സെർവറുകളോ ഇല്ല.';
	@override String get pickerTitle => 'ഏത് സ്റ്റോറിലെയും വില ടാപ്പ് ചെയ്യുക';
	@override String get pickerBody => 'TrackUp-ൽ നേരിട്ട് ബ്രൗസ് ചെയ്ത്, കുക്കി പോപ്പ്-അപ്പുകൾ സ്വയമേവ ഒഴിവാക്കി, ട്രാക്ക് ചെയ്യാൻ വിലയിൽ ടാപ്പ് ചെയ്യുക.';
	@override String get chartsTitle => 'സ്മാർട്ട് ചാർട്ടുകളും സുരക്ഷയും';
	@override String get chartsBody => '365 ദിവസത്തെ വില മാറ്റങ്ങളും ടാർഗെറ്റുകളും കാണുക; സംശയാസ്പദമായ വിലക്കുറവ് അറിയിക്കുന്നതിന് മുമ്പ് സ്വയമേവ പരിശോധിക്കുന്നു.';
	@override String get alertsTitle => 'തൽക്ഷണ അലേർട്ടുകളും നിശ്ശബ്ദ സമയവും';
	@override String get alertsBody => 'വില കുറയുമ്പോഴോ ടാർഗെറ്റ് എത്തുമ്പോഴോ സ്റ്റോക്ക് തിരിച്ചെത്തുമ്പോഴോ ഉടൻ അറിയിപ്പ് ലഭിക്കും.';
	@override String get openSourceTitle => '100% ഓപ്പൺ സോഴ്സ് & പരിധിയില്ലാത്തത്';
	@override String get openSourceBody => 'സബ്‌സ്‌ക്രിപ്ഷനോ പേവാളോ പരസ്യങ്ങളോ ഇനങ്ങളുടെ പരിധിയോ ഇല്ല. TrackUp-ലെ എല്ലാ സൗകര്യങ്ങളും പൂർണ്ണമായും സൗജന്യമാണ്.';
	@override String get notificationsTitle => 'വിലക്കുറവ് അറിയിപ്പുകൾ അനുവദിക്കുക';
	@override String get notificationsBody => 'വില കുറയുമ്പോഴോ ടാർഗെറ്റിൽ എത്തുമ്പോഴോ TrackUp നിങ്ങളെ ഉടൻ അറിയിക്കാൻ നോട്ടിഫിക്കേഷനുകൾ ഓണാക്കുക.';
	@override String get allowNotifications => 'നോട്ടിഫിക്കേഷൻ അനുവദിക്കുക';
	@override String get notificationsEnabled => 'നോട്ടിഫിക്കേഷനുകൾ സജീവമാണ്';
	@override String get batteryTitle => 'നിയന്ത്രണമില്ലാത്ത പശ്ചാത്തല പരിശോധന';
	@override String get batteryBody => 'Android ബാറ്ററി ഒപ്റ്റിമൈസേഷനിൽ TrackUp \'Unrestricted\' ആയി സജ്ജമാക്കുക, അതുവഴി വില പരിശോധനകൾ കൃത്യമായി നടക്കും.';
	@override String get openBatterySettings => 'ബാറ്ററി സെറ്റിംഗ്‌സ് തുറക്കുക';
	@override String get batteryUnrestricted => 'ബാറ്ററി Unrestricted ആണ്';
}

// Path: home
class _Translations$home$ml extends Translations$home$en {
	_Translations$home$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'ഫോൾഡർ കാഴ്ച';
	@override String get listView => 'ലിസ്റ്റ് കാഴ്ച';
	@override String get sortWatchlist => 'ലിസ്റ്റ് ക്രമീകരിക്കുക';
	@override String get notifications => 'അറിയിപ്പുകൾ';
	@override String get settings => 'സെറ്റിംഗ്‌സ്';
	@override String get search => 'തിരയുക';
	@override String get clearSelection => 'തിരഞ്ഞെടുപ്പ് മായ്ക്കുക';
	@override String get backToFolders => 'ഫോൾഡറുകളിലേക്ക്';
	@override String get selectAll => 'എല്ലാം തിരഞ്ഞെടുക്കുക';
	@override String get pauseSelected => 'തിരഞ്ഞെടുത്തവ താൽക്കാലികമായി നിർത്തുക';
	@override String get resumeSelected => 'തിരഞ്ഞെടുത്തവ പുനരാരംഭിക്കുക';
	@override String get deleteSelected => 'തിരഞ്ഞെടുത്തവ നീക്കം ചെയ്യുക';
	@override String get totalSaved => 'ആകെ ലാഭിച്ചത്';
	@override String get checkAll => 'എല്ലാം പരിശോധിക്കുക';
	@override String get tracked => 'നിരീക്ഷിക്കുന്നത്';
	@override String get priceDrops => 'വിലക്കുറവുകൾ';
	@override String get lastCheck => 'അവസാന പരിശോധന';
	@override String get filterAll => 'എല്ലാം';
	@override String get filterActive => 'സജീവം';
	@override String get filterPriceDropped => 'വില കുറഞ്ഞു';
	@override String get filterTargetHit => 'ലക്ഷ്യം നേടി';
	@override String get filterErrors => 'പിശകുകൾ';
	@override String get filterPaused => 'നിർത്തിവച്ചത്';
	@override String get trackProduct => 'ഉൽപ്പന്നം ട്രാക്ക് ചെയ്യുക';
	@override String get trackFirstProduct => 'ആദ്യ ഉൽപ്പന്നം ട്രാക്ക് ചെയ്യുക';
	@override String get resetFilters => 'ഫിൽട്ടറുകൾ റീസെറ്റ് ചെയ്യുക';
	@override String get emptyTitle => 'നിങ്ങളുടെ വാച്ച്‌ലിസ്റ്റ് തയ്യാറാണ്';
	@override String get emptyBody => 'ഏതെങ്കിലും സ്റ്റോർ ലിങ്ക് ചേർത്ത്, ഉപകരണത്തിൽ സ്വകാര്യ വില നിരീക്ഷണം തുടങ്ങാൻ പേജിലെ വിലയിൽ ടാപ്പ് ചെയ്യുക.';
	@override String get noMatchTitle => 'പൊരുത്തപ്പെടുന്നവയില്ല';
	@override String get noMatchBody => 'ഫിൽട്ടറുകൾ മാറ്റുകയോ തിരഞ്ഞെടുപ്പ് മായ്ക്കുകയോ ചെയ്യുക.';
	@override String get checking => 'പരിശോധിക്കുന്നു...';
}

// Path: trackSheet
class _Translations$trackSheet$ml extends Translations$trackSheet$en {
	_Translations$trackSheet$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get title => 'ഉൽപ്പന്നം ട്രാക്ക് ചെയ്യുക';
	@override String get subtitle => 'പേജ് തുറക്കാനും വില തിരഞ്ഞെടുക്കാനും സ്റ്റോർ ഉൽപ്പന്ന ലിങ്ക് നൽകുക അല്ലെങ്കിൽ പേസ്റ്റ് ചെയ്യുക.';
	@override String get urlLabel => 'ഉൽപ്പന്ന URL';
	@override String get pasteFromClipboard => 'ക്ലിപ്പ്‌ബോർഡിൽ നിന്ന് പേസ്റ്റ് ചെയ്യുക';
	@override String get continueLabel => 'തുടരുക';
	@override String get clearUrl => 'URL മായ്ക്കുക';
	@override String get invalidUrl => 'സാധുവായ http:// അല്ലെങ്കിൽ https:// URL നൽകുക';
	@override String get emptyClipboard => 'ക്ലിപ്പ്‌ബോർഡിൽ ലിങ്ക് ഒന്നുമില്ല.';
}

// Path: settings
class _Translations$settings$ml extends Translations$settings$en {
	_Translations$settings$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get title => 'സെറ്റിംഗ്‌സ്';
	@override String get appearance => 'രൂപം';
	@override String get theme => 'തീം';
	@override String get themeSystem => 'സിസ്റ്റം';
	@override String get themeLight => 'ലൈറ്റ്';
	@override String get themeDark => 'ഡാർക്ക്';
	@override String get dynamicColors => 'ഡൈനാമിക് നിറങ്ങൾ';
	@override String get dynamicColorsSubtitle => 'പിന്തുണയുള്ളപ്പോൾ വാൾപേപ്പർ നിറങ്ങളുമായി പൊരുത്തപ്പെടുത്തുക';
	@override String get accentTone => 'ആക്‌സന്റ് നിറം';
	@override String get language => 'ഭാഷ';
	@override String get displaySize => 'ഡിസ്‌പ്ലേ വലുപ്പം (DPI)';
	@override String get displaySizeSubtitle => 'ആപ്പ് ഇന്റർഫേസ് വലുപ്പം ക്രമീകരിക്കുക';
	@override String get trackingNotifications => 'ട്രാക്കിംഗും അറിയിപ്പുകളും';
	@override String get checkInterval => 'പരിശോധനാ ഇടവേള';
	@override String get defaultCurrency => 'ഡിഫോൾട്ട് കറൻസി';
	@override String get lastBackgroundSweep => 'അവസാന പശ്ചാത്തല പരിശോധന';
	@override String get noSweepYet => 'പശ്ചാത്തല പരിശോധനകളൊന്നും രേഖപ്പെടുത്തിയിട്ടില്ല';
	@override String get headsUpPriceRises => 'വില കൂടുമ്പോൾ പോപ്പ്-അപ്പ് അറിയിപ്പ്';
	@override String get headsUpSubtitle => 'മുൻഗണനാ ബാനറുകൾ കാണിക്കുക';
	@override String get desktopWebView => 'ഡിഫോൾട്ട് ഡെസ്‌ക്‌ടോപ്പ് WebView';
	@override String get desktopWebViewSubtitle => 'ഡെസ്‌ക്‌ടോപ്പ് Chrome user-agent ഉപയോഗിക്കുക';
	@override String get adBlocker => 'ആഡ് ബ്ലോക്കർ';
	@override String get quietHours => 'നിശ്ശബ്ദ സമയം';
	@override String get organizationApp => 'ക്രമീകരണവും ആപ്പും';
	@override String get manageTags => 'ടാഗുകൾ നിയന്ത്രിക്കുക';
	@override String get backupRestore => 'ബാക്കപ്പും റീസ്റ്റോറും';
	@override String get recentlyDeleted => 'അടുത്തിടെ നീക്കം ചെയ്തവ';
	@override String get permissions => 'അനുമതികൾ';
	@override String get aboutTrackUp => 'TrackUp-നെ കുറിച്ച്';
	@override String get autoCheckUpdates => 'സ്വയമേവ അപ്ഡേറ്റുകൾ പരിശോധിക്കുക';
	@override String get autoCheckUpdatesSubtitle => 'ആപ്പ് തുറക്കുമ്പോൾ GitHub Releases പരിശോധിക്കുക';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start} മുതൽ ${end} വരെ എല്ലാ അറിയിപ്പുകളും നിശബ്ദമാക്കുക';
	@override String get quietHoursSheetDesc => 'ഈ സമയത്ത് എല്ലാ അറിയിപ്പുകളും ഉയർന്ന മുൻഗണനാ അലാറങ്ങളും നിശബ്ദമാക്കുക.';
	@override String get quietHoursStart => 'ആരംഭ സമയം';
	@override String get quietHoursEnd => 'അവസാന സമയം';
	@override String get saveQuietHours => 'നിശ്ശബ്ദ സമയം സംരക്ഷിക്കുക';
	@override String get quietHoursAllowAlarms => 'ഉയർന്ന മുൻഗണനാ അലാറങ്ങൾ അനുവദിക്കുക';
	@override String get quietHoursAllowAlarmsSubtitle => 'നിശ്ശബ്ദ സമയത്തും ഫുൾ-സ്ക്രീൻ അലാറങ്ങൾ മുഴക്കുക';
}

// Path: permissions
class _Translations$permissions$ml extends Translations$permissions$en {
	_Translations$permissions$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get title => 'അനുമതികൾ';
	@override String get refreshStatus => 'സ്റ്റാറ്റസ് പുതുക്കുക';
	@override String get priceDropNotifications => 'വിലക്കുറവ് അറിയിപ്പുകൾ';
	@override String get priceDropNotificationsDesc => 'വില കുറയുമ്പോഴോ ടാർഗെറ്റിൽ എത്തുമ്പോഴോ പോപ്പ്-അപ്പ് ബാനറുകൾ കാണിക്കാൻ TrackUp-നെ അനുവദിക്കുന്നു.';
	@override String get enableNotifications => 'അറിയിപ്പുകൾ സജീവമാക്കുക';
	@override String get granted => 'അനുവദിച്ചു';
	@override String get unrestrictedBackgroundChecks => 'നിയന്ത്രണമില്ലാത്ത പശ്ചാത്തല പരിശോധന';
	@override String get unrestrictedBackgroundChecksDesc => 'TrackUp-നെ Unrestricted ആക്കാൻ Android ബാറ്ററി ഒപ്റ്റിമൈസേഷൻ തുറക്കുന്നു.';
	@override String get openBatterySettings => 'ബാറ്ററി സെറ്റിംഗ്‌സ് തുറക്കുക';
	@override String get unrestricted => 'Unrestricted';
	@override String get lastBackgroundSweep => 'അവസാന പശ്ചാത്തല പരിശോധന';
	@override String get openSystemSettings => 'സിസ്റ്റം സെറ്റിംഗ്‌സ് തുറക്കുക';
	@override String get alarmsReminders => 'അലാറങ്ങളും ഓർമ്മപ്പെടുത്തലുകളും';
	@override String get alarmsRemindersDesc => 'ഉയർന്ന മുൻഗണനാ ഇനങ്ങൾക്ക് ഉടൻ അലാറം നൽകാൻ അനുവദിക്കുന്നു (നിശ്ശബ്ദ സമയം പാലിക്കുന്നു).';
	@override String get allowed => 'അനുവദിച്ചു';
	@override String get openAlarmSettings => 'അലാറം ക്രമീകരണങ്ങൾ തുറക്കുക';
	@override String get fullScreenAlarms => 'ഫുൾ-സ്‌ക്രീൻ അലാറങ്ങൾ';
	@override String get fullScreenAlarmsDesc => 'ലോക്ക് സ്‌ക്രീനിലും മറ്റ് ആപ്പുകൾക്ക് മുകളിലും മുൻഗണനയുള്ള അലാറങ്ങൾ ഫുൾ-സ്‌ക്രീനിൽ കാണിക്കാൻ അനുവദിക്കുന്നു.';
	@override String get openFullScreenAlarmSettings => 'ഫുൾ-സ്‌ക്രീൻ ക്രമീകരണങ്ങൾ തുറക്കുക';
}

// Path: about
class _Translations$about$ml extends Translations$about$en {
	_Translations$about$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp-നെ കുറിച്ച്';
	@override String get appName => 'TrackUp';
	@override String get description => 'നിങ്ങളുടെ ഉപകരണത്തിൽ 100% പ്രാദേശികമായി പ്രവർത്തിക്കുന്ന പൂർണ്ണമായും ഓപ്പൺ സോഴ്സ്, സ്വകാര്യ പ്രൈസ് ട്രാക്കർ. അക്കൗണ്ടും പരസ്യവും ഡാറ്റ ശേഖരണവുമില്ല.';
	@override String get builtBy => 'നിർമ്മിച്ചത്: ബുർഹാനുദ്ദീൻ ബോഹ്റ';
	@override String get version => 'പതിപ്പ്';
	@override String get diagnosticsDebug => 'ഡയഗ്നോസ്റ്റിക്സും ഡീബഗ് ടൂളുകളും';
	@override String get sourceCode => 'സോഴ്സ് കോഡ്';
	@override String get releasesUpdates => 'റിലീസുകളും അപ്‌ഡേറ്റുകളും';
	@override String get releasesSubtitle => 'പുതിയ APK-കൾക്കായി GitHub Releases കാണുക';
	@override String get reportBug => 'ബഗ് റിപ്പോർട്ട് ചെയ്യുക / നിർദ്ദേശം നൽകുക';
	@override String get reportBugSubtitle => 'GitHub-ൽ ഇഷ്യൂ തുറക്കുക';
	@override String get license => 'ലൈസൻസ്';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'ഓപ്പൺ-സോഴ്സ് ലൈസൻസുകൾ';
	@override String get openSourceLicensesSubtitle => 'തേർഡ്-പാർട്ടി പാക്കേജ് അറിയിപ്പുകൾ കാണുക';
	@override String get openLinkError => 'ബ്രൗസറിൽ ലിങ്ക് തുറക്കാൻ കഴിഞ്ഞില്ല.';
	@override String get checkForUpdates => 'അപ്ഡേറ്റുകൾക്കായി പരിശോധിക്കുക';
	@override String get checkingForUpdates => 'GitHub Releases പരിശോധിക്കുന്നു...';
	@override String get upToDate => 'നിങ്ങൾ ഇതിനകം ഏറ്റവും പുതിയ പതിപ്പാണ് ഉപയോഗിക്കുന്നത്.';
	@override String get updateCheckFailed => 'ഇപ്പോൾ അപ്ഡേറ്റുകൾ പരിശോധിക്കാൻ കഴിഞ്ഞില്ല.';
}

// Path: productDetails
class _Translations$productDetails$ml extends Translations$productDetails$en {
	_Translations$productDetails$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get current => 'നിലവിൽ';
	@override String get target => 'ലക്ഷ്യം';
	@override String get notSet => 'സെറ്റ് ചെയ്തിട്ടില്ല';
	@override String lowest({required Object range}) => 'കുറഞ്ഞത് (${range})';
	@override String highest({required Object range}) => 'കൂടിയത് (${range})';
	@override String get priceHistory => 'വില ചരിത്രം';
	@override String get watchLog => 'നിരീക്ഷണ ലോഗ്';
	@override String get checkNow => 'ഇപ്പോൾ പരിശോധിക്കുക';
	@override String get clearLog => 'ലോഗ് മായ്ക്കുക';
	@override String get watchLogCleared => 'നിരീക്ഷണ ലോഗ് മായ്ച്ചു.';
}

// Path: update
class _Translations$update$ml extends Translations$update$en {
	_Translations$update$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get title => 'അപ്ഡേറ്റ് ലഭ്യമാണ്';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'പുതിയവ എന്തെല്ലാം';
	@override String get noReleaseNotes => 'ബഗ് പരിഹാരങ്ങളും പ്രകടന മെച്ചപ്പെടുത്തലുകളും.';
	@override String get updateNow => 'ഇപ്പോൾ അപ്ഡേറ്റ് ചെയ്യുക';
	@override String get downloadApk => 'APK ഡൗൺലോഡ് ചെയ്യുക';
	@override String downloading({required Object percent}) => 'APK ഡൗൺലോഡ് ചെയ്യുന്നു... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 ചെക്ക്‌സം പരിശോധിക്കുന്നു...';
	@override String get startingInstaller => 'Android ഇൻസ്റ്റാളർ തുറക്കുന്നു...';
	@override String savedToDownloads({required Object path}) => '${path}-ൽ സംരക്ഷിച്ചു';
	@override String get installPermissionNeeded => 'Android ക്രമീകരണങ്ങളിൽ TrackUp-ന് അപ്ഡേറ്റുകൾ ഇൻസ്റ്റാൾ ചെയ്യാൻ അനുമതി നൽകിയ ശേഷം വീണ്ടും ഇപ്പോൾ അപ്ഡേറ്റ് ചെയ്യുക ടാപ്പ് ചെയ്യുക.';
	@override String get openSettings => 'ക്രമീകരണങ്ങൾ തുറക്കുക';
	@override String get skipVersion => 'ഈ പതിപ്പ് ഒഴിവാക്കുക';
	@override String get viewOnGithub => 'GitHub-ൽ കാണുക';
	@override String get cancelDownload => 'റദ്ദാക്കുക';
	@override String downloadFailed({required Object error}) => 'അപ്ഡേറ്റ് പരാജയപ്പെട്ടു: ${error}';
}

// Path: alarm
class _Translations$alarm$ml extends Translations$alarm$en {
	_Translations$alarm$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get title => 'ഉയർന്ന മുൻഗണനാ അലാറം';
	@override String get subtitleDefault => 'അലാറം അറിയിപ്പ് നൽകുക (നിശ്ശബ്ദ സമയം പാലിക്കുന്നു)';
	@override String get subtitlePrice => 'വില മാറുമ്പോൾ അലാറം (നിശ്ശബ്ദ സമയം പാലിക്കുന്നു)';
	@override String get subtitleVisual => 'വലിയ ദൃശ്യ മാറ്റത്തിൽ അലാറം (നിശ്ശബ്ദ സമയം പാലിക്കുന്നു)';
	@override String get badge => 'അലാറം';
	@override String get permissionSnackBar => 'അലാറങ്ങൾ ശരിയായി പ്രവർത്തിക്കാൻ TrackUp-ന് "Alarms and reminders" അനുമതി നൽകുക.';
}

// Path: visual
class _Translations$visual$ml extends Translations$visual$en {
	_Translations$visual$ml._(TranslationsMl root) : this._root = root, super.internal(root);

	final TranslationsMl _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'വില തിരഞ്ഞെടുക്കുക';
	@override String get trackVisual => 'ദൃശ്യ ട്രാക്കിംഗ്';
	@override String get badge => 'ദൃശ്യം';
	@override String get visualWatch => 'ദൃശ്യ നിരീക്ഷണം';
	@override String get fullView => 'പൂർണ്ണ കാഴ്ച';
	@override String get cropRegion => 'ഭാഗം തിരഞ്ഞെടുക്കുക';
	@override String get cropHint => 'നിരീക്ഷിക്കേണ്ട ഭാഗം അടയാളപ്പെടുത്താൻ ബോക്സ് അല്ലെങ്കിൽ മൂലകൾ വലിക്കുക.';
	@override String get scrollHint => 'നിരീക്ഷിക്കേണ്ട ഭാഗത്തേക്ക് സ്ക്രോൾ ചെയ്ത് ക്യാപ്ചർ ചെയ്യുക.';
	@override String get capturing => 'ക്യാപ്ചർ ചെയ്യുന്നു...';
	@override String get captureAndTrack => 'ക്യാപ്ചർ & ട്രാക്ക്';
	@override String get captureFailed => 'സ്ക്രീൻഷോട്ട് എടുക്കാൻ കഴിഞ്ഞില്ല. വീണ്ടും ശ്രമിക്കുക.';
	@override String get confirmTitle => 'ദൃശ്യ മാറ്റങ്ങൾ ട്രാക്ക് ചെയ്യുക';
	@override String get watchName => 'പേര്';
	@override String alertThresholdTitle({required Object percent}) => 'അലേർട്ട് പരിധി: ${percent}% മാറ്റം';
	@override String alertThresholdSubtitle({required Object percent}) => 'കുറഞ്ഞത് ${percent}% ഭാഗം മാറുമ്പോൾ അറിയിക്കുക.';
	@override String get thresholdLabel => 'ദൃശ്യ മാറ്റ പരിധി';
	@override String get updateBaseline => 'ബേസ്‌ലൈൻ അപ്ഡേറ്റ് ചെയ്യുക';
	@override String get saveVisualWatch => 'ദൃശ്യ നിരീക്ഷണം സംരക്ഷിക്കുക';
	@override String get recaptureArea => 'പേജ് / ഭാഗം വീണ്ടും ക്യാപ്ചർ ചെയ്യുക';
	@override String get recaptureShort => 'വീണ്ടും ക്യാപ്ചർ';
	@override String get baseline => 'ബേസ്‌ലൈൻ';
	@override String changedStatus({required Object percent}) => 'മാറ്റം · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'മാറ്റമില്ല · ${percent}%';
	@override String get modeLabel => 'മോഡ്';
	@override String get lastDiffLabel => 'അവസാന വ്യത്യാസം';
	@override String get thresholdMetric => 'പരിധി';
	@override String get statusLabel => 'നില';
	@override String get statusChanged => 'മാറി';
	@override String get statusUnchanged => 'മാറിയിട്ടില്ല';
	@override String get diffTab => 'ദൃശ്യ വ്യത്യാസം';
	@override String get comparisonTitle => 'ദൃശ്യ താരതമ്യം';
	@override String get viewOriginal => 'യഥാർത്ഥം';
	@override String get viewLatest => 'ഏറ്റവും പുതിയത്';
	@override String get viewBefore => 'മുമ്പ്';
	@override String get viewDiff => 'വ്യത്യാസം';
	@override String get noScreenshotYet => 'സ്ക്രീൻഷോട്ട് ഒന്നും ഇതുവരെയില്ല.';
	@override String get noVisualChangeYet => 'ദൃശ്യ മാറ്റമൊന്നും ഇതുവരെയില്ല.';
	@override String get setAsBaseline => 'ബേസ്‌ലൈൻ ആയി സജ്ജമാക്കുക';
	@override String get baselineUpdated => 'ബേസ്‌ലൈൻ സ്ക്രീൻഷോട്ട് അപ്ഡേറ്റ് ചെയ്തു.';
	@override String get logChanged => 'ദൃശ്യ മാറ്റം കണ്ടെത്തി';
	@override String get logNoChangeSingle => 'ദൃശ്യ മാറ്റമില്ല';
	@override String logNoChangeMany({required Object count}) => 'ദൃശ്യ മാറ്റമില്ല · ${count} പരിശോധനകൾ';
	@override String get notifBadge => 'ദൃശ്യം';
	@override String notifDetail({required Object percent}) => 'ദൃശ്യ മാറ്റം (+${percent}%)';
}

/// The flat map containing all translations for locale <ml>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsMl {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'റദ്ദാക്കുക',
			'common.save' => 'സേവ് ചെയ്യുക',
			'common.continueLabel' => 'തുടരുക',
			'common.close' => 'അടയ്ക്കുക',
			'common.search' => 'തിരയുക',
			'common.clear' => 'മായ്ക്കുക',
			'common.done' => 'പൂർത്തിയായി',
			'common.reset' => 'റീസെറ്റ്',
			'common.paste' => 'പേസ്റ്റ് ചെയ്യുക',
			'languagePicker.title' => 'ഭാഷ തിരഞ്ഞെടുക്കുക',
			'languagePicker.searchHint' => 'ഭാഷയോ പ്രദേശമോ തിരയുക...',
			'languagePicker.defaultBadge' => 'ഡിഫോൾട്ട്',
			'onboarding.skip' => 'ഒഴിവാക്കുക',
			'onboarding.next' => 'അടുത്തത്',
			'onboarding.getStarted' => 'ആരംഭിക്കുക',
			'onboarding.languageTitle' => 'നിങ്ങളുടെ ഭാഷ തിരഞ്ഞെടുക്കുക',
			'onboarding.languageBody' => 'TrackUp-ന് ഇഷ്ടമുള്ള ഭാഷ തിരഞ്ഞെടുക്കുക. ഇംഗ്ലീഷ് ഡിഫോൾട്ടാണ്, സെറ്റിംഗ്‌സിൽ എപ്പോൾ വേണമെങ്കിലും മാറ്റാം.',
			'onboarding.chooseLanguage' => 'ഭാഷ മാറ്റുക',
			'onboarding.privateTitle' => 'സ്വകാര്യത മുൻനിർത്തിയുള്ള രൂപകൽപ്പന',
			'onboarding.privateBody' => 'വില ശേഖരണവും മാറ്റങ്ങളുടെ ചരിത്രവും നിങ്ങളുടെ ഉപകരണത്തിൽ തന്നെ സുരക്ഷിതമായി സൂക്ഷിക്കുന്നു — അക്കൗണ്ടുകളോ സെർവറുകളോ ഇല്ല.',
			'onboarding.pickerTitle' => 'ഏത് സ്റ്റോറിലെയും വില ടാപ്പ് ചെയ്യുക',
			'onboarding.pickerBody' => 'TrackUp-ൽ നേരിട്ട് ബ്രൗസ് ചെയ്ത്, കുക്കി പോപ്പ്-അപ്പുകൾ സ്വയമേവ ഒഴിവാക്കി, ട്രാക്ക് ചെയ്യാൻ വിലയിൽ ടാപ്പ് ചെയ്യുക.',
			'onboarding.chartsTitle' => 'സ്മാർട്ട് ചാർട്ടുകളും സുരക്ഷയും',
			'onboarding.chartsBody' => '365 ദിവസത്തെ വില മാറ്റങ്ങളും ടാർഗെറ്റുകളും കാണുക; സംശയാസ്പദമായ വിലക്കുറവ് അറിയിക്കുന്നതിന് മുമ്പ് സ്വയമേവ പരിശോധിക്കുന്നു.',
			'onboarding.alertsTitle' => 'തൽക്ഷണ അലേർട്ടുകളും നിശ്ശബ്ദ സമയവും',
			'onboarding.alertsBody' => 'വില കുറയുമ്പോഴോ ടാർഗെറ്റ് എത്തുമ്പോഴോ സ്റ്റോക്ക് തിരിച്ചെത്തുമ്പോഴോ ഉടൻ അറിയിപ്പ് ലഭിക്കും.',
			'onboarding.openSourceTitle' => '100% ഓപ്പൺ സോഴ്സ് & പരിധിയില്ലാത്തത്',
			'onboarding.openSourceBody' => 'സബ്‌സ്‌ക്രിപ്ഷനോ പേവാളോ പരസ്യങ്ങളോ ഇനങ്ങളുടെ പരിധിയോ ഇല്ല. TrackUp-ലെ എല്ലാ സൗകര്യങ്ങളും പൂർണ്ണമായും സൗജന്യമാണ്.',
			'onboarding.notificationsTitle' => 'വിലക്കുറവ് അറിയിപ്പുകൾ അനുവദിക്കുക',
			'onboarding.notificationsBody' => 'വില കുറയുമ്പോഴോ ടാർഗെറ്റിൽ എത്തുമ്പോഴോ TrackUp നിങ്ങളെ ഉടൻ അറിയിക്കാൻ നോട്ടിഫിക്കേഷനുകൾ ഓണാക്കുക.',
			'onboarding.allowNotifications' => 'നോട്ടിഫിക്കേഷൻ അനുവദിക്കുക',
			'onboarding.notificationsEnabled' => 'നോട്ടിഫിക്കേഷനുകൾ സജീവമാണ്',
			'onboarding.batteryTitle' => 'നിയന്ത്രണമില്ലാത്ത പശ്ചാത്തല പരിശോധന',
			'onboarding.batteryBody' => 'Android ബാറ്ററി ഒപ്റ്റിമൈസേഷനിൽ TrackUp \'Unrestricted\' ആയി സജ്ജമാക്കുക, അതുവഴി വില പരിശോധനകൾ കൃത്യമായി നടക്കും.',
			'onboarding.openBatterySettings' => 'ബാറ്ററി സെറ്റിംഗ്‌സ് തുറക്കുക',
			'onboarding.batteryUnrestricted' => 'ബാറ്ററി Unrestricted ആണ്',
			'home.title' => 'TrackUp',
			'home.folderView' => 'ഫോൾഡർ കാഴ്ച',
			'home.listView' => 'ലിസ്റ്റ് കാഴ്ച',
			'home.sortWatchlist' => 'ലിസ്റ്റ് ക്രമീകരിക്കുക',
			'home.notifications' => 'അറിയിപ്പുകൾ',
			'home.settings' => 'സെറ്റിംഗ്‌സ്',
			'home.search' => 'തിരയുക',
			'home.clearSelection' => 'തിരഞ്ഞെടുപ്പ് മായ്ക്കുക',
			'home.backToFolders' => 'ഫോൾഡറുകളിലേക്ക്',
			'home.selectAll' => 'എല്ലാം തിരഞ്ഞെടുക്കുക',
			'home.pauseSelected' => 'തിരഞ്ഞെടുത്തവ താൽക്കാലികമായി നിർത്തുക',
			'home.resumeSelected' => 'തിരഞ്ഞെടുത്തവ പുനരാരംഭിക്കുക',
			'home.deleteSelected' => 'തിരഞ്ഞെടുത്തവ നീക്കം ചെയ്യുക',
			'home.totalSaved' => 'ആകെ ലാഭിച്ചത്',
			'home.checkAll' => 'എല്ലാം പരിശോധിക്കുക',
			'home.tracked' => 'നിരീക്ഷിക്കുന്നത്',
			'home.priceDrops' => 'വിലക്കുറവുകൾ',
			'home.lastCheck' => 'അവസാന പരിശോധന',
			'home.filterAll' => 'എല്ലാം',
			'home.filterActive' => 'സജീവം',
			'home.filterPriceDropped' => 'വില കുറഞ്ഞു',
			'home.filterTargetHit' => 'ലക്ഷ്യം നേടി',
			'home.filterErrors' => 'പിശകുകൾ',
			'home.filterPaused' => 'നിർത്തിവച്ചത്',
			'home.trackProduct' => 'ഉൽപ്പന്നം ട്രാക്ക് ചെയ്യുക',
			'home.trackFirstProduct' => 'ആദ്യ ഉൽപ്പന്നം ട്രാക്ക് ചെയ്യുക',
			'home.resetFilters' => 'ഫിൽട്ടറുകൾ റീസെറ്റ് ചെയ്യുക',
			'home.emptyTitle' => 'നിങ്ങളുടെ വാച്ച്‌ലിസ്റ്റ് തയ്യാറാണ്',
			'home.emptyBody' => 'ഏതെങ്കിലും സ്റ്റോർ ലിങ്ക് ചേർത്ത്, ഉപകരണത്തിൽ സ്വകാര്യ വില നിരീക്ഷണം തുടങ്ങാൻ പേജിലെ വിലയിൽ ടാപ്പ് ചെയ്യുക.',
			'home.noMatchTitle' => 'പൊരുത്തപ്പെടുന്നവയില്ല',
			'home.noMatchBody' => 'ഫിൽട്ടറുകൾ മാറ്റുകയോ തിരഞ്ഞെടുപ്പ് മായ്ക്കുകയോ ചെയ്യുക.',
			'home.checking' => 'പരിശോധിക്കുന്നു...',
			'trackSheet.title' => 'ഉൽപ്പന്നം ട്രാക്ക് ചെയ്യുക',
			'trackSheet.subtitle' => 'പേജ് തുറക്കാനും വില തിരഞ്ഞെടുക്കാനും സ്റ്റോർ ഉൽപ്പന്ന ലിങ്ക് നൽകുക അല്ലെങ്കിൽ പേസ്റ്റ് ചെയ്യുക.',
			'trackSheet.urlLabel' => 'ഉൽപ്പന്ന URL',
			'trackSheet.pasteFromClipboard' => 'ക്ലിപ്പ്‌ബോർഡിൽ നിന്ന് പേസ്റ്റ് ചെയ്യുക',
			'trackSheet.continueLabel' => 'തുടരുക',
			'trackSheet.clearUrl' => 'URL മായ്ക്കുക',
			'trackSheet.invalidUrl' => 'സാധുവായ http:// അല്ലെങ്കിൽ https:// URL നൽകുക',
			'trackSheet.emptyClipboard' => 'ക്ലിപ്പ്‌ബോർഡിൽ ലിങ്ക് ഒന്നുമില്ല.',
			'settings.title' => 'സെറ്റിംഗ്‌സ്',
			'settings.appearance' => 'രൂപം',
			'settings.theme' => 'തീം',
			'settings.themeSystem' => 'സിസ്റ്റം',
			'settings.themeLight' => 'ലൈറ്റ്',
			'settings.themeDark' => 'ഡാർക്ക്',
			'settings.dynamicColors' => 'ഡൈനാമിക് നിറങ്ങൾ',
			'settings.dynamicColorsSubtitle' => 'പിന്തുണയുള്ളപ്പോൾ വാൾപേപ്പർ നിറങ്ങളുമായി പൊരുത്തപ്പെടുത്തുക',
			'settings.accentTone' => 'ആക്‌സന്റ് നിറം',
			'settings.language' => 'ഭാഷ',
			'settings.displaySize' => 'ഡിസ്‌പ്ലേ വലുപ്പം (DPI)',
			'settings.displaySizeSubtitle' => 'ആപ്പ് ഇന്റർഫേസ് വലുപ്പം ക്രമീകരിക്കുക',
			'settings.trackingNotifications' => 'ട്രാക്കിംഗും അറിയിപ്പുകളും',
			'settings.checkInterval' => 'പരിശോധനാ ഇടവേള',
			'settings.defaultCurrency' => 'ഡിഫോൾട്ട് കറൻസി',
			'settings.lastBackgroundSweep' => 'അവസാന പശ്ചാത്തല പരിശോധന',
			'settings.noSweepYet' => 'പശ്ചാത്തല പരിശോധനകളൊന്നും രേഖപ്പെടുത്തിയിട്ടില്ല',
			'settings.headsUpPriceRises' => 'വില കൂടുമ്പോൾ പോപ്പ്-അപ്പ് അറിയിപ്പ്',
			'settings.headsUpSubtitle' => 'മുൻഗണനാ ബാനറുകൾ കാണിക്കുക',
			'settings.desktopWebView' => 'ഡിഫോൾട്ട് ഡെസ്‌ക്‌ടോപ്പ് WebView',
			'settings.desktopWebViewSubtitle' => 'ഡെസ്‌ക്‌ടോപ്പ് Chrome user-agent ഉപയോഗിക്കുക',
			'settings.adBlocker' => 'ആഡ് ബ്ലോക്കർ',
			'settings.quietHours' => 'നിശ്ശബ്ദ സമയം',
			'settings.organizationApp' => 'ക്രമീകരണവും ആപ്പും',
			'settings.manageTags' => 'ടാഗുകൾ നിയന്ത്രിക്കുക',
			'settings.backupRestore' => 'ബാക്കപ്പും റീസ്റ്റോറും',
			'settings.recentlyDeleted' => 'അടുത്തിടെ നീക്കം ചെയ്തവ',
			'settings.permissions' => 'അനുമതികൾ',
			'settings.aboutTrackUp' => 'TrackUp-നെ കുറിച്ച്',
			'settings.autoCheckUpdates' => 'സ്വയമേവ അപ്ഡേറ്റുകൾ പരിശോധിക്കുക',
			'settings.autoCheckUpdatesSubtitle' => 'ആപ്പ് തുറക്കുമ്പോൾ GitHub Releases പരിശോധിക്കുക',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start} മുതൽ ${end} വരെ എല്ലാ അറിയിപ്പുകളും നിശബ്ദമാക്കുക',
			'settings.quietHoursSheetDesc' => 'ഈ സമയത്ത് എല്ലാ അറിയിപ്പുകളും ഉയർന്ന മുൻഗണനാ അലാറങ്ങളും നിശബ്ദമാക്കുക.',
			'settings.quietHoursStart' => 'ആരംഭ സമയം',
			'settings.quietHoursEnd' => 'അവസാന സമയം',
			'settings.saveQuietHours' => 'നിശ്ശബ്ദ സമയം സംരക്ഷിക്കുക',
			'settings.quietHoursAllowAlarms' => 'ഉയർന്ന മുൻഗണനാ അലാറങ്ങൾ അനുവദിക്കുക',
			'settings.quietHoursAllowAlarmsSubtitle' => 'നിശ്ശബ്ദ സമയത്തും ഫുൾ-സ്ക്രീൻ അലാറങ്ങൾ മുഴക്കുക',
			'permissions.title' => 'അനുമതികൾ',
			'permissions.refreshStatus' => 'സ്റ്റാറ്റസ് പുതുക്കുക',
			'permissions.priceDropNotifications' => 'വിലക്കുറവ് അറിയിപ്പുകൾ',
			'permissions.priceDropNotificationsDesc' => 'വില കുറയുമ്പോഴോ ടാർഗെറ്റിൽ എത്തുമ്പോഴോ പോപ്പ്-അപ്പ് ബാനറുകൾ കാണിക്കാൻ TrackUp-നെ അനുവദിക്കുന്നു.',
			'permissions.enableNotifications' => 'അറിയിപ്പുകൾ സജീവമാക്കുക',
			'permissions.granted' => 'അനുവദിച്ചു',
			'permissions.unrestrictedBackgroundChecks' => 'നിയന്ത്രണമില്ലാത്ത പശ്ചാത്തല പരിശോധന',
			'permissions.unrestrictedBackgroundChecksDesc' => 'TrackUp-നെ Unrestricted ആക്കാൻ Android ബാറ്ററി ഒപ്റ്റിമൈസേഷൻ തുറക്കുന്നു.',
			'permissions.openBatterySettings' => 'ബാറ്ററി സെറ്റിംഗ്‌സ് തുറക്കുക',
			'permissions.unrestricted' => 'Unrestricted',
			'permissions.lastBackgroundSweep' => 'അവസാന പശ്ചാത്തല പരിശോധന',
			'permissions.openSystemSettings' => 'സിസ്റ്റം സെറ്റിംഗ്‌സ് തുറക്കുക',
			'permissions.alarmsReminders' => 'അലാറങ്ങളും ഓർമ്മപ്പെടുത്തലുകളും',
			'permissions.alarmsRemindersDesc' => 'ഉയർന്ന മുൻഗണനാ ഇനങ്ങൾക്ക് ഉടൻ അലാറം നൽകാൻ അനുവദിക്കുന്നു (നിശ്ശബ്ദ സമയം പാലിക്കുന്നു).',
			'permissions.allowed' => 'അനുവദിച്ചു',
			'permissions.openAlarmSettings' => 'അലാറം ക്രമീകരണങ്ങൾ തുറക്കുക',
			'permissions.fullScreenAlarms' => 'ഫുൾ-സ്‌ക്രീൻ അലാറങ്ങൾ',
			'permissions.fullScreenAlarmsDesc' => 'ലോക്ക് സ്‌ക്രീനിലും മറ്റ് ആപ്പുകൾക്ക് മുകളിലും മുൻഗണനയുള്ള അലാറങ്ങൾ ഫുൾ-സ്‌ക്രീനിൽ കാണിക്കാൻ അനുവദിക്കുന്നു.',
			'permissions.openFullScreenAlarmSettings' => 'ഫുൾ-സ്‌ക്രീൻ ക്രമീകരണങ്ങൾ തുറക്കുക',
			'about.title' => 'TrackUp-നെ കുറിച്ച്',
			'about.appName' => 'TrackUp',
			'about.description' => 'നിങ്ങളുടെ ഉപകരണത്തിൽ 100% പ്രാദേശികമായി പ്രവർത്തിക്കുന്ന പൂർണ്ണമായും ഓപ്പൺ സോഴ്സ്, സ്വകാര്യ പ്രൈസ് ട്രാക്കർ. അക്കൗണ്ടും പരസ്യവും ഡാറ്റ ശേഖരണവുമില്ല.',
			'about.builtBy' => 'നിർമ്മിച്ചത്: ബുർഹാനുദ്ദീൻ ബോഹ്റ',
			'about.version' => 'പതിപ്പ്',
			'about.diagnosticsDebug' => 'ഡയഗ്നോസ്റ്റിക്സും ഡീബഗ് ടൂളുകളും',
			'about.sourceCode' => 'സോഴ്സ് കോഡ്',
			'about.releasesUpdates' => 'റിലീസുകളും അപ്‌ഡേറ്റുകളും',
			'about.releasesSubtitle' => 'പുതിയ APK-കൾക്കായി GitHub Releases കാണുക',
			'about.reportBug' => 'ബഗ് റിപ്പോർട്ട് ചെയ്യുക / നിർദ്ദേശം നൽകുക',
			'about.reportBugSubtitle' => 'GitHub-ൽ ഇഷ്യൂ തുറക്കുക',
			'about.license' => 'ലൈസൻസ്',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'ഓപ്പൺ-സോഴ്സ് ലൈസൻസുകൾ',
			'about.openSourceLicensesSubtitle' => 'തേർഡ്-പാർട്ടി പാക്കേജ് അറിയിപ്പുകൾ കാണുക',
			'about.openLinkError' => 'ബ്രൗസറിൽ ലിങ്ക് തുറക്കാൻ കഴിഞ്ഞില്ല.',
			'about.checkForUpdates' => 'അപ്ഡേറ്റുകൾക്കായി പരിശോധിക്കുക',
			'about.checkingForUpdates' => 'GitHub Releases പരിശോധിക്കുന്നു...',
			'about.upToDate' => 'നിങ്ങൾ ഇതിനകം ഏറ്റവും പുതിയ പതിപ്പാണ് ഉപയോഗിക്കുന്നത്.',
			'about.updateCheckFailed' => 'ഇപ്പോൾ അപ്ഡേറ്റുകൾ പരിശോധിക്കാൻ കഴിഞ്ഞില്ല.',
			'productDetails.current' => 'നിലവിൽ',
			'productDetails.target' => 'ലക്ഷ്യം',
			'productDetails.notSet' => 'സെറ്റ് ചെയ്തിട്ടില്ല',
			'productDetails.lowest' => ({required Object range}) => 'കുറഞ്ഞത് (${range})',
			'productDetails.highest' => ({required Object range}) => 'കൂടിയത് (${range})',
			'productDetails.priceHistory' => 'വില ചരിത്രം',
			'productDetails.watchLog' => 'നിരീക്ഷണ ലോഗ്',
			'productDetails.checkNow' => 'ഇപ്പോൾ പരിശോധിക്കുക',
			'productDetails.clearLog' => 'ലോഗ് മായ്ക്കുക',
			'productDetails.watchLogCleared' => 'നിരീക്ഷണ ലോഗ് മായ്ച്ചു.',
			'update.title' => 'അപ്ഡേറ്റ് ലഭ്യമാണ്',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'പുതിയവ എന്തെല്ലാം',
			'update.noReleaseNotes' => 'ബഗ് പരിഹാരങ്ങളും പ്രകടന മെച്ചപ്പെടുത്തലുകളും.',
			'update.updateNow' => 'ഇപ്പോൾ അപ്ഡേറ്റ് ചെയ്യുക',
			'update.downloadApk' => 'APK ഡൗൺലോഡ് ചെയ്യുക',
			'update.downloading' => ({required Object percent}) => 'APK ഡൗൺലോഡ് ചെയ്യുന്നു... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 ചെക്ക്‌സം പരിശോധിക്കുന്നു...',
			'update.startingInstaller' => 'Android ഇൻസ്റ്റാളർ തുറക്കുന്നു...',
			'update.savedToDownloads' => ({required Object path}) => '${path}-ൽ സംരക്ഷിച്ചു',
			'update.installPermissionNeeded' => 'Android ക്രമീകരണങ്ങളിൽ TrackUp-ന് അപ്ഡേറ്റുകൾ ഇൻസ്റ്റാൾ ചെയ്യാൻ അനുമതി നൽകിയ ശേഷം വീണ്ടും ഇപ്പോൾ അപ്ഡേറ്റ് ചെയ്യുക ടാപ്പ് ചെയ്യുക.',
			'update.openSettings' => 'ക്രമീകരണങ്ങൾ തുറക്കുക',
			'update.skipVersion' => 'ഈ പതിപ്പ് ഒഴിവാക്കുക',
			'update.viewOnGithub' => 'GitHub-ൽ കാണുക',
			'update.cancelDownload' => 'റദ്ദാക്കുക',
			'update.downloadFailed' => ({required Object error}) => 'അപ്ഡേറ്റ് പരാജയപ്പെട്ടു: ${error}',
			'alarm.title' => 'ഉയർന്ന മുൻഗണനാ അലാറം',
			'alarm.subtitleDefault' => 'അലാറം അറിയിപ്പ് നൽകുക (നിശ്ശബ്ദ സമയം പാലിക്കുന്നു)',
			'alarm.subtitlePrice' => 'വില മാറുമ്പോൾ അലാറം (നിശ്ശബ്ദ സമയം പാലിക്കുന്നു)',
			'alarm.subtitleVisual' => 'വലിയ ദൃശ്യ മാറ്റത്തിൽ അലാറം (നിശ്ശബ്ദ സമയം പാലിക്കുന്നു)',
			'alarm.badge' => 'അലാറം',
			'alarm.permissionSnackBar' => 'അലാറങ്ങൾ ശരിയായി പ്രവർത്തിക്കാൻ TrackUp-ന് "Alarms and reminders" അനുമതി നൽകുക.',
			'visual.pickPrice' => 'വില തിരഞ്ഞെടുക്കുക',
			'visual.trackVisual' => 'ദൃശ്യ ട്രാക്കിംഗ്',
			'visual.badge' => 'ദൃശ്യം',
			'visual.visualWatch' => 'ദൃശ്യ നിരീക്ഷണം',
			'visual.fullView' => 'പൂർണ്ണ കാഴ്ച',
			'visual.cropRegion' => 'ഭാഗം തിരഞ്ഞെടുക്കുക',
			'visual.cropHint' => 'നിരീക്ഷിക്കേണ്ട ഭാഗം അടയാളപ്പെടുത്താൻ ബോക്സ് അല്ലെങ്കിൽ മൂലകൾ വലിക്കുക.',
			'visual.scrollHint' => 'നിരീക്ഷിക്കേണ്ട ഭാഗത്തേക്ക് സ്ക്രോൾ ചെയ്ത് ക്യാപ്ചർ ചെയ്യുക.',
			'visual.capturing' => 'ക്യാപ്ചർ ചെയ്യുന്നു...',
			'visual.captureAndTrack' => 'ക്യാപ്ചർ & ട്രാക്ക്',
			'visual.captureFailed' => 'സ്ക്രീൻഷോട്ട് എടുക്കാൻ കഴിഞ്ഞില്ല. വീണ്ടും ശ്രമിക്കുക.',
			'visual.confirmTitle' => 'ദൃശ്യ മാറ്റങ്ങൾ ട്രാക്ക് ചെയ്യുക',
			'visual.watchName' => 'പേര്',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'അലേർട്ട് പരിധി: ${percent}% മാറ്റം',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'കുറഞ്ഞത് ${percent}% ഭാഗം മാറുമ്പോൾ അറിയിക്കുക.',
			'visual.thresholdLabel' => 'ദൃശ്യ മാറ്റ പരിധി',
			'visual.updateBaseline' => 'ബേസ്‌ലൈൻ അപ്ഡേറ്റ് ചെയ്യുക',
			'visual.saveVisualWatch' => 'ദൃശ്യ നിരീക്ഷണം സംരക്ഷിക്കുക',
			'visual.recaptureArea' => 'പേജ് / ഭാഗം വീണ്ടും ക്യാപ്ചർ ചെയ്യുക',
			'visual.recaptureShort' => 'വീണ്ടും ക്യാപ്ചർ',
			'visual.baseline' => 'ബേസ്‌ലൈൻ',
			'visual.changedStatus' => ({required Object percent}) => 'മാറ്റം · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'മാറ്റമില്ല · ${percent}%',
			'visual.modeLabel' => 'മോഡ്',
			'visual.lastDiffLabel' => 'അവസാന വ്യത്യാസം',
			'visual.thresholdMetric' => 'പരിധി',
			'visual.statusLabel' => 'നില',
			'visual.statusChanged' => 'മാറി',
			'visual.statusUnchanged' => 'മാറിയിട്ടില്ല',
			'visual.diffTab' => 'ദൃശ്യ വ്യത്യാസം',
			'visual.comparisonTitle' => 'ദൃശ്യ താരതമ്യം',
			'visual.viewOriginal' => 'യഥാർത്ഥം',
			'visual.viewLatest' => 'ഏറ്റവും പുതിയത്',
			'visual.viewBefore' => 'മുമ്പ്',
			'visual.viewDiff' => 'വ്യത്യാസം',
			'visual.noScreenshotYet' => 'സ്ക്രീൻഷോട്ട് ഒന്നും ഇതുവരെയില്ല.',
			'visual.noVisualChangeYet' => 'ദൃശ്യ മാറ്റമൊന്നും ഇതുവരെയില്ല.',
			'visual.setAsBaseline' => 'ബേസ്‌ലൈൻ ആയി സജ്ജമാക്കുക',
			'visual.baselineUpdated' => 'ബേസ്‌ലൈൻ സ്ക്രീൻഷോട്ട് അപ്ഡേറ്റ് ചെയ്തു.',
			'visual.logChanged' => 'ദൃശ്യ മാറ്റം കണ്ടെത്തി',
			'visual.logNoChangeSingle' => 'ദൃശ്യ മാറ്റമില്ല',
			'visual.logNoChangeMany' => ({required Object count}) => 'ദൃശ്യ മാറ്റമില്ല · ${count} പരിശോധനകൾ',
			'visual.notifBadge' => 'ദൃശ്യം',
			'visual.notifDetail' => ({required Object percent}) => 'ദൃശ്യ മാറ്റം (+${percent}%)',
			_ => null,
		};
	}
}
