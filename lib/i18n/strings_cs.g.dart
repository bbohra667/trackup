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
class TranslationsCs extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsCs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.cs,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <cs>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsCs _root = this; // ignore: unused_field

	@override 
	TranslationsCs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsCs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$cs common = _Translations$common$cs._(_root);
	@override late final _Translations$languagePicker$cs languagePicker = _Translations$languagePicker$cs._(_root);
	@override late final _Translations$onboarding$cs onboarding = _Translations$onboarding$cs._(_root);
	@override late final _Translations$home$cs home = _Translations$home$cs._(_root);
	@override late final _Translations$trackSheet$cs trackSheet = _Translations$trackSheet$cs._(_root);
	@override late final _Translations$settings$cs settings = _Translations$settings$cs._(_root);
	@override late final _Translations$permissions$cs permissions = _Translations$permissions$cs._(_root);
	@override late final _Translations$about$cs about = _Translations$about$cs._(_root);
	@override late final _Translations$productDetails$cs productDetails = _Translations$productDetails$cs._(_root);
	@override late final _Translations$update$cs update = _Translations$update$cs._(_root);
	@override late final _Translations$alarm$cs alarm = _Translations$alarm$cs._(_root);
	@override late final _Translations$visual$cs visual = _Translations$visual$cs._(_root);
}

// Path: common
class _Translations$common$cs extends Translations$common$en {
	_Translations$common$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Zrušit';
	@override String get save => 'Uložit';
	@override String get continueLabel => 'Pokračovat';
	@override String get close => 'Zavřít';
	@override String get search => 'Hledat';
	@override String get clear => 'Vymazat';
	@override String get done => 'Hotovo';
	@override String get reset => 'Resetovat';
	@override String get paste => 'Vložit';
}

// Path: languagePicker
class _Translations$languagePicker$cs extends Translations$languagePicker$en {
	_Translations$languagePicker$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vybrat jazyk';
	@override String get searchHint => 'Hledat jazyk nebo region...';
	@override String get defaultBadge => 'Výchozí';
}

// Path: onboarding
class _Translations$onboarding$cs extends Translations$onboarding$en {
	_Translations$onboarding$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Přeskočit';
	@override String get next => 'Další';
	@override String get getStarted => 'Začít';
	@override String get languageTitle => 'Vyberte svůj jazyk';
	@override String get languageBody => 'Vyberte preferovaný jazyk pro TrackUp. Výchozí je angličtina a jazyk můžete kdykoli změnit v Nastavení.';
	@override String get chooseLanguage => 'Změnit jazyk';
	@override String get privateTitle => 'Soukromí na prvním místě';
	@override String get privateBody => 'Získávání cen, detekce anomálií i historie cen zůstávají výhradně ve vašem zařízení — bez účtů či externích serverů.';
	@override String get pickerTitle => 'Klepněte na libovolnou cenu';
	@override String get pickerBody => 'Prohlížejte obchody přímo v TrackUp, automaticky zavírejte okna cookies a klepnutím na cenu ji začněte sledovat.';
	@override String get chartsTitle => 'Chytré grafy a ochrana';
	@override String get chartsBody => 'Sledujte 365denní trendy a cílové ceny, zatímco podezřelé poklesy jsou před upozorněním automaticky ověřeny.';
	@override String get alertsTitle => 'Okamžitá upozornění a tiché hodiny';
	@override String get alertsBody => 'Dostávejte upozornění při poklesu ceny, dosažení cíle nebo naskladnění — včetně tichých hodin a karet nabídek.';
	@override String get openSourceTitle => '100% Open Source a bez limitů';
	@override String get openSourceBody => 'Žádné předplatné, žádné poplatky, žádné reklamy ani omezení položek. Všechny funkce TrackUp jsou zdarma.';
	@override String get notificationsTitle => 'Povolit upozornění na pokles ceny';
	@override String get notificationsBody => 'Zapněte oznámení, aby vás TrackUp mohl okamžitě upozornit při poklesu ceny nebo dosažení cíle.';
	@override String get allowNotifications => 'Povolit oznámení';
	@override String get notificationsEnabled => 'Oznámení povolena';
	@override String get batteryTitle => 'Neomezené kontroly na pozadí';
	@override String get batteryBody => 'V optimalizaci baterie Androidu nastavte TrackUp na Neomezeno, aby naplánované kontroly spolehlivě běžely.';
	@override String get openBatterySettings => 'Otevřít nastavení baterie';
	@override String get batteryUnrestricted => 'Baterie bez omezení';
}

