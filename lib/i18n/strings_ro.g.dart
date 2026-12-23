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
class TranslationsRo extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsRo({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ro,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ro>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsRo _root = this; // ignore: unused_field

	@override 
	TranslationsRo $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRo(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ro common = _Translations$common$ro._(_root);
	@override late final _Translations$languagePicker$ro languagePicker = _Translations$languagePicker$ro._(_root);
	@override late final _Translations$onboarding$ro onboarding = _Translations$onboarding$ro._(_root);
	@override late final _Translations$home$ro home = _Translations$home$ro._(_root);
	@override late final _Translations$trackSheet$ro trackSheet = _Translations$trackSheet$ro._(_root);
	@override late final _Translations$settings$ro settings = _Translations$settings$ro._(_root);
	@override late final _Translations$permissions$ro permissions = _Translations$permissions$ro._(_root);
	@override late final _Translations$about$ro about = _Translations$about$ro._(_root);
	@override late final _Translations$productDetails$ro productDetails = _Translations$productDetails$ro._(_root);
	@override late final _Translations$update$ro update = _Translations$update$ro._(_root);
	@override late final _Translations$alarm$ro alarm = _Translations$alarm$ro._(_root);
	@override late final _Translations$visual$ro visual = _Translations$visual$ro._(_root);
}

// Path: common
class _Translations$common$ro extends Translations$common$en {
	_Translations$common$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Anulează';
	@override String get save => 'Salvează';
	@override String get continueLabel => 'Continuă';
	@override String get close => 'Închide';
	@override String get search => 'Caută';
	@override String get clear => 'Șterge';
	@override String get done => 'Gata';
	@override String get reset => 'Resetează';
	@override String get paste => 'Lipește';
}

// Path: languagePicker
class _Translations$languagePicker$ro extends Translations$languagePicker$en {
	_Translations$languagePicker$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Selectează limba';
	@override String get searchHint => 'Caută limbă sau regiune...';
	@override String get defaultBadge => 'Implicită';
}

// Path: onboarding
class _Translations$onboarding$ro extends Translations$onboarding$en {
	_Translations$onboarding$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Omite';
	@override String get next => 'Înainte';
	@override String get getStarted => 'Începe';
	@override String get languageTitle => 'Alege-ți limba';
	@override String get languageBody => 'Selectează limba preferată pentru TrackUp. Engleza este implicită și o poți schimba oricând din Setări.';
	@override String get chooseLanguage => 'Schimbă limba';
	@override String get privateTitle => 'Confidențial din start';
	@override String get privateBody => 'Extragerea prețurilor, detecția anomaliilor și istoricul rămân strict pe dispozitivul tău — fără conturi sau servere externe.';
	@override String get pickerTitle => 'Atinge orice preț din orice magazin';
	@override String get pickerBody => 'Navighează direct în TrackUp, închide automat ferestrele cookie și atinge prețul pentru a-l urmări.';
	@override String get chartsTitle => 'Grafice inteligente și protecție';
	@override String get chartsBody => 'Explorează tendințele pe 365 de zile și prețurile țintă, în timp ce scăderile suspecte sunt verificate automat.';
	@override String get alertsTitle => 'Alerte instant și ore de liniște';
	@override String get alertsBody => 'Primești notificări când prețurile scad, ating ținta sau revin în stoc — cu ore de liniște și carduri de oferte.';
	@override String get openSourceTitle => '100% Open Source și nelimitat';
	@override String get openSourceBody => 'Fără abonamente, fără plăți ascunse, fără reclame și fără limite de produse. Totul este gratuit în TrackUp.';
	@override String get notificationsTitle => 'Permite alertele de preț';
	@override String get notificationsBody => 'Activează notificările ca TrackUp să te anunțe imediat ce un preț urmărit scade sau atinge ținta.';
	@override String get allowNotifications => 'Permite notificările';
	@override String get notificationsEnabled => 'Notificări activate';
	@override String get batteryTitle => 'Verificări în fundal fără restricții';
	@override String get batteryBody => 'Setează TrackUp pe Fără restricții în optimizarea bateriei Android pentru ca verificările programate să ruleze sigur.';
	@override String get openBatterySettings => 'Deschide setările bateriei';
	@override String get batteryUnrestricted => 'Baterie fără restricții';
}

// Path: home
class _Translations$home$ro extends Translations$home$en {
	_Translations$home$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Vizualizare dosare';
	@override String get listView => 'Vizualizare listă';
	@override String get sortWatchlist => 'Sortează lista';
	@override String get notifications => 'Notificări';
	@override String get settings => 'Setări';
	@override String get search => 'Caută';
	@override String get clearSelection => 'Anulează selecția';
	@override String get backToFolders => 'Înapoi la dosare';
	@override String get selectAll => 'Selectează tot';
	@override String get pauseSelected => 'Pune pe pauză';
	@override String get resumeSelected => 'Reia selecția';
	@override String get deleteSelected => 'Șterge selecția';
	@override String get totalSaved => 'Total economisit';
	@override String get checkAll => 'Verifică tot';
	@override String get tracked => 'Urmărite';
	@override String get priceDrops => 'Reduceri';
	@override String get lastCheck => 'Ultima verif.';
	@override String get filterAll => 'Toate';
	@override String get filterActive => 'Active';
	@override String get filterPriceDropped => 'Preț scăzut';
	@override String get filterTargetHit => 'Țintă atinsă';
	@override String get filterErrors => 'Erori';
	@override String get filterPaused => 'În pauză';
	@override String get trackProduct => 'Urmărește produs';
	@override String get trackFirstProduct => 'Urmărește primul produs';
	@override String get resetFilters => 'Resetează filtrele';
	@override String get emptyTitle => 'Lista ta este pregătită';
	@override String get emptyBody => 'Adaugă linkul oricărui magazin și atinge prețul din pagină pentru monitorizare privată pe dispozitiv.';
	@override String get noMatchTitle => 'Niciun rezultat';
	@override String get noMatchBody => 'Încearcă să schimbi filtrele sau să golești selecția activă.';
	@override String get checking => 'Se verifică...';
}

// Path: trackSheet
class _Translations$trackSheet$ro extends Translations$trackSheet$en {
	_Translations$trackSheet$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Urmărește produs';
	@override String get subtitle => 'Introdu sau lipește linkul oricărui produs pentru a încărca pagina și a alege prețul.';
	@override String get urlLabel => 'URL produs';
	@override String get pasteFromClipboard => 'Lipește din clipboard';
	@override String get continueLabel => 'Continuă';
	@override String get clearUrl => 'Șterge URL';
	@override String get invalidUrl => 'Introdu un URL http:// sau https:// valid';
	@override String get emptyClipboard => 'Clipboardul nu conține niciun link.';
}

// Path: settings
class _Translations$settings$ro extends Translations$settings$en {
	_Translations$settings$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Setări';
	@override String get appearance => 'Aspect';
	@override String get theme => 'Temă';
	@override String get themeSystem => 'Sistem';
	@override String get themeLight => 'Luminos';
	@override String get themeDark => 'Întunecat';
	@override String get dynamicColors => 'Culori dinamice';
	@override String get dynamicColorsSubtitle => 'Potrivește cu paleta fundalului când este suportat';
	@override String get accentTone => 'Culoare de accent';
	@override String get language => 'Limbă';
	@override String get displaySize => 'Dimensiune afișare (DPI)';
	@override String get displaySizeSubtitle => 'Redimensionează întreaga interfață a aplicației';
	@override String get trackingNotifications => 'Urmărire și notificări';
	@override String get checkInterval => 'Interval verificare';
	@override String get defaultCurrency => 'Monedă implicită';
	@override String get lastBackgroundSweep => 'Ultima verificare în fundal';
	@override String get noSweepYet => 'Nicio verificare în fundal înregistrată';
	@override String get headsUpPriceRises => 'Alerte pop-up la scumpire';
	@override String get headsUpSubtitle => 'Afișează bannere prioritare';
	@override String get desktopWebView => 'WebView desktop implicit';
	@override String get desktopWebViewSubtitle => 'Folosește user-agent Chrome desktop';
	@override String get adBlocker => 'Blocant reclame';
	@override String get quietHours => 'Ore de liniște';
	@override String get organizationApp => 'Organizare și aplicație';
	@override String get manageTags => 'Gestionează etichete';
	@override String get backupRestore => 'Backup și restaurare';
	@override String get recentlyDeleted => 'Șterse recent';
	@override String get permissions => 'Permisiuni';
	@override String get aboutTrackUp => 'Despre TrackUp';
	@override String get autoCheckUpdates => 'Verificare automată a actualizărilor';
	@override String get autoCheckUpdatesSubtitle => 'Verifică GitHub Releases la deschiderea aplicației';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Dezactivează sunetul tuturor alertelor între ${start} și ${end}';
	@override String get quietHoursSheetDesc => 'Dezactivează toate notificările și alarmele de prioritate ridicată în acest interval.';
	@override String get quietHoursStart => 'Ora de început';
	@override String get quietHoursEnd => 'Ora de sfârșit';
	@override String get saveQuietHours => 'Salvează orele de liniște';
	@override String get quietHoursAllowAlarms => 'Permite alarmele de prioritate ridicată';
	@override String get quietHoursAllowAlarmsSubtitle => 'Declanșează alarme pe tot ecranul și în orele de liniște';
}

// Path: permissions
class _Translations$permissions$ro extends Translations$permissions$en {
	_Translations$permissions$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Permisiuni';
	@override String get refreshStatus => 'Reîmprospătează starea';
	@override String get priceDropNotifications => 'Notificări de scădere a prețului';
	@override String get priceDropNotificationsDesc => 'Permite TrackUp să afișeze alerte când prețurile scad sau ating ținta.';
	@override String get enableNotifications => 'Activează notificările';
	@override String get granted => 'Acordată';
	@override String get unrestrictedBackgroundChecks => 'Verificări în fundal fără restricții';
	@override String get unrestrictedBackgroundChecksDesc => 'Deschide optimizarea bateriei Android pentru a seta TrackUp pe Fără restricții.';
	@override String get openBatterySettings => 'Deschide setările bateriei';
	@override String get unrestricted => 'Fără restricții';
	@override String get lastBackgroundSweep => 'Ultima verificare în fundal';
	@override String get openSystemSettings => 'Deschide setările de sistem';
	@override String get alarmsReminders => 'Alarme și mementouri';
	@override String get alarmsRemindersDesc => 'Permite articolelor prioritare să declanșeze alarme imediat (respectă orele de liniște).';
	@override String get allowed => 'Permis';
	@override String get openAlarmSettings => 'Deschide setările alarmelor';
	@override String get fullScreenAlarms => 'Alarme pe ecran complet';
	@override String get fullScreenAlarmsDesc => 'Permite afișarea alarmelor de prioritate mare pe ecran complet pe ecranul de blocare și peste alte aplicații.';
	@override String get openFullScreenAlarmSettings => 'Deschide setările ecran complet';
}

// Path: about
class _Translations$about$ro extends Translations$about$en {
	_Translations$about$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Despre TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Un tracker de prețuri open-source și privat care rulează 100% pe dispozitivul tău. Fără conturi, reclame sau colectare de date.';
	@override String get builtBy => 'Creat de Burhanuddin Bohra';
	@override String get version => 'Versiune';
	@override String get diagnosticsDebug => 'Diagnostic și depanare';
	@override String get sourceCode => 'Cod sursă';
	@override String get releasesUpdates => 'Versiuni și actualizări';
	@override String get releasesSubtitle => 'Verifică GitHub Releases pentru APK-uri noi';
	@override String get reportBug => 'Raportează un bug sau cere o funcție';
	@override String get reportBugSubtitle => 'Deschide un issue pe GitHub';
	@override String get license => 'Licență';
	@override String get licenseSubtitle => 'Licența Apache 2.0';
	@override String get openSourceLicenses => 'Licențe open-source';
	@override String get openSourceLicensesSubtitle => 'Vezi notificările pachetelor terțe';
	@override String get openLinkError => 'Nu s-a putut deschide linkul în browser.';
	@override String get checkForUpdates => 'Caută actualizări';
	@override String get checkingForUpdates => 'Se verifică GitHub Releases...';
	@override String get upToDate => 'Folosești deja cea mai recentă versiune.';
	@override String get updateCheckFailed => 'Nu s-au putut verifica actualizările acum.';
}

// Path: productDetails
class _Translations$productDetails$ro extends Translations$productDetails$en {
	_Translations$productDetails$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get current => 'Curent';
	@override String get target => 'Țintă';
	@override String get notSet => 'Nesetată';
	@override String lowest({required Object range}) => 'Minim (${range})';
	@override String highest({required Object range}) => 'Maxim (${range})';
	@override String get priceHistory => 'Istoric prețuri';
	@override String get watchLog => 'Jurnal verificări';
	@override String get checkNow => 'Verifică acum';
	@override String get clearLog => 'Șterge jurnalul';
	@override String get watchLogCleared => 'Jurnalul a fost șters.';
}

// Path: update
class _Translations$update$ro extends Translations$update$en {
	_Translations$update$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Actualizare disponibilă';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Noutăți';
	@override String get noReleaseNotes => 'Remedieri de erori și îmbunătățiri de performanță.';
	@override String get updateNow => 'Actualizează acum';
	@override String get downloadApk => 'Descarcă APK';
	@override String downloading({required Object percent}) => 'Se descarcă APK... ${percent}%';
	@override String get verifyingSha256 => 'Se verifică suma SHA-256...';
	@override String get startingInstaller => 'Se deschide programul de instalare Android...';
	@override String savedToDownloads({required Object path}) => 'Salvat în ${path}';
	@override String get installPermissionNeeded => 'Permite aplicației TrackUp să instaleze actualizări din setările Android, apoi atinge din nou Actualizează acum.';
	@override String get openSettings => 'Deschide setările';
	@override String get skipVersion => 'Omite această versiune';
	@override String get viewOnGithub => 'Vezi pe GitHub';
	@override String get cancelDownload => 'Anulează';
	@override String downloadFailed({required Object error}) => 'Actualizarea a eșuat: ${error}';
}

// Path: alarm
class _Translations$alarm$ro extends Translations$alarm$en {
	_Translations$alarm$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alarmă de prioritate mare';
	@override String get subtitleDefault => 'Declanșează alertă tip alarmă (respectă orele de liniște)';
	@override String get subtitlePrice => 'Alarmă la schimbarea prețului (respectă orele de liniște)';
	@override String get subtitleVisual => 'Alarmă la schimbare vizuală majoră (respectă orele de liniște)';
	@override String get badge => 'Alarmă';
	@override String get permissionSnackBar => 'Permite „Alarme și mementouri” pentru TrackUp pentru ca alarmele să sune sigur.';
}

// Path: visual
class _Translations$visual$ro extends Translations$visual$en {
	_Translations$visual$ro._(TranslationsRo root) : this._root = root, super.internal(root);

	final TranslationsRo _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Alege prețul';
	@override String get trackVisual => 'Urmărire vizuală';
	@override String get badge => 'Vizual';
	@override String get visualWatch => 'Monitorizare vizuală';
	@override String get fullView => 'Vedere completă';
	@override String get cropRegion => 'Decupează zona';
	@override String get cropHint => 'Trage chenarul sau colțurile pentru a selecta zona.';
	@override String get scrollHint => 'Derulează la secțiunea dorită și capturează.';
	@override String get capturing => 'Se capturează...';
	@override String get captureAndTrack => 'Capturează și urmărește';
	@override String get captureFailed => 'Nu s-a putut face captura. Încearcă din nou.';
	@override String get confirmTitle => 'Urmărește schimbări vizuale';
	@override String get watchName => 'Nume';
	@override String alertThresholdTitle({required Object percent}) => 'Prag alertă: ${percent}% schimbare vizuală';
	@override String alertThresholdSubtitle({required Object percent}) => 'Notifică când se schimbă cel puțin ${percent}% din zonă.';
	@override String get thresholdLabel => 'Prag schimbare vizuală';
	@override String get updateBaseline => 'Actualizează referința';
	@override String get saveVisualWatch => 'Salvează urmărirea';
	@override String get recaptureArea => 'Recapturează pagina / zona';
	@override String get recaptureShort => 'Recapturează';
	@override String get baseline => 'Referință';
	@override String changedStatus({required Object percent}) => 'Schimbat · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Fără schimbări · ${percent}%';
	@override String get modeLabel => 'Mod';
	@override String get lastDiffLabel => 'Ultima dif.';
	@override String get thresholdMetric => 'Prag';
	@override String get statusLabel => 'Stare';
	@override String get statusChanged => 'Schimbat';
	@override String get statusUnchanged => 'Neschimbat';
	@override String get diffTab => 'Dif. vizuală';
	@override String get comparisonTitle => 'Comparație vizuală';
	@override String get viewOriginal => 'Original';
	@override String get viewLatest => 'Ultima';
	@override String get viewBefore => 'Înainte';
	@override String get viewDiff => 'Dif.';
	@override String get noScreenshotYet => 'Nicio captură încă.';
	@override String get noVisualChangeYet => 'Nicio schimbare vizuală încă.';
	@override String get setAsBaseline => 'Setează ca referință';
	@override String get baselineUpdated => 'Captura de referință a fost actualizată.';
	@override String get logChanged => 'Schimbare vizuală detectată';
	@override String get logNoChangeSingle => 'Fără schimbare vizuală';
	@override String logNoChangeMany({required Object count}) => 'Fără schimbare vizuală · ${count} verificări';
	@override String get notifBadge => 'VIZUAL';
	@override String notifDetail({required Object percent}) => 'Schimbare vizuală (+${percent}%)';
}

/// The flat map containing all translations for locale <ro>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsRo {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Anulează',
			'common.save' => 'Salvează',
			'common.continueLabel' => 'Continuă',
			'common.close' => 'Închide',
			'common.search' => 'Caută',
			'common.clear' => 'Șterge',
			'common.done' => 'Gata',
			'common.reset' => 'Resetează',
			'common.paste' => 'Lipește',
			'languagePicker.title' => 'Selectează limba',
			'languagePicker.searchHint' => 'Caută limbă sau regiune...',
			'languagePicker.defaultBadge' => 'Implicită',
			'onboarding.skip' => 'Omite',
			'onboarding.next' => 'Înainte',
			'onboarding.getStarted' => 'Începe',
			'onboarding.languageTitle' => 'Alege-ți limba',
			'onboarding.languageBody' => 'Selectează limba preferată pentru TrackUp. Engleza este implicită și o poți schimba oricând din Setări.',
			'onboarding.chooseLanguage' => 'Schimbă limba',
			'onboarding.privateTitle' => 'Confidențial din start',
			'onboarding.privateBody' => 'Extragerea prețurilor, detecția anomaliilor și istoricul rămân strict pe dispozitivul tău — fără conturi sau servere externe.',
			'onboarding.pickerTitle' => 'Atinge orice preț din orice magazin',
			'onboarding.pickerBody' => 'Navighează direct în TrackUp, închide automat ferestrele cookie și atinge prețul pentru a-l urmări.',
			'onboarding.chartsTitle' => 'Grafice inteligente și protecție',
			'onboarding.chartsBody' => 'Explorează tendințele pe 365 de zile și prețurile țintă, în timp ce scăderile suspecte sunt verificate automat.',
			'onboarding.alertsTitle' => 'Alerte instant și ore de liniște',
			'onboarding.alertsBody' => 'Primești notificări când prețurile scad, ating ținta sau revin în stoc — cu ore de liniște și carduri de oferte.',
			'onboarding.openSourceTitle' => '100% Open Source și nelimitat',
			'onboarding.openSourceBody' => 'Fără abonamente, fără plăți ascunse, fără reclame și fără limite de produse. Totul este gratuit în TrackUp.',
			'onboarding.notificationsTitle' => 'Permite alertele de preț',
			'onboarding.notificationsBody' => 'Activează notificările ca TrackUp să te anunțe imediat ce un preț urmărit scade sau atinge ținta.',
			'onboarding.allowNotifications' => 'Permite notificările',
			'onboarding.notificationsEnabled' => 'Notificări activate',
			'onboarding.batteryTitle' => 'Verificări în fundal fără restricții',
			'onboarding.batteryBody' => 'Setează TrackUp pe Fără restricții în optimizarea bateriei Android pentru ca verificările programate să ruleze sigur.',
			'onboarding.openBatterySettings' => 'Deschide setările bateriei',
			'onboarding.batteryUnrestricted' => 'Baterie fără restricții',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Vizualizare dosare',
			'home.listView' => 'Vizualizare listă',
			'home.sortWatchlist' => 'Sortează lista',
			'home.notifications' => 'Notificări',
			'home.settings' => 'Setări',
			'home.search' => 'Caută',
			'home.clearSelection' => 'Anulează selecția',
			'home.backToFolders' => 'Înapoi la dosare',
			'home.selectAll' => 'Selectează tot',
			'home.pauseSelected' => 'Pune pe pauză',
			'home.resumeSelected' => 'Reia selecția',
			'home.deleteSelected' => 'Șterge selecția',
			'home.totalSaved' => 'Total economisit',
			'home.checkAll' => 'Verifică tot',
			'home.tracked' => 'Urmărite',
			'home.priceDrops' => 'Reduceri',
			'home.lastCheck' => 'Ultima verif.',
			'home.filterAll' => 'Toate',
			'home.filterActive' => 'Active',
			'home.filterPriceDropped' => 'Preț scăzut',
			'home.filterTargetHit' => 'Țintă atinsă',
			'home.filterErrors' => 'Erori',
			'home.filterPaused' => 'În pauză',
			'home.trackProduct' => 'Urmărește produs',
			'home.trackFirstProduct' => 'Urmărește primul produs',
			'home.resetFilters' => 'Resetează filtrele',
			'home.emptyTitle' => 'Lista ta este pregătită',
			'home.emptyBody' => 'Adaugă linkul oricărui magazin și atinge prețul din pagină pentru monitorizare privată pe dispozitiv.',
			'home.noMatchTitle' => 'Niciun rezultat',
			'home.noMatchBody' => 'Încearcă să schimbi filtrele sau să golești selecția activă.',
			'home.checking' => 'Se verifică...',
			'trackSheet.title' => 'Urmărește produs',
			'trackSheet.subtitle' => 'Introdu sau lipește linkul oricărui produs pentru a încărca pagina și a alege prețul.',
			'trackSheet.urlLabel' => 'URL produs',
			'trackSheet.pasteFromClipboard' => 'Lipește din clipboard',
			'trackSheet.continueLabel' => 'Continuă',
			'trackSheet.clearUrl' => 'Șterge URL',
			'trackSheet.invalidUrl' => 'Introdu un URL http:// sau https:// valid',
			'trackSheet.emptyClipboard' => 'Clipboardul nu conține niciun link.',
			'settings.title' => 'Setări',
			'settings.appearance' => 'Aspect',
			'settings.theme' => 'Temă',
			'settings.themeSystem' => 'Sistem',
			'settings.themeLight' => 'Luminos',
			'settings.themeDark' => 'Întunecat',
			'settings.dynamicColors' => 'Culori dinamice',
			'settings.dynamicColorsSubtitle' => 'Potrivește cu paleta fundalului când este suportat',
			'settings.accentTone' => 'Culoare de accent',
			'settings.language' => 'Limbă',
			'settings.displaySize' => 'Dimensiune afișare (DPI)',
			'settings.displaySizeSubtitle' => 'Redimensionează întreaga interfață a aplicației',
			'settings.trackingNotifications' => 'Urmărire și notificări',
			'settings.checkInterval' => 'Interval verificare',
			'settings.defaultCurrency' => 'Monedă implicită',
			'settings.lastBackgroundSweep' => 'Ultima verificare în fundal',
			'settings.noSweepYet' => 'Nicio verificare în fundal înregistrată',
			'settings.headsUpPriceRises' => 'Alerte pop-up la scumpire',
			'settings.headsUpSubtitle' => 'Afișează bannere prioritare',
			'settings.desktopWebView' => 'WebView desktop implicit',
			'settings.desktopWebViewSubtitle' => 'Folosește user-agent Chrome desktop',
			'settings.adBlocker' => 'Blocant reclame',
			'settings.quietHours' => 'Ore de liniște',
			'settings.organizationApp' => 'Organizare și aplicație',
			'settings.manageTags' => 'Gestionează etichete',
			'settings.backupRestore' => 'Backup și restaurare',
			'settings.recentlyDeleted' => 'Șterse recent',
			'settings.permissions' => 'Permisiuni',
			'settings.aboutTrackUp' => 'Despre TrackUp',
			'settings.autoCheckUpdates' => 'Verificare automată a actualizărilor',
			'settings.autoCheckUpdatesSubtitle' => 'Verifică GitHub Releases la deschiderea aplicației',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Dezactivează sunetul tuturor alertelor între ${start} și ${end}',
			'settings.quietHoursSheetDesc' => 'Dezactivează toate notificările și alarmele de prioritate ridicată în acest interval.',
			'settings.quietHoursStart' => 'Ora de început',
			'settings.quietHoursEnd' => 'Ora de sfârșit',
			'settings.saveQuietHours' => 'Salvează orele de liniște',
			'settings.quietHoursAllowAlarms' => 'Permite alarmele de prioritate ridicată',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Declanșează alarme pe tot ecranul și în orele de liniște',
			'permissions.title' => 'Permisiuni',
			'permissions.refreshStatus' => 'Reîmprospătează starea',
			'permissions.priceDropNotifications' => 'Notificări de scădere a prețului',
			'permissions.priceDropNotificationsDesc' => 'Permite TrackUp să afișeze alerte când prețurile scad sau ating ținta.',
			'permissions.enableNotifications' => 'Activează notificările',
			'permissions.granted' => 'Acordată',
			'permissions.unrestrictedBackgroundChecks' => 'Verificări în fundal fără restricții',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Deschide optimizarea bateriei Android pentru a seta TrackUp pe Fără restricții.',
			'permissions.openBatterySettings' => 'Deschide setările bateriei',
			'permissions.unrestricted' => 'Fără restricții',
			'permissions.lastBackgroundSweep' => 'Ultima verificare în fundal',
			'permissions.openSystemSettings' => 'Deschide setările de sistem',
			'permissions.alarmsReminders' => 'Alarme și mementouri',
			'permissions.alarmsRemindersDesc' => 'Permite articolelor prioritare să declanșeze alarme imediat (respectă orele de liniște).',
			'permissions.allowed' => 'Permis',
			'permissions.openAlarmSettings' => 'Deschide setările alarmelor',
			'permissions.fullScreenAlarms' => 'Alarme pe ecran complet',
			'permissions.fullScreenAlarmsDesc' => 'Permite afișarea alarmelor de prioritate mare pe ecran complet pe ecranul de blocare și peste alte aplicații.',
			'permissions.openFullScreenAlarmSettings' => 'Deschide setările ecran complet',
			'about.title' => 'Despre TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Un tracker de prețuri open-source și privat care rulează 100% pe dispozitivul tău. Fără conturi, reclame sau colectare de date.',
			'about.builtBy' => 'Creat de Burhanuddin Bohra',
			'about.version' => 'Versiune',
			'about.diagnosticsDebug' => 'Diagnostic și depanare',
			'about.sourceCode' => 'Cod sursă',
			'about.releasesUpdates' => 'Versiuni și actualizări',
			'about.releasesSubtitle' => 'Verifică GitHub Releases pentru APK-uri noi',
			'about.reportBug' => 'Raportează un bug sau cere o funcție',
			'about.reportBugSubtitle' => 'Deschide un issue pe GitHub',
			'about.license' => 'Licență',
			'about.licenseSubtitle' => 'Licența Apache 2.0',
			'about.openSourceLicenses' => 'Licențe open-source',
			'about.openSourceLicensesSubtitle' => 'Vezi notificările pachetelor terțe',
			'about.openLinkError' => 'Nu s-a putut deschide linkul în browser.',
			'about.checkForUpdates' => 'Caută actualizări',
			'about.checkingForUpdates' => 'Se verifică GitHub Releases...',
			'about.upToDate' => 'Folosești deja cea mai recentă versiune.',
			'about.updateCheckFailed' => 'Nu s-au putut verifica actualizările acum.',
			'productDetails.current' => 'Curent',
			'productDetails.target' => 'Țintă',
			'productDetails.notSet' => 'Nesetată',
			'productDetails.lowest' => ({required Object range}) => 'Minim (${range})',
			'productDetails.highest' => ({required Object range}) => 'Maxim (${range})',
			'productDetails.priceHistory' => 'Istoric prețuri',
			'productDetails.watchLog' => 'Jurnal verificări',
			'productDetails.checkNow' => 'Verifică acum',
			'productDetails.clearLog' => 'Șterge jurnalul',
			'productDetails.watchLogCleared' => 'Jurnalul a fost șters.',
			'update.title' => 'Actualizare disponibilă',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Noutăți',
			'update.noReleaseNotes' => 'Remedieri de erori și îmbunătățiri de performanță.',
			'update.updateNow' => 'Actualizează acum',
			'update.downloadApk' => 'Descarcă APK',
			'update.downloading' => ({required Object percent}) => 'Se descarcă APK... ${percent}%',
			'update.verifyingSha256' => 'Se verifică suma SHA-256...',
			'update.startingInstaller' => 'Se deschide programul de instalare Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Salvat în ${path}',
			'update.installPermissionNeeded' => 'Permite aplicației TrackUp să instaleze actualizări din setările Android, apoi atinge din nou Actualizează acum.',
			'update.openSettings' => 'Deschide setările',
			'update.skipVersion' => 'Omite această versiune',
			'update.viewOnGithub' => 'Vezi pe GitHub',
			'update.cancelDownload' => 'Anulează',
			'update.downloadFailed' => ({required Object error}) => 'Actualizarea a eșuat: ${error}',
			'alarm.title' => 'Alarmă de prioritate mare',
			'alarm.subtitleDefault' => 'Declanșează alertă tip alarmă (respectă orele de liniște)',
			'alarm.subtitlePrice' => 'Alarmă la schimbarea prețului (respectă orele de liniște)',
			'alarm.subtitleVisual' => 'Alarmă la schimbare vizuală majoră (respectă orele de liniște)',
			'alarm.badge' => 'Alarmă',
			'alarm.permissionSnackBar' => 'Permite „Alarme și mementouri” pentru TrackUp pentru ca alarmele să sune sigur.',
			'visual.pickPrice' => 'Alege prețul',
			'visual.trackVisual' => 'Urmărire vizuală',
			'visual.badge' => 'Vizual',
			'visual.visualWatch' => 'Monitorizare vizuală',
			'visual.fullView' => 'Vedere completă',
			'visual.cropRegion' => 'Decupează zona',
			'visual.cropHint' => 'Trage chenarul sau colțurile pentru a selecta zona.',
			'visual.scrollHint' => 'Derulează la secțiunea dorită și capturează.',
			'visual.capturing' => 'Se capturează...',
			'visual.captureAndTrack' => 'Capturează și urmărește',
			'visual.captureFailed' => 'Nu s-a putut face captura. Încearcă din nou.',
			'visual.confirmTitle' => 'Urmărește schimbări vizuale',
			'visual.watchName' => 'Nume',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Prag alertă: ${percent}% schimbare vizuală',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Notifică când se schimbă cel puțin ${percent}% din zonă.',
			'visual.thresholdLabel' => 'Prag schimbare vizuală',
			'visual.updateBaseline' => 'Actualizează referința',
			'visual.saveVisualWatch' => 'Salvează urmărirea',
			'visual.recaptureArea' => 'Recapturează pagina / zona',
			'visual.recaptureShort' => 'Recapturează',
			'visual.baseline' => 'Referință',
			'visual.changedStatus' => ({required Object percent}) => 'Schimbat · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Fără schimbări · ${percent}%',
			'visual.modeLabel' => 'Mod',
			'visual.lastDiffLabel' => 'Ultima dif.',
			'visual.thresholdMetric' => 'Prag',
			'visual.statusLabel' => 'Stare',
			'visual.statusChanged' => 'Schimbat',
			'visual.statusUnchanged' => 'Neschimbat',
			'visual.diffTab' => 'Dif. vizuală',
			'visual.comparisonTitle' => 'Comparație vizuală',
			'visual.viewOriginal' => 'Original',
			'visual.viewLatest' => 'Ultima',
			'visual.viewBefore' => 'Înainte',
			'visual.viewDiff' => 'Dif.',
			'visual.noScreenshotYet' => 'Nicio captură încă.',
			'visual.noVisualChangeYet' => 'Nicio schimbare vizuală încă.',
			'visual.setAsBaseline' => 'Setează ca referință',
			'visual.baselineUpdated' => 'Captura de referință a fost actualizată.',
			'visual.logChanged' => 'Schimbare vizuală detectată',
			'visual.logNoChangeSingle' => 'Fără schimbare vizuală',
			'visual.logNoChangeMany' => ({required Object count}) => 'Fără schimbare vizuală · ${count} verificări',
			'visual.notifBadge' => 'VIZUAL',
			'visual.notifDetail' => ({required Object percent}) => 'Schimbare vizuală (+${percent}%)',
			_ => null,
		};
	}
}
