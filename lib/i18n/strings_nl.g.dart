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
class TranslationsNl extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsNl({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.nl,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <nl>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsNl _root = this; // ignore: unused_field

	@override 
	TranslationsNl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsNl(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$nl common = _Translations$common$nl._(_root);
	@override late final _Translations$languagePicker$nl languagePicker = _Translations$languagePicker$nl._(_root);
	@override late final _Translations$onboarding$nl onboarding = _Translations$onboarding$nl._(_root);
	@override late final _Translations$home$nl home = _Translations$home$nl._(_root);
	@override late final _Translations$trackSheet$nl trackSheet = _Translations$trackSheet$nl._(_root);
	@override late final _Translations$settings$nl settings = _Translations$settings$nl._(_root);
	@override late final _Translations$permissions$nl permissions = _Translations$permissions$nl._(_root);
	@override late final _Translations$about$nl about = _Translations$about$nl._(_root);
	@override late final _Translations$productDetails$nl productDetails = _Translations$productDetails$nl._(_root);
	@override late final _Translations$update$nl update = _Translations$update$nl._(_root);
}

// Path: common
class _Translations$common$nl extends Translations$common$en {
	_Translations$common$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Annuleren';
	@override String get save => 'Opslaan';
	@override String get continueLabel => 'Doorgaan';
	@override String get close => 'Sluiten';
	@override String get search => 'Zoeken';
	@override String get clear => 'Wissen';
	@override String get done => 'Klaar';
	@override String get reset => 'Herstellen';
	@override String get paste => 'Plakken';
}

// Path: languagePicker
class _Translations$languagePicker$nl extends Translations$languagePicker$en {
	_Translations$languagePicker$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Selecteer taal';
	@override String get searchHint => 'Zoek taal of regio...';
	@override String get defaultBadge => 'Standaard';
}

// Path: onboarding
class _Translations$onboarding$nl extends Translations$onboarding$en {
	_Translations$onboarding$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Overslaan';
	@override String get next => 'Volgende';
	@override String get getStarted => 'Aan de slag';
	@override String get languageTitle => 'Kies je taal';
	@override String get languageBody => 'Selecteer je voorkeurstaal voor TrackUp. Engels is standaard ingesteld en je kunt dit altijd wijzigen in Instellingen.';
	@override String get chooseLanguage => 'Taal wijzigen';
	@override String get privateTitle => 'Privé ontworpen';
	@override String get privateBody => 'Alle prijsextractie, afwijkingsdetectie en prijsgeschiedenis blijven strikt op je apparaat — zonder accounts of externe servers.';
	@override String get pickerTitle => 'Tik op elke prijs in elke winkel';
	@override String get pickerBody => 'Blader direct in TrackUp, sluit cookiepop-ups automatisch en tik op het prijskaartje om de prijs te volgen.';
	@override String get chartsTitle => 'Slimme grafieken en bescherming';
	@override String get chartsBody => 'Bekijk prijstrends over 365 dagen en streefprijzen terwijl verdachte dalingen automatisch worden geverifieerd.';
	@override String get alertsTitle => 'Directe meldingen met stille uren';
	@override String get alertsBody => 'Ontvang een melding bij prijsdalingen, streefprijzen of herbevoorrading — met stille uren en deelbare dealafbeeldingen.';
	@override String get openSourceTitle => '100% Open Source & Onbeperkt';
	@override String get openSourceBody => 'Geen abonnementen, geen betaalmuren, geen advertenties en geen limieten. Elke functie in TrackUp is gratis.';
	@override String get notificationsTitle => 'Prijsmeldingen toestaan';
	@override String get notificationsBody => 'Schakel meldingen in zodat TrackUp je direct waarschuwt zodra een prijs daalt, je doel bereikt of weer op voorraad is.';
	@override String get allowNotifications => 'Meldingen toestaan';
	@override String get notificationsEnabled => 'Meldingen ingeschakeld';
	@override String get batteryTitle => 'Onbeperkte achtergrondcontroles';
	@override String get batteryBody => 'Zet TrackUp op Onbeperkt in Android Batterijoptimalisatie zodat geplande controles betrouwbaar blijven draaien.';
	@override String get openBatterySettings => 'Batterij-instellingen openen';
	@override String get batteryUnrestricted => 'Batterij onbeperkt';
}

// Path: home
class _Translations$home$nl extends Translations$home$en {
	_Translations$home$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Mapweergave';
	@override String get listView => 'Lijstweergave';
	@override String get sortWatchlist => 'Volglijst sorteren';
	@override String get notifications => 'Meldingen';
	@override String get settings => 'Instellingen';
	@override String get search => 'Zoeken';
	@override String get clearSelection => 'Selectie wissen';
	@override String get backToFolders => 'Terug naar mappen';
	@override String get selectAll => 'Alles selecteren';
	@override String get pauseSelected => 'Selectie pauzeren';
	@override String get resumeSelected => 'Selectie hervatten';
	@override String get deleteSelected => 'Selectie verwijderen';
	@override String get totalSaved => 'Totaal bespaard';
	@override String get checkAll => 'Alles controleren';
	@override String get tracked => 'Gevolgd';
	@override String get priceDrops => 'Prijsdalingen';
	@override String get lastCheck => 'Laatste controle';
	@override String get filterAll => 'Alles';
	@override String get filterActive => 'Actief';
	@override String get filterPriceDropped => 'Gedaald';
	@override String get filterTargetHit => 'Doel bereikt';
	@override String get filterErrors => 'Fouten';
	@override String get filterPaused => 'Gepauzeerd';
	@override String get trackProduct => 'Product volgen';
	@override String get trackFirstProduct => 'Eerste product volgen';
	@override String get resetFilters => 'Filters herstellen';
	@override String get emptyTitle => 'Je volglijst is klaar';
	@override String get emptyBody => 'Voeg een winkellink toe en tik op de prijs op de pagina om privé op je apparaat prijzen te volgen.';
	@override String get noMatchTitle => 'Geen overeenkomende items';
	@override String get noMatchBody => 'Probeer een ander filter of wis je huidige selectie.';
	@override String get checking => 'Controleren...';
}

// Path: trackSheet
class _Translations$trackSheet$nl extends Translations$trackSheet$en {
	_Translations$trackSheet$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Product volgen';
	@override String get subtitle => 'Voer of plak een productlink in om de pagina te laden en de prijs te kiezen.';
	@override String get urlLabel => 'Product-URL';
	@override String get pasteFromClipboard => 'Plakken vanaf klembord';
	@override String get continueLabel => 'Doorgaan';
	@override String get clearUrl => 'URL wissen';
	@override String get invalidUrl => 'Voer een geldige http:// of https:// product-URL in';
	@override String get emptyClipboard => 'Klembord bevat geen link.';
}

// Path: settings
class _Translations$settings$nl extends Translations$settings$en {
	_Translations$settings$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Instellingen';
	@override String get appearance => 'Weergave';
	@override String get theme => 'Thema';
	@override String get themeSystem => 'Systeem';
	@override String get themeLight => 'Licht';
	@override String get themeDark => 'Donker';
	@override String get dynamicColors => 'Dynamische kleuren';
	@override String get dynamicColorsSubtitle => 'Achtergrondkleurenpalet overnemen indien ondersteund';
	@override String get accentTone => 'Accentkleur';
	@override String get language => 'Taal';
	@override String get displaySize => 'Weergavegrootte (DPI)';
	@override String get displaySizeSubtitle => 'Formaat van de hele app-interface aanpassen';
	@override String get trackingNotifications => 'Volgen & meldingen';
	@override String get checkInterval => 'Controle-interval';
	@override String get defaultCurrency => 'Standaardvaluta';
	@override String get lastBackgroundSweep => 'Laatste achtergrondcontrole';
	@override String get noSweepYet => 'Nog geen achtergrondcontrole uitgevoerd';
	@override String get headsUpPriceRises => 'Melding bij prijsstijging';
	@override String get headsUpSubtitle => 'Prioriteitsbanners tonen';
	@override String get desktopWebView => 'Standaard desktop-WebView';
	@override String get desktopWebViewSubtitle => 'Desktop Chrome user-agent gebruiken';
	@override String get adBlocker => 'Advertentieblokkering';
	@override String get quietHours => 'Stille uren';
	@override String get organizationApp => 'Organisatie & app';
	@override String get manageTags => 'Tags beheren';
	@override String get backupRestore => 'Back-up & herstel';
	@override String get recentlyDeleted => 'Onlangs verwijderd';
	@override String get permissions => 'Machtigingen';
	@override String get aboutTrackUp => 'Over TrackUp';
	@override String get autoCheckUpdates => 'Automatisch controleren op updates';
	@override String get autoCheckUpdatesSubtitle => 'Controleer GitHub Releases bij het openen van de app';
}

// Path: permissions
class _Translations$permissions$nl extends Translations$permissions$en {
	_Translations$permissions$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Machtigingen';
	@override String get refreshStatus => 'Status vernieuwen';
	@override String get priceDropNotifications => 'Prijsdaling-meldingen';
	@override String get priceDropNotificationsDesc => 'Staat TrackUp toe meldingen te tonen bij prijsdalingen of het bereiken van je doel.';
	@override String get enableNotifications => 'Meldingen inschakelen';
	@override String get granted => 'Toegestaan';
	@override String get unrestrictedBackgroundChecks => 'Onbeperkte achtergrondcontroles';
	@override String get unrestrictedBackgroundChecksDesc => 'Opent Android Batterijoptimalisatie zodat je TrackUp op Onbeperkt kunt zetten.';
	@override String get openBatterySettings => 'Batterij-instellingen openen';
	@override String get unrestricted => 'Onbeperkt';
	@override String get lastBackgroundSweep => 'Laatste achtergrondcontrole';
	@override String get openSystemSettings => 'Systeeminstellingen openen';
}

// Path: about
class _Translations$about$nl extends Translations$about$en {
	_Translations$about$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Over TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Een volledig open-source, privé prijstoezichthouder die 100% op je apparaat draait. Geen accounts, geen advertenties, geen dataverzameling.';
	@override String get builtBy => 'Gemaakt door Burhanuddin Bohra';
	@override String get version => 'Versie';
	@override String get diagnosticsDebug => 'Diagnostiek & debugtools';
	@override String get sourceCode => 'Broncode';
	@override String get releasesUpdates => 'Releases & updates';
	@override String get releasesSubtitle => 'Bekijk GitHub Releases voor nieuwe APK\'s';
	@override String get reportBug => 'Bug melden of functie aanvragen';
	@override String get reportBugSubtitle => 'Open een issue op GitHub';
	@override String get license => 'Licentie';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'Open-source licenties';
	@override String get openSourceLicensesSubtitle => 'Licentievermeldingen bekijken';
	@override String get openLinkError => 'Kan link niet openen in browser.';
	@override String get checkForUpdates => 'Controleren op updates';
	@override String get checkingForUpdates => 'GitHub Releases controleren...';
	@override String get upToDate => 'Je gebruikt al de nieuwste versie.';
	@override String get updateCheckFailed => 'Kan momenteel niet op updates controleren.';
}

// Path: productDetails
class _Translations$productDetails$nl extends Translations$productDetails$en {
	_Translations$productDetails$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get current => 'Huidig';
	@override String get target => 'Doel';
	@override String get notSet => 'Niet ingesteld';
	@override String lowest({required Object range}) => 'Laagste (${range})';
	@override String highest({required Object range}) => 'Hoogste (${range})';
	@override String get priceHistory => 'Prijsgeschiedenis';
	@override String get watchLog => 'Controlelog';
	@override String get checkNow => 'Nu controleren';
	@override String get clearLog => 'Log wissen';
	@override String get watchLogCleared => 'Controlelog gewist.';
}

// Path: update
class _Translations$update$nl extends Translations$update$en {
	_Translations$update$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Update beschikbaar';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Wat is er nieuw';
	@override String get noReleaseNotes => 'Bugfixes en prestatieverbeteringen.';
	@override String get updateNow => 'Nu bijwerken';
	@override String get downloadApk => 'APK downloaden';
	@override String downloading({required Object percent}) => 'APK downloaden... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256-controlesom verifiëren...';
	@override String get startingInstaller => 'Android-installatieprogramma openen...';
	@override String savedToDownloads({required Object path}) => 'Opgeslagen in ${path}';
	@override String get installPermissionNeeded => 'Geef TrackUp toestemming om updates te installeren in de Android-instellingen en tik daarna opnieuw op Nu bijwerken.';
	@override String get openSettings => 'Instellingen openen';
	@override String get skipVersion => 'Deze versie overslaan';
	@override String get viewOnGithub => 'Bekijken op GitHub';
	@override String get cancelDownload => 'Annuleren';
	@override String downloadFailed({required Object error}) => 'Update mislukt: ${error}';
}

/// The flat map containing all translations for locale <nl>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsNl {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Annuleren',
			'common.save' => 'Opslaan',
			'common.continueLabel' => 'Doorgaan',
			'common.close' => 'Sluiten',
			'common.search' => 'Zoeken',
			'common.clear' => 'Wissen',
			'common.done' => 'Klaar',
			'common.reset' => 'Herstellen',
			'common.paste' => 'Plakken',
			'languagePicker.title' => 'Selecteer taal',
			'languagePicker.searchHint' => 'Zoek taal of regio...',
			'languagePicker.defaultBadge' => 'Standaard',
			'onboarding.skip' => 'Overslaan',
			'onboarding.next' => 'Volgende',
			'onboarding.getStarted' => 'Aan de slag',
			'onboarding.languageTitle' => 'Kies je taal',
			'onboarding.languageBody' => 'Selecteer je voorkeurstaal voor TrackUp. Engels is standaard ingesteld en je kunt dit altijd wijzigen in Instellingen.',
			'onboarding.chooseLanguage' => 'Taal wijzigen',
			'onboarding.privateTitle' => 'Privé ontworpen',
			'onboarding.privateBody' => 'Alle prijsextractie, afwijkingsdetectie en prijsgeschiedenis blijven strikt op je apparaat — zonder accounts of externe servers.',
			'onboarding.pickerTitle' => 'Tik op elke prijs in elke winkel',
			'onboarding.pickerBody' => 'Blader direct in TrackUp, sluit cookiepop-ups automatisch en tik op het prijskaartje om de prijs te volgen.',
			'onboarding.chartsTitle' => 'Slimme grafieken en bescherming',
			'onboarding.chartsBody' => 'Bekijk prijstrends over 365 dagen en streefprijzen terwijl verdachte dalingen automatisch worden geverifieerd.',
			'onboarding.alertsTitle' => 'Directe meldingen met stille uren',
			'onboarding.alertsBody' => 'Ontvang een melding bij prijsdalingen, streefprijzen of herbevoorrading — met stille uren en deelbare dealafbeeldingen.',
			'onboarding.openSourceTitle' => '100% Open Source & Onbeperkt',
			'onboarding.openSourceBody' => 'Geen abonnementen, geen betaalmuren, geen advertenties en geen limieten. Elke functie in TrackUp is gratis.',
			'onboarding.notificationsTitle' => 'Prijsmeldingen toestaan',
			'onboarding.notificationsBody' => 'Schakel meldingen in zodat TrackUp je direct waarschuwt zodra een prijs daalt, je doel bereikt of weer op voorraad is.',
			'onboarding.allowNotifications' => 'Meldingen toestaan',
			'onboarding.notificationsEnabled' => 'Meldingen ingeschakeld',
			'onboarding.batteryTitle' => 'Onbeperkte achtergrondcontroles',
			'onboarding.batteryBody' => 'Zet TrackUp op Onbeperkt in Android Batterijoptimalisatie zodat geplande controles betrouwbaar blijven draaien.',
			'onboarding.openBatterySettings' => 'Batterij-instellingen openen',
			'onboarding.batteryUnrestricted' => 'Batterij onbeperkt',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Mapweergave',
			'home.listView' => 'Lijstweergave',
			'home.sortWatchlist' => 'Volglijst sorteren',
			'home.notifications' => 'Meldingen',
			'home.settings' => 'Instellingen',
			'home.search' => 'Zoeken',
			'home.clearSelection' => 'Selectie wissen',
			'home.backToFolders' => 'Terug naar mappen',
			'home.selectAll' => 'Alles selecteren',
			'home.pauseSelected' => 'Selectie pauzeren',
			'home.resumeSelected' => 'Selectie hervatten',
			'home.deleteSelected' => 'Selectie verwijderen',
			'home.totalSaved' => 'Totaal bespaard',
			'home.checkAll' => 'Alles controleren',
			'home.tracked' => 'Gevolgd',
			'home.priceDrops' => 'Prijsdalingen',
			'home.lastCheck' => 'Laatste controle',
			'home.filterAll' => 'Alles',
			'home.filterActive' => 'Actief',
			'home.filterPriceDropped' => 'Gedaald',
			'home.filterTargetHit' => 'Doel bereikt',
			'home.filterErrors' => 'Fouten',
			'home.filterPaused' => 'Gepauzeerd',
			'home.trackProduct' => 'Product volgen',
			'home.trackFirstProduct' => 'Eerste product volgen',
			'home.resetFilters' => 'Filters herstellen',
			'home.emptyTitle' => 'Je volglijst is klaar',
			'home.emptyBody' => 'Voeg een winkellink toe en tik op de prijs op de pagina om privé op je apparaat prijzen te volgen.',
			'home.noMatchTitle' => 'Geen overeenkomende items',
			'home.noMatchBody' => 'Probeer een ander filter of wis je huidige selectie.',
			'home.checking' => 'Controleren...',
			'trackSheet.title' => 'Product volgen',
			'trackSheet.subtitle' => 'Voer of plak een productlink in om de pagina te laden en de prijs te kiezen.',
			'trackSheet.urlLabel' => 'Product-URL',
			'trackSheet.pasteFromClipboard' => 'Plakken vanaf klembord',
			'trackSheet.continueLabel' => 'Doorgaan',
			'trackSheet.clearUrl' => 'URL wissen',
			'trackSheet.invalidUrl' => 'Voer een geldige http:// of https:// product-URL in',
			'trackSheet.emptyClipboard' => 'Klembord bevat geen link.',
			'settings.title' => 'Instellingen',
			'settings.appearance' => 'Weergave',
			'settings.theme' => 'Thema',
			'settings.themeSystem' => 'Systeem',
			'settings.themeLight' => 'Licht',
			'settings.themeDark' => 'Donker',
			'settings.dynamicColors' => 'Dynamische kleuren',
			'settings.dynamicColorsSubtitle' => 'Achtergrondkleurenpalet overnemen indien ondersteund',
			'settings.accentTone' => 'Accentkleur',
			'settings.language' => 'Taal',
			'settings.displaySize' => 'Weergavegrootte (DPI)',
			'settings.displaySizeSubtitle' => 'Formaat van de hele app-interface aanpassen',
			'settings.trackingNotifications' => 'Volgen & meldingen',
			'settings.checkInterval' => 'Controle-interval',
			'settings.defaultCurrency' => 'Standaardvaluta',
			'settings.lastBackgroundSweep' => 'Laatste achtergrondcontrole',
			'settings.noSweepYet' => 'Nog geen achtergrondcontrole uitgevoerd',
			'settings.headsUpPriceRises' => 'Melding bij prijsstijging',
			'settings.headsUpSubtitle' => 'Prioriteitsbanners tonen',
			'settings.desktopWebView' => 'Standaard desktop-WebView',
			'settings.desktopWebViewSubtitle' => 'Desktop Chrome user-agent gebruiken',
			'settings.adBlocker' => 'Advertentieblokkering',
			'settings.quietHours' => 'Stille uren',
			'settings.organizationApp' => 'Organisatie & app',
			'settings.manageTags' => 'Tags beheren',
			'settings.backupRestore' => 'Back-up & herstel',
			'settings.recentlyDeleted' => 'Onlangs verwijderd',
			'settings.permissions' => 'Machtigingen',
			'settings.aboutTrackUp' => 'Over TrackUp',
			'settings.autoCheckUpdates' => 'Automatisch controleren op updates',
			'settings.autoCheckUpdatesSubtitle' => 'Controleer GitHub Releases bij het openen van de app',
			'permissions.title' => 'Machtigingen',
			'permissions.refreshStatus' => 'Status vernieuwen',
			'permissions.priceDropNotifications' => 'Prijsdaling-meldingen',
			'permissions.priceDropNotificationsDesc' => 'Staat TrackUp toe meldingen te tonen bij prijsdalingen of het bereiken van je doel.',
			'permissions.enableNotifications' => 'Meldingen inschakelen',
			'permissions.granted' => 'Toegestaan',
			'permissions.unrestrictedBackgroundChecks' => 'Onbeperkte achtergrondcontroles',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Opent Android Batterijoptimalisatie zodat je TrackUp op Onbeperkt kunt zetten.',
			'permissions.openBatterySettings' => 'Batterij-instellingen openen',
			'permissions.unrestricted' => 'Onbeperkt',
			'permissions.lastBackgroundSweep' => 'Laatste achtergrondcontrole',
			'permissions.openSystemSettings' => 'Systeeminstellingen openen',
			'about.title' => 'Over TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Een volledig open-source, privé prijstoezichthouder die 100% op je apparaat draait. Geen accounts, geen advertenties, geen dataverzameling.',
			'about.builtBy' => 'Gemaakt door Burhanuddin Bohra',
			'about.version' => 'Versie',
			'about.diagnosticsDebug' => 'Diagnostiek & debugtools',
			'about.sourceCode' => 'Broncode',
			'about.releasesUpdates' => 'Releases & updates',
			'about.releasesSubtitle' => 'Bekijk GitHub Releases voor nieuwe APK\'s',
			'about.reportBug' => 'Bug melden of functie aanvragen',
			'about.reportBugSubtitle' => 'Open een issue op GitHub',
			'about.license' => 'Licentie',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'Open-source licenties',
			'about.openSourceLicensesSubtitle' => 'Licentievermeldingen bekijken',
			'about.openLinkError' => 'Kan link niet openen in browser.',
			'about.checkForUpdates' => 'Controleren op updates',
			'about.checkingForUpdates' => 'GitHub Releases controleren...',
			'about.upToDate' => 'Je gebruikt al de nieuwste versie.',
			'about.updateCheckFailed' => 'Kan momenteel niet op updates controleren.',
			'productDetails.current' => 'Huidig',
			'productDetails.target' => 'Doel',
			'productDetails.notSet' => 'Niet ingesteld',
			'productDetails.lowest' => ({required Object range}) => 'Laagste (${range})',
			'productDetails.highest' => ({required Object range}) => 'Hoogste (${range})',
			'productDetails.priceHistory' => 'Prijsgeschiedenis',
			'productDetails.watchLog' => 'Controlelog',
			'productDetails.checkNow' => 'Nu controleren',
			'productDetails.clearLog' => 'Log wissen',
			'productDetails.watchLogCleared' => 'Controlelog gewist.',
			'update.title' => 'Update beschikbaar',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Wat is er nieuw',
			'update.noReleaseNotes' => 'Bugfixes en prestatieverbeteringen.',
			'update.updateNow' => 'Nu bijwerken',
			'update.downloadApk' => 'APK downloaden',
			'update.downloading' => ({required Object percent}) => 'APK downloaden... ${percent}%',
			'update.verifyingSha256' => 'SHA-256-controlesom verifiëren...',
			'update.startingInstaller' => 'Android-installatieprogramma openen...',
			'update.savedToDownloads' => ({required Object path}) => 'Opgeslagen in ${path}',
			'update.installPermissionNeeded' => 'Geef TrackUp toestemming om updates te installeren in de Android-instellingen en tik daarna opnieuw op Nu bijwerken.',
			'update.openSettings' => 'Instellingen openen',
			'update.skipVersion' => 'Deze versie overslaan',
			'update.viewOnGithub' => 'Bekijken op GitHub',
			'update.cancelDownload' => 'Annuleren',
			'update.downloadFailed' => ({required Object error}) => 'Update mislukt: ${error}',
			_ => null,
		};
	}
}