// Path: home
class _Translations$home$cs extends Translations$home$en {
	_Translations$home$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Zobrazení složek';
	@override String get listView => 'Zobrazení seznamu';
	@override String get sortWatchlist => 'Seřadit seznam';
	@override String get notifications => 'Oznámení';
	@override String get settings => 'Nastavení';
	@override String get search => 'Hledat';
	@override String get clearSelection => 'Zrušit výběr';
	@override String get backToFolders => 'Zpět do složek';
	@override String get selectAll => 'Vybrat vše';
	@override String get pauseSelected => 'Pozastavit vybrané';
	@override String get resumeSelected => 'Obnovit vybrané';
	@override String get deleteSelected => 'Smazat vybrané';
	@override String get totalSaved => 'Celkem ušetřeno';
	@override String get checkAll => 'Zkontrolovat vše';
	@override String get tracked => 'Sledováno';
	@override String get priceDrops => 'Slevy';
	@override String get lastCheck => 'Poslední kontr.';
	@override String get filterAll => 'Vše';
	@override String get filterActive => 'Aktivní';
	@override String get filterPriceDropped => 'Zlevněno';
	@override String get filterTargetHit => 'Cíl splněn';
	@override String get filterErrors => 'Chyby';
	@override String get filterPaused => 'Pozastaveno';
	@override String get trackProduct => 'Sledovat produkt';
	@override String get trackFirstProduct => 'Sledovat první produkt';
	@override String get resetFilters => 'Resetovat filtry';
	@override String get emptyTitle => 'Váš seznam je připraven';
	@override String get emptyBody => 'Přidejte odkaz na obchod a klepněte na cenu na stránce pro soukromé sledování přímo v zařízení.';
	@override String get noMatchTitle => 'Žádné odpovídající položky';
	@override String get noMatchBody => 'Zkuste změnit filtry nebo vymazat aktuální výběr.';
	@override String get checking => 'Kontroluji...';
}

// Path: trackSheet
class _Translations$trackSheet$cs extends Translations$trackSheet$en {
	_Translations$trackSheet$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sledovat produkt';
	@override String get subtitle => 'Zadejte nebo vložte odkaz na produkt z libovolného obchodu pro načtení stránky a výběr ceny.';
	@override String get urlLabel => 'URL produktu';
	@override String get pasteFromClipboard => 'Vložit ze schránky';
	@override String get continueLabel => 'Pokračovat';
	@override String get clearUrl => 'Vymazat URL';
	@override String get invalidUrl => 'Zadejte platnou http:// nebo https:// adresu';
	@override String get emptyClipboard => 'Schránka neobsahuje žádný odkaz.';
}

// Path: settings
class _Translations$settings$cs extends Translations$settings$en {
	_Translations$settings$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Nastavení';
	@override String get appearance => 'Vzhled';
	@override String get theme => 'Motiv';
	@override String get themeSystem => 'Systém';
	@override String get themeLight => 'Světlý';
	@override String get themeDark => 'Tmavý';
	@override String get dynamicColors => 'Dynamické barvy';
	@override String get dynamicColorsSubtitle => 'Přizpůsobit barvám tapety, je-li podporováno';
	@override String get accentTone => 'Barva zvýraznění';
	@override String get language => 'Jazyk';
	@override String get displaySize => 'Velikost zobrazení (DPI)';
	@override String get displaySizeSubtitle => 'Změnit měřítko celého rozhraní';
	@override String get trackingNotifications => 'Sledování a oznámení';
	@override String get checkInterval => 'Interval kontroly';
	@override String get defaultCurrency => 'Výchozí měna';
	@override String get lastBackgroundSweep => 'Poslední kontrola na pozadí';
	@override String get noSweepYet => 'Zatím nebyla zaznamenána žádná kontrola';
	@override String get headsUpPriceRises => 'Vyskakovací upozornění při zdražení';
	@override String get headsUpSubtitle => 'Zobrazit prioritní bannery';
	@override String get desktopWebView => 'Výchozí desktopový WebView';
	@override String get desktopWebViewSubtitle => 'Použít desktopový Chrome user-agent';
	@override String get adBlocker => 'Blokátor reklam';
	@override String get quietHours => 'Tiché hodiny';
	@override String get organizationApp => 'Organizace a aplikace';
	@override String get manageTags => 'Spravovat štítky';
	@override String get backupRestore => 'Záloha a obnova';
	@override String get recentlyDeleted => 'Nedávno smazané';
	@override String get permissions => 'Oprávnění';
	@override String get aboutTrackUp => 'O aplikaci TrackUp';
	@override String get autoCheckUpdates => 'Automaticky kontrolovat aktualizace';
	@override String get autoCheckUpdatesSubtitle => 'Při otevření aplikace kontrolovat GitHub Releases';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Ztišit všechna upozornění od ${start} do ${end}';
	@override String get quietHoursSheetDesc => 'Ztišit všechna oznámení a alarmy s vysokou prioritou během tohoto okna.';
	@override String get quietHoursStart => 'Čas začátku';
	@override String get quietHoursEnd => 'Čas konce';
	@override String get saveQuietHours => 'Uložit tichý režim';
	@override String get quietHoursAllowAlarms => 'Povolit alarmy s vysokou prioritou';
	@override String get quietHoursAllowAlarmsSubtitle => 'Přesto spouštět celoobrazovkové alarmy během tichého režimu';
}

