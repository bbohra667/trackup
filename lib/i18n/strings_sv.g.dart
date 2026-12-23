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
class TranslationsSv extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsSv({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.sv,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <sv>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsSv _root = this; // ignore: unused_field

	@override 
	TranslationsSv $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsSv(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$sv common = _Translations$common$sv._(_root);
	@override late final _Translations$languagePicker$sv languagePicker = _Translations$languagePicker$sv._(_root);
	@override late final _Translations$onboarding$sv onboarding = _Translations$onboarding$sv._(_root);
	@override late final _Translations$home$sv home = _Translations$home$sv._(_root);
	@override late final _Translations$trackSheet$sv trackSheet = _Translations$trackSheet$sv._(_root);
	@override late final _Translations$settings$sv settings = _Translations$settings$sv._(_root);
	@override late final _Translations$permissions$sv permissions = _Translations$permissions$sv._(_root);
	@override late final _Translations$about$sv about = _Translations$about$sv._(_root);
	@override late final _Translations$productDetails$sv productDetails = _Translations$productDetails$sv._(_root);
	@override late final _Translations$update$sv update = _Translations$update$sv._(_root);
	@override late final _Translations$alarm$sv alarm = _Translations$alarm$sv._(_root);
	@override late final _Translations$visual$sv visual = _Translations$visual$sv._(_root);
}

// Path: common
class _Translations$common$sv extends Translations$common$en {
	_Translations$common$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Avbryt';
	@override String get save => 'Spara';
	@override String get continueLabel => 'Fortsätt';
	@override String get close => 'Stäng';
	@override String get search => 'Sök';
	@override String get clear => 'Rensa';
	@override String get done => 'Klar';
	@override String get reset => 'Återställ';
	@override String get paste => 'Klistra in';
}

// Path: languagePicker
class _Translations$languagePicker$sv extends Translations$languagePicker$en {
	_Translations$languagePicker$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get title => 'Välj språk';
	@override String get searchHint => 'Sök språk eller region...';
	@override String get defaultBadge => 'Standard';
}

// Path: onboarding
class _Translations$onboarding$sv extends Translations$onboarding$en {
	_Translations$onboarding$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Hoppa över';
	@override String get next => 'Nästa';
	@override String get getStarted => 'Kom igång';
	@override String get languageTitle => 'Välj ditt språk';
	@override String get languageBody => 'Välj ditt föredragna språk för TrackUp. Engelska är förvalt och kan ändras när som helst i Inställningar.';
	@override String get chooseLanguage => 'Byt språk';
	@override String get privateTitle => 'Privat från grunden';
	@override String get privateBody => 'All prisavläsning, avvikelsekontroll och prishistorik stannar lokalt på din enhet — utan konton eller externa servrar.';
	@override String get pickerTitle => 'Tryck på valfritt pris i valfri butik';
	@override String get pickerBody => 'Surfa direkt i TrackUp, stäng cookie-rutor automatiskt och tryck på priset för att börja bevaka.';
	@override String get chartsTitle => 'Smarta grafer och skydd';
	@override String get chartsBody => 'Utforska 365-dagars pristrender och målpriser medan misstänkta prisfall verifieras automatiskt före avisering.';
	@override String get alertsTitle => 'Direktvarningar och tysta timmar';
	@override String get alertsBody => 'Få notiser när priser sjunker, når ditt mål eller kommer åter i lager — med tysta timmar och delning av erbjudandekort.';
	@override String get openSourceTitle => '100% Öppen källkod & Obegränsat';
	@override String get openSourceBody => 'Inga prenumerationer, inga betalväggar, inga annonser och inga gränser. Allt i TrackUp är helt gratis.';
	@override String get notificationsTitle => 'Tillåt prissänkningsnotiser';
	@override String get notificationsBody => 'Aktivera notiser så att TrackUp kan meddela dig direkt när ett bevakat pris sjunker eller når ditt mål.';
	@override String get allowNotifications => 'Tillåt notiser';
	@override String get notificationsEnabled => 'Notiser aktiverade';
	@override String get batteryTitle => 'Obegränsade bakgrundskontroller';
	@override String get batteryBody => 'Ställ in TrackUp som Obegränsad under Androids batterioptimering så att schemalagda kontroller fungerar tillförlitligt.';
	@override String get openBatterySettings => 'Öppna batteriinställningar';
	@override String get batteryUnrestricted => 'Batteri obegränsat';
}

// Path: home
class _Translations$home$sv extends Translations$home$en {
	_Translations$home$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Mappvy';
	@override String get listView => 'Listvy';
	@override String get sortWatchlist => 'Sortera lista';
	@override String get notifications => 'Notiser';
	@override String get settings => 'Inställningar';
	@override String get search => 'Sök';
	@override String get clearSelection => 'Rensa markering';
	@override String get backToFolders => 'Tillbaka till mappar';
	@override String get selectAll => 'Markera alla';
	@override String get pauseSelected => 'Pausa markerade';
	@override String get resumeSelected => 'Återuppta markerade';
	@override String get deleteSelected => 'Ta bort markerade';
	@override String get totalSaved => 'Totalt sparat';
	@override String get checkAll => 'Kontrollera alla';
	@override String get tracked => 'Bevakade';
	@override String get priceDrops => 'Prisfall';
	@override String get lastCheck => 'Senaste koll';
	@override String get filterAll => 'Alla';
	@override String get filterActive => 'Aktiva';
	@override String get filterPriceDropped => 'Prissänkt';
	@override String get filterTargetHit => 'Mål nått';
	@override String get filterErrors => 'Fel';
	@override String get filterPaused => 'Pausade';
	@override String get trackProduct => 'Bevaka produkt';
	@override String get trackFirstProduct => 'Bevaka första produkten';
	@override String get resetFilters => 'Återställ filter';
	@override String get emptyTitle => 'Din bevakningslista är redo';
	@override String get emptyBody => 'Lägg till valfri butikslänk och tryck på priset på sidan för att starta privat prisbevakning på enheten.';
	@override String get noMatchTitle => 'Inga matchande objekt';
	@override String get noMatchBody => 'Prova att byta filter eller rensa ditt val.';
	@override String get checking => 'Kontrollerar...';
}

// Path: trackSheet
class _Translations$trackSheet$sv extends Translations$trackSheet$en {
	_Translations$trackSheet$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bevaka produkt';
	@override String get subtitle => 'Ange eller klistra in en produktlänk för att läsa in sidan och välja pris.';
	@override String get urlLabel => 'Produkt-URL';
	@override String get pasteFromClipboard => 'Klistra in från urklipp';
	@override String get continueLabel => 'Fortsätt';
	@override String get clearUrl => 'Rensa URL';
	@override String get invalidUrl => 'Ange en giltig http:// eller https:// produkt-URL';
	@override String get emptyClipboard => 'Urklipp innehåller ingen länk.';
}

// Path: settings
class _Translations$settings$sv extends Translations$settings$en {
	_Translations$settings$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inställningar';
	@override String get appearance => 'Utseende';
	@override String get theme => 'Tema';
	@override String get themeSystem => 'System';
	@override String get themeLight => 'Ljust';
	@override String get themeDark => 'Mörkt';
	@override String get dynamicColors => 'Dynamiska färger';
	@override String get dynamicColorsSubtitle => 'Matcha bakgrundens färgpalett om det stöds';
	@override String get accentTone => 'Accentfärg';
	@override String get language => 'Språk';
	@override String get displaySize => 'Visningsstorlek (DPI)';
	@override String get displaySizeSubtitle => 'Ändra skala för hela appens gränssnitt';
	@override String get trackingNotifications => 'Bevakning & notiser';
	@override String get checkInterval => 'Kontrollintervall';
	@override String get defaultCurrency => 'Standardvaluta';
	@override String get lastBackgroundSweep => 'Senaste bakgrundskontroll';
	@override String get noSweepYet => 'Ingen bakgrundskontroll registrerad ännu';
	@override String get headsUpPriceRises => 'Popup-varning vid prishöjning';
	@override String get headsUpSubtitle => 'Visa prioriterade popup-banderoller';
	@override String get desktopWebView => 'Standard skrivbords-WebView';
	@override String get desktopWebViewSubtitle => 'Använd skrivbords-Chrome user-agent';
	@override String get adBlocker => 'Annonsblockerare';
	@override String get quietHours => 'Tysta timmar';
	@override String get organizationApp => 'Organisation & app';
	@override String get manageTags => 'Hantera taggar';
	@override String get backupRestore => 'Säkerhetskopia & återställ';
	@override String get recentlyDeleted => 'Nyligen borttagna';
	@override String get permissions => 'Behörigheter';
	@override String get aboutTrackUp => 'Om TrackUp';
	@override String get autoCheckUpdates => 'Sök efter uppdateringar automatiskt';
	@override String get autoCheckUpdatesSubtitle => 'Kontrollera GitHub Releases när appen öppnas';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Tysta alla aviseringar från ${start} till ${end}';
	@override String get quietHoursSheetDesc => 'Tysta alla aviseringar och högprioriterade larm under detta intervall.';
	@override String get quietHoursStart => 'Starttid';
	@override String get quietHoursEnd => 'Sluttid';
	@override String get saveQuietHours => 'Spara tysta timmar';
	@override String get quietHoursAllowAlarms => 'Tillåt högprioriterade larm';
	@override String get quietHoursAllowAlarmsSubtitle => 'Låt helskärmslarm ljuda även under tysta timmar';
}

// Path: permissions
class _Translations$permissions$sv extends Translations$permissions$en {
	_Translations$permissions$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get title => 'Behörigheter';
	@override String get refreshStatus => 'Uppdatera status';
	@override String get priceDropNotifications => 'Prissänkningsnotiser';
	@override String get priceDropNotificationsDesc => 'Låter TrackUp visa varningar när priser sjunker eller når ditt mål.';
	@override String get enableNotifications => 'Aktivera notiser';
	@override String get granted => 'Beviljad';
	@override String get unrestrictedBackgroundChecks => 'Obegränsade bakgrundskontroller';
	@override String get unrestrictedBackgroundChecksDesc => 'Öppnar Androids batterioptimering så du kan ställa in TrackUp som Obegränsad.';
	@override String get openBatterySettings => 'Öppna batteriinställningar';
	@override String get unrestricted => 'Obegränsad';
	@override String get lastBackgroundSweep => 'Senaste bakgrundskontroll';
	@override String get openSystemSettings => 'Öppna systeminställningar';
	@override String get alarmsReminders => 'Alarm & påminnelser';
	@override String get alarmsRemindersDesc => 'Låter högprioriterade objekt utlösa larm omedelbart (respekterar tysta timmar).';
	@override String get allowed => 'Tillåtet';
	@override String get openAlarmSettings => 'Öppna larminställningar';
	@override String get fullScreenAlarms => 'Helskärmslarm';
	@override String get fullScreenAlarmsDesc => 'Låter högprioriterade larm visas i helskärm på låsskärmen och över andra appar.';
	@override String get openFullScreenAlarmSettings => 'Öppna helskärmsinställningar';
}

// Path: about
class _Translations$about$sv extends Translations$about$en {
	_Translations$about$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get title => 'Om TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'En helt öppen och privat prisbevakare som körs 100 % på din enhet. Inga konton, inga annonser och ingen datainsamling.';
	@override String get builtBy => 'Skapad av Burhanuddin Bohra';
	@override String get version => 'Version';
	@override String get diagnosticsDebug => 'Diagnostik & felsökning';
	@override String get sourceCode => 'Källkod';
	@override String get releasesUpdates => 'Versioner & uppdateringar';
	@override String get releasesSubtitle => 'Kolla GitHub Releases för nya APK-filer';
	@override String get reportBug => 'Rapportera bugg eller föreslå funktion';
	@override String get reportBugSubtitle => 'Öppna ett ärende på GitHub';
	@override String get license => 'Licens';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'Öppen källkodslicenser';
	@override String get openSourceLicensesSubtitle => 'Visa tredjepartspakets notiser';
	@override String get openLinkError => 'Kunde inte öppna länken i webbläsaren.';
	@override String get checkForUpdates => 'Sök efter uppdateringar';
	@override String get checkingForUpdates => 'Kontrollerar GitHub Releases...';
	@override String get upToDate => 'Du har redan den senaste versionen.';
	@override String get updateCheckFailed => 'Kunde inte söka efter uppdateringar just nu.';
}

// Path: productDetails
class _Translations$productDetails$sv extends Translations$productDetails$en {
	_Translations$productDetails$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get current => 'Aktuellt';
	@override String get target => 'Mål';
	@override String get notSet => 'Ej angett';
	@override String lowest({required Object range}) => 'Lägsta (${range})';
	@override String highest({required Object range}) => 'Högsta (${range})';
	@override String get priceHistory => 'Prishistorik';
	@override String get watchLog => 'Bevakningslogg';
	@override String get checkNow => 'Kontrollera nu';
	@override String get clearLog => 'Rensa logg';
	@override String get watchLogCleared => 'Bevakningsloggen rensad.';
}

// Path: update
class _Translations$update$sv extends Translations$update$en {
	_Translations$update$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get title => 'Uppdatering tillgänglig';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Nyheter';
	@override String get noReleaseNotes => 'Buggfixar och prestandaförbättringar.';
	@override String get updateNow => 'Uppdatera nu';
	@override String get downloadApk => 'Ladda ner APK';
	@override String downloading({required Object percent}) => 'Laddar ner APK... ${percent}%';
	@override String get verifyingSha256 => 'Verifierar SHA-256-kontrollsumma...';
	@override String get startingInstaller => 'Öppnar Android-installeraren...';
	@override String savedToDownloads({required Object path}) => 'Sparad i ${path}';
	@override String get installPermissionNeeded => 'Tillåt TrackUp att installera uppdateringar i Android-inställningarna och tryck sedan på Uppdatera nu igen.';
	@override String get openSettings => 'Öppna inställningar';
	@override String get skipVersion => 'Hoppa över den här versionen';
	@override String get viewOnGithub => 'Visa på GitHub';
	@override String get cancelDownload => 'Avbryt';
	@override String downloadFailed({required Object error}) => 'Uppdateringen misslyckades: ${error}';
}

// Path: alarm
class _Translations$alarm$sv extends Translations$alarm$en {
	_Translations$alarm$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get title => 'Högprioriterat alarm';
	@override String get subtitleDefault => 'Utlös larmavisering (respekterar tysta timmar)';
	@override String get subtitlePrice => 'Larm vid prisändring (respekterar tysta timmar)';
	@override String get subtitleVisual => 'Larm vid stor visuell ändring (respekterar tysta timmar)';
	@override String get badge => 'Alarm';
	@override String get permissionSnackBar => 'Tillåt ”Alarm och påminnelser” för TrackUp så att prioriterade alarm ringer tillförlitligt.';
}

// Path: visual
class _Translations$visual$sv extends Translations$visual$en {
	_Translations$visual$sv._(TranslationsSv root) : this._root = root, super.internal(root);

	final TranslationsSv _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Välj pris';
	@override String get trackVisual => 'Spåra visuellt';
	@override String get badge => 'Visuell';
	@override String get visualWatch => 'Visuell bevakning';
	@override String get fullView => 'Hel vy';
	@override String get cropRegion => 'Beskär område';
	@override String get cropHint => 'Dra rutan eller hörnen för att rama in området.';
	@override String get scrollHint => 'Skrolla till delen du vill bevaka och ta en bild.';
	@override String get capturing => 'Fångar...';
	@override String get captureAndTrack => 'Fånga & spåra';
	@override String get captureFailed => 'Kunde inte ta skärmbild. Försök igen.';
	@override String get confirmTitle => 'Spåra visuella ändringar';
	@override String get watchName => 'Namn';
	@override String alertThresholdTitle({required Object percent}) => 'Varningsgräns: ${percent}% visuell ändring';
	@override String alertThresholdSubtitle({required Object percent}) => 'Meddela när minst ${percent}% av området ändras.';
	@override String get thresholdLabel => 'Gräns för visuell ändring';
	@override String get updateBaseline => 'Uppdatera referens';
	@override String get saveVisualWatch => 'Spara visuell bevakning';
	@override String get recaptureArea => 'Ta ny bild av sida / område';
	@override String get recaptureShort => 'Ta ny bild';
	@override String get baseline => 'Referens';
	@override String changedStatus({required Object percent}) => 'Ändrad · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Ingen ändring · ${percent}%';
	@override String get modeLabel => 'Läge';
	@override String get lastDiffLabel => 'Senaste diff';
	@override String get thresholdMetric => 'Gräns';
	@override String get statusLabel => 'Status';
	@override String get statusChanged => 'Ändrad';
	@override String get statusUnchanged => 'Oförändrad';
	@override String get diffTab => 'Visuell diff';
	@override String get comparisonTitle => 'Visuell jämförelse';
	@override String get viewOriginal => 'Original';
	@override String get viewLatest => 'Senaste';
	@override String get viewBefore => 'Före';
	@override String get viewDiff => 'Diff';
	@override String get noScreenshotYet => 'Ingen skärmbild ännu.';
	@override String get noVisualChangeYet => 'Ingen visuell ändring registrerad.';
	@override String get setAsBaseline => 'Sätt som referens';
	@override String get baselineUpdated => 'Referensbild uppdaterad.';
	@override String get logChanged => 'Visuell ändring upptäckt';
	@override String get logNoChangeSingle => 'Ingen visuell ändring';
	@override String logNoChangeMany({required Object count}) => 'Ingen visuell ändring · ${count} kontroller';
	@override String get notifBadge => 'VISUELL';
	@override String notifDetail({required Object percent}) => 'Visuell ändring (+${percent}%)';
}

/// The flat map containing all translations for locale <sv>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsSv {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Avbryt',
			'common.save' => 'Spara',
			'common.continueLabel' => 'Fortsätt',
			'common.close' => 'Stäng',
			'common.search' => 'Sök',
			'common.clear' => 'Rensa',
			'common.done' => 'Klar',
			'common.reset' => 'Återställ',
			'common.paste' => 'Klistra in',
			'languagePicker.title' => 'Välj språk',
			'languagePicker.searchHint' => 'Sök språk eller region...',
			'languagePicker.defaultBadge' => 'Standard',
			'onboarding.skip' => 'Hoppa över',
			'onboarding.next' => 'Nästa',
			'onboarding.getStarted' => 'Kom igång',
			'onboarding.languageTitle' => 'Välj ditt språk',
			'onboarding.languageBody' => 'Välj ditt föredragna språk för TrackUp. Engelska är förvalt och kan ändras när som helst i Inställningar.',
			'onboarding.chooseLanguage' => 'Byt språk',
			'onboarding.privateTitle' => 'Privat från grunden',
			'onboarding.privateBody' => 'All prisavläsning, avvikelsekontroll och prishistorik stannar lokalt på din enhet — utan konton eller externa servrar.',
			'onboarding.pickerTitle' => 'Tryck på valfritt pris i valfri butik',
			'onboarding.pickerBody' => 'Surfa direkt i TrackUp, stäng cookie-rutor automatiskt och tryck på priset för att börja bevaka.',
			'onboarding.chartsTitle' => 'Smarta grafer och skydd',
			'onboarding.chartsBody' => 'Utforska 365-dagars pristrender och målpriser medan misstänkta prisfall verifieras automatiskt före avisering.',
			'onboarding.alertsTitle' => 'Direktvarningar och tysta timmar',
			'onboarding.alertsBody' => 'Få notiser när priser sjunker, når ditt mål eller kommer åter i lager — med tysta timmar och delning av erbjudandekort.',
			'onboarding.openSourceTitle' => '100% Öppen källkod & Obegränsat',
			'onboarding.openSourceBody' => 'Inga prenumerationer, inga betalväggar, inga annonser och inga gränser. Allt i TrackUp är helt gratis.',
			'onboarding.notificationsTitle' => 'Tillåt prissänkningsnotiser',
			'onboarding.notificationsBody' => 'Aktivera notiser så att TrackUp kan meddela dig direkt när ett bevakat pris sjunker eller når ditt mål.',
			'onboarding.allowNotifications' => 'Tillåt notiser',
			'onboarding.notificationsEnabled' => 'Notiser aktiverade',
			'onboarding.batteryTitle' => 'Obegränsade bakgrundskontroller',
			'onboarding.batteryBody' => 'Ställ in TrackUp som Obegränsad under Androids batterioptimering så att schemalagda kontroller fungerar tillförlitligt.',
			'onboarding.openBatterySettings' => 'Öppna batteriinställningar',
			'onboarding.batteryUnrestricted' => 'Batteri obegränsat',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Mappvy',
			'home.listView' => 'Listvy',
			'home.sortWatchlist' => 'Sortera lista',
			'home.notifications' => 'Notiser',
			'home.settings' => 'Inställningar',
			'home.search' => 'Sök',
			'home.clearSelection' => 'Rensa markering',
			'home.backToFolders' => 'Tillbaka till mappar',
			'home.selectAll' => 'Markera alla',
			'home.pauseSelected' => 'Pausa markerade',
			'home.resumeSelected' => 'Återuppta markerade',
			'home.deleteSelected' => 'Ta bort markerade',
			'home.totalSaved' => 'Totalt sparat',
			'home.checkAll' => 'Kontrollera alla',
			'home.tracked' => 'Bevakade',
			'home.priceDrops' => 'Prisfall',
			'home.lastCheck' => 'Senaste koll',
			'home.filterAll' => 'Alla',
			'home.filterActive' => 'Aktiva',
			'home.filterPriceDropped' => 'Prissänkt',
			'home.filterTargetHit' => 'Mål nått',
			'home.filterErrors' => 'Fel',
			'home.filterPaused' => 'Pausade',
			'home.trackProduct' => 'Bevaka produkt',
			'home.trackFirstProduct' => 'Bevaka första produkten',
			'home.resetFilters' => 'Återställ filter',
			'home.emptyTitle' => 'Din bevakningslista är redo',
			'home.emptyBody' => 'Lägg till valfri butikslänk och tryck på priset på sidan för att starta privat prisbevakning på enheten.',
			'home.noMatchTitle' => 'Inga matchande objekt',
			'home.noMatchBody' => 'Prova att byta filter eller rensa ditt val.',
			'home.checking' => 'Kontrollerar...',
			'trackSheet.title' => 'Bevaka produkt',
			'trackSheet.subtitle' => 'Ange eller klistra in en produktlänk för att läsa in sidan och välja pris.',
			'trackSheet.urlLabel' => 'Produkt-URL',
			'trackSheet.pasteFromClipboard' => 'Klistra in från urklipp',
			'trackSheet.continueLabel' => 'Fortsätt',
			'trackSheet.clearUrl' => 'Rensa URL',
			'trackSheet.invalidUrl' => 'Ange en giltig http:// eller https:// produkt-URL',
			'trackSheet.emptyClipboard' => 'Urklipp innehåller ingen länk.',
			'settings.title' => 'Inställningar',
			'settings.appearance' => 'Utseende',
			'settings.theme' => 'Tema',
			'settings.themeSystem' => 'System',
			'settings.themeLight' => 'Ljust',
			'settings.themeDark' => 'Mörkt',
			'settings.dynamicColors' => 'Dynamiska färger',
			'settings.dynamicColorsSubtitle' => 'Matcha bakgrundens färgpalett om det stöds',
			'settings.accentTone' => 'Accentfärg',
			'settings.language' => 'Språk',
			'settings.displaySize' => 'Visningsstorlek (DPI)',
			'settings.displaySizeSubtitle' => 'Ändra skala för hela appens gränssnitt',
			'settings.trackingNotifications' => 'Bevakning & notiser',
			'settings.checkInterval' => 'Kontrollintervall',
			'settings.defaultCurrency' => 'Standardvaluta',
			'settings.lastBackgroundSweep' => 'Senaste bakgrundskontroll',
			'settings.noSweepYet' => 'Ingen bakgrundskontroll registrerad ännu',
			'settings.headsUpPriceRises' => 'Popup-varning vid prishöjning',
			'settings.headsUpSubtitle' => 'Visa prioriterade popup-banderoller',
			'settings.desktopWebView' => 'Standard skrivbords-WebView',
			'settings.desktopWebViewSubtitle' => 'Använd skrivbords-Chrome user-agent',
			'settings.adBlocker' => 'Annonsblockerare',
			'settings.quietHours' => 'Tysta timmar',
			'settings.organizationApp' => 'Organisation & app',
			'settings.manageTags' => 'Hantera taggar',
			'settings.backupRestore' => 'Säkerhetskopia & återställ',
			'settings.recentlyDeleted' => 'Nyligen borttagna',
			'settings.permissions' => 'Behörigheter',
			'settings.aboutTrackUp' => 'Om TrackUp',
			'settings.autoCheckUpdates' => 'Sök efter uppdateringar automatiskt',
			'settings.autoCheckUpdatesSubtitle' => 'Kontrollera GitHub Releases när appen öppnas',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Tysta alla aviseringar från ${start} till ${end}',
			'settings.quietHoursSheetDesc' => 'Tysta alla aviseringar och högprioriterade larm under detta intervall.',
			'settings.quietHoursStart' => 'Starttid',
			'settings.quietHoursEnd' => 'Sluttid',
			'settings.saveQuietHours' => 'Spara tysta timmar',
			'settings.quietHoursAllowAlarms' => 'Tillåt högprioriterade larm',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Låt helskärmslarm ljuda även under tysta timmar',
			'permissions.title' => 'Behörigheter',
			'permissions.refreshStatus' => 'Uppdatera status',
			'permissions.priceDropNotifications' => 'Prissänkningsnotiser',
			'permissions.priceDropNotificationsDesc' => 'Låter TrackUp visa varningar när priser sjunker eller når ditt mål.',
			'permissions.enableNotifications' => 'Aktivera notiser',
			'permissions.granted' => 'Beviljad',
			'permissions.unrestrictedBackgroundChecks' => 'Obegränsade bakgrundskontroller',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Öppnar Androids batterioptimering så du kan ställa in TrackUp som Obegränsad.',
			'permissions.openBatterySettings' => 'Öppna batteriinställningar',
			'permissions.unrestricted' => 'Obegränsad',
			'permissions.lastBackgroundSweep' => 'Senaste bakgrundskontroll',
			'permissions.openSystemSettings' => 'Öppna systeminställningar',
			'permissions.alarmsReminders' => 'Alarm & påminnelser',
			'permissions.alarmsRemindersDesc' => 'Låter högprioriterade objekt utlösa larm omedelbart (respekterar tysta timmar).',
			'permissions.allowed' => 'Tillåtet',
			'permissions.openAlarmSettings' => 'Öppna larminställningar',
			'permissions.fullScreenAlarms' => 'Helskärmslarm',
			'permissions.fullScreenAlarmsDesc' => 'Låter högprioriterade larm visas i helskärm på låsskärmen och över andra appar.',
			'permissions.openFullScreenAlarmSettings' => 'Öppna helskärmsinställningar',
			'about.title' => 'Om TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'En helt öppen och privat prisbevakare som körs 100 % på din enhet. Inga konton, inga annonser och ingen datainsamling.',
			'about.builtBy' => 'Skapad av Burhanuddin Bohra',
			'about.version' => 'Version',
			'about.diagnosticsDebug' => 'Diagnostik & felsökning',
			'about.sourceCode' => 'Källkod',
			'about.releasesUpdates' => 'Versioner & uppdateringar',
			'about.releasesSubtitle' => 'Kolla GitHub Releases för nya APK-filer',
			'about.reportBug' => 'Rapportera bugg eller föreslå funktion',
			'about.reportBugSubtitle' => 'Öppna ett ärende på GitHub',
			'about.license' => 'Licens',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'Öppen källkodslicenser',
			'about.openSourceLicensesSubtitle' => 'Visa tredjepartspakets notiser',
			'about.openLinkError' => 'Kunde inte öppna länken i webbläsaren.',
			'about.checkForUpdates' => 'Sök efter uppdateringar',
			'about.checkingForUpdates' => 'Kontrollerar GitHub Releases...',
			'about.upToDate' => 'Du har redan den senaste versionen.',
			'about.updateCheckFailed' => 'Kunde inte söka efter uppdateringar just nu.',
			'productDetails.current' => 'Aktuellt',
			'productDetails.target' => 'Mål',
			'productDetails.notSet' => 'Ej angett',
			'productDetails.lowest' => ({required Object range}) => 'Lägsta (${range})',
			'productDetails.highest' => ({required Object range}) => 'Högsta (${range})',
			'productDetails.priceHistory' => 'Prishistorik',
			'productDetails.watchLog' => 'Bevakningslogg',
			'productDetails.checkNow' => 'Kontrollera nu',
			'productDetails.clearLog' => 'Rensa logg',
			'productDetails.watchLogCleared' => 'Bevakningsloggen rensad.',
			'update.title' => 'Uppdatering tillgänglig',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Nyheter',
			'update.noReleaseNotes' => 'Buggfixar och prestandaförbättringar.',
			'update.updateNow' => 'Uppdatera nu',
			'update.downloadApk' => 'Ladda ner APK',
			'update.downloading' => ({required Object percent}) => 'Laddar ner APK... ${percent}%',
			'update.verifyingSha256' => 'Verifierar SHA-256-kontrollsumma...',
			'update.startingInstaller' => 'Öppnar Android-installeraren...',
			'update.savedToDownloads' => ({required Object path}) => 'Sparad i ${path}',
			'update.installPermissionNeeded' => 'Tillåt TrackUp att installera uppdateringar i Android-inställningarna och tryck sedan på Uppdatera nu igen.',
			'update.openSettings' => 'Öppna inställningar',
			'update.skipVersion' => 'Hoppa över den här versionen',
			'update.viewOnGithub' => 'Visa på GitHub',
			'update.cancelDownload' => 'Avbryt',
			'update.downloadFailed' => ({required Object error}) => 'Uppdateringen misslyckades: ${error}',
			'alarm.title' => 'Högprioriterat alarm',
			'alarm.subtitleDefault' => 'Utlös larmavisering (respekterar tysta timmar)',
			'alarm.subtitlePrice' => 'Larm vid prisändring (respekterar tysta timmar)',
			'alarm.subtitleVisual' => 'Larm vid stor visuell ändring (respekterar tysta timmar)',
			'alarm.badge' => 'Alarm',
			'alarm.permissionSnackBar' => 'Tillåt ”Alarm och påminnelser” för TrackUp så att prioriterade alarm ringer tillförlitligt.',
			'visual.pickPrice' => 'Välj pris',
			'visual.trackVisual' => 'Spåra visuellt',
			'visual.badge' => 'Visuell',
			'visual.visualWatch' => 'Visuell bevakning',
			'visual.fullView' => 'Hel vy',
			'visual.cropRegion' => 'Beskär område',
			'visual.cropHint' => 'Dra rutan eller hörnen för att rama in området.',
			'visual.scrollHint' => 'Skrolla till delen du vill bevaka och ta en bild.',
			'visual.capturing' => 'Fångar...',
			'visual.captureAndTrack' => 'Fånga & spåra',
			'visual.captureFailed' => 'Kunde inte ta skärmbild. Försök igen.',
			'visual.confirmTitle' => 'Spåra visuella ändringar',
			'visual.watchName' => 'Namn',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Varningsgräns: ${percent}% visuell ändring',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Meddela när minst ${percent}% av området ändras.',
			'visual.thresholdLabel' => 'Gräns för visuell ändring',
			'visual.updateBaseline' => 'Uppdatera referens',
			'visual.saveVisualWatch' => 'Spara visuell bevakning',
			'visual.recaptureArea' => 'Ta ny bild av sida / område',
			'visual.recaptureShort' => 'Ta ny bild',
			'visual.baseline' => 'Referens',
			'visual.changedStatus' => ({required Object percent}) => 'Ändrad · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Ingen ändring · ${percent}%',
			'visual.modeLabel' => 'Läge',
			'visual.lastDiffLabel' => 'Senaste diff',
			'visual.thresholdMetric' => 'Gräns',
			'visual.statusLabel' => 'Status',
			'visual.statusChanged' => 'Ändrad',
			'visual.statusUnchanged' => 'Oförändrad',
			'visual.diffTab' => 'Visuell diff',
			'visual.comparisonTitle' => 'Visuell jämförelse',
			'visual.viewOriginal' => 'Original',
			'visual.viewLatest' => 'Senaste',
			'visual.viewBefore' => 'Före',
			'visual.viewDiff' => 'Diff',
			'visual.noScreenshotYet' => 'Ingen skärmbild ännu.',
			'visual.noVisualChangeYet' => 'Ingen visuell ändring registrerad.',
			'visual.setAsBaseline' => 'Sätt som referens',
			'visual.baselineUpdated' => 'Referensbild uppdaterad.',
			'visual.logChanged' => 'Visuell ändring upptäckt',
			'visual.logNoChangeSingle' => 'Ingen visuell ändring',
			'visual.logNoChangeMany' => ({required Object count}) => 'Ingen visuell ändring · ${count} kontroller',
			'visual.notifBadge' => 'VISUELL',
			'visual.notifDetail' => ({required Object percent}) => 'Visuell ändring (+${percent}%)',
			_ => null,
		};
	}
}