// Path: permissions
class _Translations$permissions$cs extends Translations$permissions$en {
	_Translations$permissions$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Oprávnění';
	@override String get refreshStatus => 'Obnovit stav';
	@override String get priceDropNotifications => 'Oznámení o poklesu ceny';
	@override String get priceDropNotificationsDesc => 'Povoluje aplikaci TrackUp zobrazovat bannery při poklesu ceny nebo dosažení cíle.';
	@override String get enableNotifications => 'Povolit oznámení';
	@override String get granted => 'Povoleno';
	@override String get unrestrictedBackgroundChecks => 'Neomezené kontroly na pozadí';
	@override String get unrestrictedBackgroundChecksDesc => 'Otevře nastavení baterie Androidu pro volbu Neomezeno u aplikace TrackUp.';
	@override String get openBatterySettings => 'Otevřít nastavení baterie';
	@override String get unrestricted => 'Neomezeno';
	@override String get lastBackgroundSweep => 'Poslední kontrola na pozadí';
	@override String get openSystemSettings => 'Otevřít systémová nastavení';
	@override String get alarmsReminders => 'Budíky a připomenutí';
	@override String get alarmsRemindersDesc => 'Umožní položkám s vysokou prioritou okamžitě spustit alarm (respektuje tichý režim).';
	@override String get allowed => 'Povoleno';
	@override String get openAlarmSettings => 'Otevřít nastavení budíků';
	@override String get fullScreenAlarms => 'Celoobrazovkové alarmy';
	@override String get fullScreenAlarmsDesc => 'Umožňuje zobrazit alarmy s vysokou prioritou přes celou obrazovku na zamčené obrazovce i nad ostatními aplikacemi.';
	@override String get openFullScreenAlarmSettings => 'Otevřít nastavení celé obrazovky';
}

// Path: about
class _Translations$about$cs extends Translations$about$en {
	_Translations$about$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'O aplikaci TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Plně open-source, soukromý sledovač cen běžící ze 100 % na vašem zařízení. Bez účtů, reklam a sběru dat.';
	@override String get builtBy => 'Autor: Burhanuddin Bohra';
	@override String get version => 'Verze';
	@override String get diagnosticsDebug => 'Diagnostika a ladicí nástroje';
	@override String get sourceCode => 'Zdrojový kód';
	@override String get releasesUpdates => 'Vydání a aktualizace';
	@override String get releasesSubtitle => 'Nové soubory APK na GitHub Releases';
	@override String get reportBug => 'Nahlásit chybu nebo navrhnout funkci';
	@override String get reportBugSubtitle => 'Otevřít issue na GitHubu';
	@override String get license => 'Licence';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'Open-source licence';
	@override String get openSourceLicensesSubtitle => 'Zobrazit upozornění balíčků třetích stran';
	@override String get openLinkError => 'Odkaz se nepodařilo otevřít v prohlížeči.';
	@override String get checkForUpdates => 'Zkontrolovat aktualizace';
	@override String get checkingForUpdates => 'Kontrola GitHub Releases...';
	@override String get upToDate => 'Již používáte nejnovější verzi.';
	@override String get updateCheckFailed => 'Aktualizace se nyní nepodařilo zkontrolovat.';
}

// Path: productDetails
class _Translations$productDetails$cs extends Translations$productDetails$en {
	_Translations$productDetails$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get current => 'Aktuální';
	@override String get target => 'Cíl';
	@override String get notSet => 'Nenastaveno';
	@override String lowest({required Object range}) => 'Nejnižší (${range})';
	@override String highest({required Object range}) => 'Nejvyšší (${range})';
	@override String get priceHistory => 'Historie cen';
	@override String get watchLog => 'Záznam sledování';
	@override String get checkNow => 'Zkontrolovat';
	@override String get clearLog => 'Vymazat záznam';
	@override String get watchLogCleared => 'Záznam sledování vymazán.';
}

// Path: update
class _Translations$update$cs extends Translations$update$en {
	_Translations$update$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Je dostupná aktualizace';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Co je nového';
	@override String get noReleaseNotes => 'Opravy chyb a vylepšení výkonu.';
	@override String get updateNow => 'Aktualizovat nyní';
	@override String get downloadApk => 'Stáhnout APK';
	@override String downloading({required Object percent}) => 'Stahování APK... ${percent}%';
	@override String get verifyingSha256 => 'Ověřování kontrolního součtu SHA-256...';
	@override String get startingInstaller => 'Otevírání instalátoru Android...';
	@override String savedToDownloads({required Object path}) => 'Uloženo do ${path}';
	@override String get installPermissionNeeded => 'Povolte aplikaci TrackUp instalovat aktualizace v nastavení Androidu a poté klepněte znovu na Aktualizovat nyní.';
	@override String get openSettings => 'Otevřít nastavení';
	@override String get skipVersion => 'Přeskočit tuto verzi';
	@override String get viewOnGithub => 'Zobrazit na GitHubu';
	@override String get cancelDownload => 'Zrušit';
	@override String downloadFailed({required Object error}) => 'Aktualizace selhala: ${error}';
}

// Path: alarm
class _Translations$alarm$cs extends Translations$alarm$en {
	_Translations$alarm$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Budík s vysokou prioritou';
	@override String get subtitleDefault => 'Spustit upozornění jako alarm (respektuje tichý režim)';
	@override String get subtitlePrice => 'Alarm při změně ceny (respektuje tichý režim)';
	@override String get subtitleVisual => 'Alarm při výrazné vizuální změně (respektuje tichý režim)';
	@override String get badge => 'Budík';
	@override String get permissionSnackBar => 'Povolte pro TrackUp oprávnění „Budíky a připomenutí“, aby upozornění spolehlivě fungovala.';
}

// Path: visual
class _Translations$visual$cs extends Translations$visual$en {
	_Translations$visual$cs._(TranslationsCs root) : this._root = root, super.internal(root);

	final TranslationsCs _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Vybrat cenu';
	@override String get trackVisual => 'Sledovat vzhled';
	@override String get badge => 'Vizuální';
	@override String get visualWatch => 'Vizuální sledování';
	@override String get fullView => 'Celý náhled';
	@override String get cropRegion => 'Výřez oblasti';
	@override String get cropHint => 'Přetáhněte rámeček nebo rohy pro označení sledované oblasti.';
	@override String get scrollHint => 'Posuňte stránku na sledovanou část a pořiďte snímek.';
	@override String get capturing => 'Snímání...';
	@override String get captureAndTrack => 'Zachytit a sledovat';
	@override String get captureFailed => 'Snímek obrazovky se nepodařilo pořídit. Zkuste to znovu.';
	@override String get confirmTitle => 'Sledovat vizuální změny';
	@override String get watchName => 'Název sledování';
	@override String alertThresholdTitle({required Object percent}) => 'Práh upozornění: ${percent}% vizuální změny';
	@override String alertThresholdSubtitle({required Object percent}) => 'Upozornit při změně alespoň ${percent}% zachycené oblasti.';
	@override String get thresholdLabel => 'Práh vizuální změny';
	@override String get updateBaseline => 'Aktualizovat výchozí stav';
	@override String get saveVisualWatch => 'Uložit vizuální sledování';
	@override String get recaptureArea => 'Znovu zachytit stránku / oblast';
	@override String get recaptureShort => 'Znovu zachytit';
	@override String get baseline => 'Výchozí';
	@override String changedStatus({required Object percent}) => 'Změněno · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Beze změny · ${percent}%';
	@override String get modeLabel => 'Režim';
	@override String get lastDiffLabel => 'Poslední rozdíl';
	@override String get thresholdMetric => 'Práh';
	@override String get statusLabel => 'Stav';
	@override String get statusChanged => 'Změněno';
	@override String get statusUnchanged => 'Beze změny';
	@override String get diffTab => 'Vizuální rozdíl';
	@override String get comparisonTitle => 'Vizuální srovnání';
	@override String get viewOriginal => 'Původní';
	@override String get viewLatest => 'Nejnovější';
	@override String get viewBefore => 'Před';
	@override String get viewDiff => 'Rozdíl';
	@override String get noScreenshotYet => 'Zatím nebyl pořízen žádný snímek.';
	@override String get noVisualChangeYet => 'Zatím nebyla zaznamenána žádná vizuální změna.';
	@override String get setAsBaseline => 'Nastavit jako výchozí';
	@override String get baselineUpdated => 'Výchozí snímek byl aktualizován.';
	@override String get logChanged => 'Zjištěna vizuální změna';
	@override String get logNoChangeSingle => 'Žádná vizuální změna';
	@override String logNoChangeMany({required Object count}) => 'Žádná vizuální změna · ${count} kontrol';
	@override String get notifBadge => 'VIZUÁLNÍ';
	@override String notifDetail({required Object percent}) => 'Vizuální změna (+${percent}%)';
}

/// The flat map containing all translations for locale <cs>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsCs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Zrušit',
			'common.save' => 'Uložit',
			'common.continueLabel' => 'Pokračovat',
			'common.close' => 'Zavřít',
			'common.search' => 'Hledat',
			'common.clear' => 'Vymazat',
			'common.done' => 'Hotovo',
			'common.reset' => 'Resetovat',
			'common.paste' => 'Vložit',
			'languagePicker.title' => 'Vybrat jazyk',
			'languagePicker.searchHint' => 'Hledat jazyk nebo region...',
			'languagePicker.defaultBadge' => 'Výchozí',
			'onboarding.skip' => 'Přeskočit',
			'onboarding.next' => 'Další',
			'onboarding.getStarted' => 'Začít',
			'onboarding.languageTitle' => 'Vyberte svůj jazyk',
			'onboarding.languageBody' => 'Vyberte preferovaný jazyk pro TrackUp. Výchozí je angličtina a jazyk můžete kdykoli změnit v Nastavení.',
			'onboarding.chooseLanguage' => 'Změnit jazyk',
			'onboarding.privateTitle' => 'Soukromí na prvním místě',
			'onboarding.privateBody' => 'Získávání cen, detekce anomálií i historie cen zůstávají výhradně ve vašem zařízení — bez účtů či externích serverů.',
			'onboarding.pickerTitle' => 'Klepněte na libovolnou cenu',
			'onboarding.pickerBody' => 'Prohlížejte obchody přímo v TrackUp, automaticky zavírejte okna cookies a klepnutím na cenu ji začněte sledovat.',
			'onboarding.chartsTitle' => 'Chytré grafy a ochrana',
			'onboarding.chartsBody' => 'Sledujte 365denní trendy a cílové ceny, zatímco podezřelé poklesy jsou před upozorněním automaticky ověřeny.',
			'onboarding.alertsTitle' => 'Okamžitá upozornění a tiché hodiny',
			'onboarding.alertsBody' => 'Dostávejte upozornění při poklesu ceny, dosažení cíle nebo naskladnění — včetně tichých hodin a karet nabídek.',
			'onboarding.openSourceTitle' => '100% Open Source a bez limitů',
			'onboarding.openSourceBody' => 'Žádné předplatné, žádné poplatky, žádné reklamy ani omezení položek. Všechny funkce TrackUp jsou zdarma.',
			'onboarding.notificationsTitle' => 'Povolit upozornění na pokles ceny',
			'onboarding.notificationsBody' => 'Zapněte oznámení, aby vás TrackUp mohl okamžitě upozornit při poklesu ceny nebo dosažení cíle.',
			'onboarding.allowNotifications' => 'Povolit oznámení',
			'onboarding.notificationsEnabled' => 'Oznámení povolena',
			'onboarding.batteryTitle' => 'Neomezené kontroly na pozadí',
			'onboarding.batteryBody' => 'V optimalizaci baterie Androidu nastavte TrackUp na Neomezeno, aby naplánované kontroly spolehlivě běžely.',
			'onboarding.openBatterySettings' => 'Otevřít nastavení baterie',
			'onboarding.batteryUnrestricted' => 'Baterie bez omezení',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Zobrazení složek',
			'home.listView' => 'Zobrazení seznamu',
			'home.sortWatchlist' => 'Seřadit seznam',
			'home.notifications' => 'Oznámení',
			'home.settings' => 'Nastavení',
			'home.search' => 'Hledat',
			'home.clearSelection' => 'Zrušit výběr',
			'home.backToFolders' => 'Zpět do složek',
			'home.selectAll' => 'Vybrat vše',
			'home.pauseSelected' => 'Pozastavit vybrané',
			'home.resumeSelected' => 'Obnovit vybrané',
			'home.deleteSelected' => 'Smazat vybrané',
			'home.totalSaved' => 'Celkem ušetřeno',
			'home.checkAll' => 'Zkontrolovat vše',
			'home.tracked' => 'Sledováno',
			'home.priceDrops' => 'Slevy',
			'home.lastCheck' => 'Poslední kontr.',
			'home.filterAll' => 'Vše',
			'home.filterActive' => 'Aktivní',
			'home.filterPriceDropped' => 'Zlevněno',
			'home.filterTargetHit' => 'Cíl splněn',
			'home.filterErrors' => 'Chyby',
			'home.filterPaused' => 'Pozastaveno',
			'home.trackProduct' => 'Sledovat produkt',
			'home.trackFirstProduct' => 'Sledovat první produkt',
			'home.resetFilters' => 'Resetovat filtry',
			'home.emptyTitle' => 'Váš seznam je připraven',
			'home.emptyBody' => 'Přidejte odkaz na obchod a klepněte na cenu na stránce pro soukromé sledování přímo v zařízení.',
			'home.noMatchTitle' => 'Žádné odpovídající položky',
			'home.noMatchBody' => 'Zkuste změnit filtry nebo vymazat aktuální výběr.',
			'home.checking' => 'Kontroluji...',
			'trackSheet.title' => 'Sledovat produkt',
			'trackSheet.subtitle' => 'Zadejte nebo vložte odkaz na produkt z libovolného obchodu pro načtení stránky a výběr ceny.',
			'trackSheet.urlLabel' => 'URL produktu',
			'trackSheet.pasteFromClipboard' => 'Vložit ze schránky',
			'trackSheet.continueLabel' => 'Pokračovat',
			'trackSheet.clearUrl' => 'Vymazat URL',
			'trackSheet.invalidUrl' => 'Zadejte platnou http:// nebo https:// adresu',
			'trackSheet.emptyClipboard' => 'Schránka neobsahuje žádný odkaz.',
			'settings.title' => 'Nastavení',
			'settings.appearance' => 'Vzhled',
			'settings.theme' => 'Motiv',
			'settings.themeSystem' => 'Systém',
			'settings.themeLight' => 'Světlý',
			'settings.themeDark' => 'Tmavý',
			'settings.dynamicColors' => 'Dynamické barvy',
			'settings.dynamicColorsSubtitle' => 'Přizpůsobit barvám tapety, je-li podporováno',
			'settings.accentTone' => 'Barva zvýraznění',
			'settings.language' => 'Jazyk',
			'settings.displaySize' => 'Velikost zobrazení (DPI)',
			'settings.displaySizeSubtitle' => 'Změnit měřítko celého rozhraní',
			'settings.trackingNotifications' => 'Sledování a oznámení',
			'settings.checkInterval' => 'Interval kontroly',
			'settings.defaultCurrency' => 'Výchozí měna',
			'settings.lastBackgroundSweep' => 'Poslední kontrola na pozadí',
			'settings.noSweepYet' => 'Zatím nebyla zaznamenána žádná kontrola',
			'settings.headsUpPriceRises' => 'Vyskakovací upozornění při zdražení',
			'settings.headsUpSubtitle' => 'Zobrazit prioritní bannery',
			'settings.desktopWebView' => 'Výchozí desktopový WebView',
			'settings.desktopWebViewSubtitle' => 'Použít desktopový Chrome user-agent',
			'settings.adBlocker' => 'Blokátor reklam',
			'settings.quietHours' => 'Tiché hodiny',
			'settings.organizationApp' => 'Organizace a aplikace',
			'settings.manageTags' => 'Spravovat štítky',
			'settings.backupRestore' => 'Záloha a obnova',
			'settings.recentlyDeleted' => 'Nedávno smazané',
			'settings.permissions' => 'Oprávnění',
			'settings.aboutTrackUp' => 'O aplikaci TrackUp',
			'settings.autoCheckUpdates' => 'Automaticky kontrolovat aktualizace',
			'settings.autoCheckUpdatesSubtitle' => 'Při otevření aplikace kontrolovat GitHub Releases',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Ztišit všechna upozornění od ${start} do ${end}',
			'settings.quietHoursSheetDesc' => 'Ztišit všechna oznámení a alarmy s vysokou prioritou během tohoto okna.',
			'settings.quietHoursStart' => 'Čas začátku',
			'settings.quietHoursEnd' => 'Čas konce',
			'settings.saveQuietHours' => 'Uložit tichý režim',
			'settings.quietHoursAllowAlarms' => 'Povolit alarmy s vysokou prioritou',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Přesto spouštět celoobrazovkové alarmy během tichého režimu',
			'permissions.title' => 'Oprávnění',
			'permissions.refreshStatus' => 'Obnovit stav',
			'permissions.priceDropNotifications' => 'Oznámení o poklesu ceny',
			'permissions.priceDropNotificationsDesc' => 'Povoluje aplikaci TrackUp zobrazovat bannery při poklesu ceny nebo dosažení cíle.',
			'permissions.enableNotifications' => 'Povolit oznámení',
			'permissions.granted' => 'Povoleno',
			'permissions.unrestrictedBackgroundChecks' => 'Neomezené kontroly na pozadí',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Otevře nastavení baterie Androidu pro volbu Neomezeno u aplikace TrackUp.',
			'permissions.openBatterySettings' => 'Otevřít nastavení baterie',
			'permissions.unrestricted' => 'Neomezeno',
			'permissions.lastBackgroundSweep' => 'Poslední kontrola na pozadí',
			'permissions.openSystemSettings' => 'Otevřít systémová nastavení',
			'permissions.alarmsReminders' => 'Budíky a připomenutí',
			'permissions.alarmsRemindersDesc' => 'Umožní položkám s vysokou prioritou okamžitě spustit alarm (respektuje tichý režim).',
			'permissions.allowed' => 'Povoleno',
			'permissions.openAlarmSettings' => 'Otevřít nastavení budíků',
			'permissions.fullScreenAlarms' => 'Celoobrazovkové alarmy',
			'permissions.fullScreenAlarmsDesc' => 'Umožňuje zobrazit alarmy s vysokou prioritou přes celou obrazovku na zamčené obrazovce i nad ostatními aplikacemi.',
			'permissions.openFullScreenAlarmSettings' => 'Otevřít nastavení celé obrazovky',
			'about.title' => 'O aplikaci TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Plně open-source, soukromý sledovač cen běžící ze 100 % na vašem zařízení. Bez účtů, reklam a sběru dat.',
			'about.builtBy' => 'Autor: Burhanuddin Bohra',
			'about.version' => 'Verze',
			'about.diagnosticsDebug' => 'Diagnostika a ladicí nástroje',
			'about.sourceCode' => 'Zdrojový kód',
			'about.releasesUpdates' => 'Vydání a aktualizace',
			'about.releasesSubtitle' => 'Nové soubory APK na GitHub Releases',
			'about.reportBug' => 'Nahlásit chybu nebo navrhnout funkci',
			'about.reportBugSubtitle' => 'Otevřít issue na GitHubu',
			'about.license' => 'Licence',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'Open-source licence',
			'about.openSourceLicensesSubtitle' => 'Zobrazit upozornění balíčků třetích stran',
			'about.openLinkError' => 'Odkaz se nepodařilo otevřít v prohlížeči.',
			'about.checkForUpdates' => 'Zkontrolovat aktualizace',
			'about.checkingForUpdates' => 'Kontrola GitHub Releases...',
			'about.upToDate' => 'Již používáte nejnovější verzi.',
			'about.updateCheckFailed' => 'Aktualizace se nyní nepodařilo zkontrolovat.',
			'productDetails.current' => 'Aktuální',
			'productDetails.target' => 'Cíl',
			'productDetails.notSet' => 'Nenastaveno',
			'productDetails.lowest' => ({required Object range}) => 'Nejnižší (${range})',
			'productDetails.highest' => ({required Object range}) => 'Nejvyšší (${range})',
			'productDetails.priceHistory' => 'Historie cen',
			'productDetails.watchLog' => 'Záznam sledování',
			'productDetails.checkNow' => 'Zkontrolovat',
			'productDetails.clearLog' => 'Vymazat záznam',
			'productDetails.watchLogCleared' => 'Záznam sledování vymazán.',
			'update.title' => 'Je dostupná aktualizace',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Co je nového',
			'update.noReleaseNotes' => 'Opravy chyb a vylepšení výkonu.',
			'update.updateNow' => 'Aktualizovat nyní',
			'update.downloadApk' => 'Stáhnout APK',
			'update.downloading' => ({required Object percent}) => 'Stahování APK... ${percent}%',
			'update.verifyingSha256' => 'Ověřování kontrolního součtu SHA-256...',
			'update.startingInstaller' => 'Otevírání instalátoru Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Uloženo do ${path}',
			'update.installPermissionNeeded' => 'Povolte aplikaci TrackUp instalovat aktualizace v nastavení Androidu a poté klepněte znovu na Aktualizovat nyní.',
			'update.openSettings' => 'Otevřít nastavení',
			'update.skipVersion' => 'Přeskočit tuto verzi',
			'update.viewOnGithub' => 'Zobrazit na GitHubu',
			'update.cancelDownload' => 'Zrušit',
			'update.downloadFailed' => ({required Object error}) => 'Aktualizace selhala: ${error}',
			'alarm.title' => 'Budík s vysokou prioritou',
			'alarm.subtitleDefault' => 'Spustit upozornění jako alarm (respektuje tichý režim)',
			'alarm.subtitlePrice' => 'Alarm při změně ceny (respektuje tichý režim)',
			'alarm.subtitleVisual' => 'Alarm při výrazné vizuální změně (respektuje tichý režim)',
			'alarm.badge' => 'Budík',
			'alarm.permissionSnackBar' => 'Povolte pro TrackUp oprávnění „Budíky a připomenutí“, aby upozornění spolehlivě fungovala.',
			'visual.pickPrice' => 'Vybrat cenu',
			'visual.trackVisual' => 'Sledovat vzhled',
			'visual.badge' => 'Vizuální',
			'visual.visualWatch' => 'Vizuální sledování',
			'visual.fullView' => 'Celý náhled',
			'visual.cropRegion' => 'Výřez oblasti',
			'visual.cropHint' => 'Přetáhněte rámeček nebo rohy pro označení sledované oblasti.',
			'visual.scrollHint' => 'Posuňte stránku na sledovanou část a pořiďte snímek.',
			'visual.capturing' => 'Snímání...',
			'visual.captureAndTrack' => 'Zachytit a sledovat',
			'visual.captureFailed' => 'Snímek obrazovky se nepodařilo pořídit. Zkuste to znovu.',
			'visual.confirmTitle' => 'Sledovat vizuální změny',
			'visual.watchName' => 'Název sledování',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Práh upozornění: ${percent}% vizuální změny',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Upozornit při změně alespoň ${percent}% zachycené oblasti.',
			'visual.thresholdLabel' => 'Práh vizuální změny',
			'visual.updateBaseline' => 'Aktualizovat výchozí stav',
			'visual.saveVisualWatch' => 'Uložit vizuální sledování',
			'visual.recaptureArea' => 'Znovu zachytit stránku / oblast',
			'visual.recaptureShort' => 'Znovu zachytit',
			'visual.baseline' => 'Výchozí',
			'visual.changedStatus' => ({required Object percent}) => 'Změněno · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Beze změny · ${percent}%',
			'visual.modeLabel' => 'Režim',
			'visual.lastDiffLabel' => 'Poslední rozdíl',
			'visual.thresholdMetric' => 'Práh',
			'visual.statusLabel' => 'Stav',
			'visual.statusChanged' => 'Změněno',
			'visual.statusUnchanged' => 'Beze změny',
			'visual.diffTab' => 'Vizuální rozdíl',
			'visual.comparisonTitle' => 'Vizuální srovnání',
			'visual.viewOriginal' => 'Původní',
			'visual.viewLatest' => 'Nejnovější',
			'visual.viewBefore' => 'Před',
			'visual.viewDiff' => 'Rozdíl',
			'visual.noScreenshotYet' => 'Zatím nebyl pořízen žádný snímek.',
			'visual.noVisualChangeYet' => 'Zatím nebyla zaznamenána žádná vizuální změna.',
			'visual.setAsBaseline' => 'Nastavit jako výchozí',
			'visual.baselineUpdated' => 'Výchozí snímek byl aktualizován.',
			'visual.logChanged' => 'Zjištěna vizuální změna',
			'visual.logNoChangeSingle' => 'Žádná vizuální změna',
			'visual.logNoChangeMany' => ({required Object count}) => 'Žádná vizuální změna · ${count} kontrol',
			'visual.notifBadge' => 'VIZUÁLNÍ',
			'visual.notifDetail' => ({required Object percent}) => 'Vizuální změna (+${percent}%)',
			_ => null,
		};
	}
}
