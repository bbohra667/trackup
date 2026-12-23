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
class TranslationsIt extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsIt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.it,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <it>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsIt _root = this; // ignore: unused_field

	@override 
	TranslationsIt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsIt(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$it common = _Translations$common$it._(_root);
	@override late final _Translations$languagePicker$it languagePicker = _Translations$languagePicker$it._(_root);
	@override late final _Translations$onboarding$it onboarding = _Translations$onboarding$it._(_root);
	@override late final _Translations$home$it home = _Translations$home$it._(_root);
	@override late final _Translations$trackSheet$it trackSheet = _Translations$trackSheet$it._(_root);
	@override late final _Translations$settings$it settings = _Translations$settings$it._(_root);
	@override late final _Translations$permissions$it permissions = _Translations$permissions$it._(_root);
	@override late final _Translations$about$it about = _Translations$about$it._(_root);
	@override late final _Translations$productDetails$it productDetails = _Translations$productDetails$it._(_root);
	@override late final _Translations$update$it update = _Translations$update$it._(_root);
	@override late final _Translations$alarm$it alarm = _Translations$alarm$it._(_root);
	@override late final _Translations$visual$it visual = _Translations$visual$it._(_root);
}

// Path: common
class _Translations$common$it extends Translations$common$en {
	_Translations$common$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Annulla';
	@override String get save => 'Salva';
	@override String get continueLabel => 'Continua';
	@override String get close => 'Chiudi';
	@override String get search => 'Cerca';
	@override String get clear => 'Cancella';
	@override String get done => 'Fatto';
	@override String get reset => 'Ripristina';
	@override String get paste => 'Incolla';
}

// Path: languagePicker
class _Translations$languagePicker$it extends Translations$languagePicker$en {
	_Translations$languagePicker$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seleziona lingua';
	@override String get searchHint => 'Cerca lingua o regione...';
	@override String get defaultBadge => 'Predefinita';
}

// Path: onboarding
class _Translations$onboarding$it extends Translations$onboarding$en {
	_Translations$onboarding$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Salta';
	@override String get next => 'Avanti';
	@override String get getStarted => 'Inizia';
	@override String get languageTitle => 'Scegli la tua lingua';
	@override String get languageBody => 'Seleziona la lingua preferita per TrackUp. L\'inglese è impostato come predefinito e puoi cambiarlo in qualsiasi momento dalle Impostazioni.';
	@override String get chooseLanguage => 'Cambia lingua';
	@override String get privateTitle => 'Privato per design';
	@override String get privateBody => 'Estrazione prezzi, rilevamento anomalie e cronologia restano sul tuo dispositivo — senza account o server esterni.';
	@override String get pickerTitle => 'Tocca qualsiasi prezzo su ogni sito';
	@override String get pickerBody => 'Naviga direttamente in TrackUp, chiudi automaticamente i popup dei cookie e tocca il prezzo per monitorarlo.';
	@override String get chartsTitle => 'Grafici intelligenti e protezione';
	@override String get chartsBody => 'Esplora l\'andamento a 365 giorni e imposta obiettivi mentre i cali sospetti vengono verificati automaticamente.';
	@override String get alertsTitle => 'Avvisi istantanei e ore silenziose';
	@override String get alertsBody => 'Ricevi notifiche quando i prezzi scendono, raggiungono l\'obiettivo o tornano disponibili — con orari silenziosi.';
	@override String get openSourceTitle => '100% Open Source & Illimitato';
	@override String get openSourceBody => 'Nessun abbonamento, nessun paywall, nessuna pubblicità e nessun limite di articoli. Tutte le funzioni sono gratuite.';
	@override String get notificationsTitle => 'Consenti avvisi di ribasso';
	@override String get notificationsBody => 'Attiva le notifiche affinché TrackUp possa avvisarti subito quando un prezzo scende o raggiunge il tuo obiettivo.';
	@override String get allowNotifications => 'Consenti notifiche';
	@override String get notificationsEnabled => 'Notifiche attive';
	@override String get batteryTitle => 'Controlli in background senza limiti';
	@override String get batteryBody => 'Imposta TrackUp su «Senza restrizioni» nell\'ottimizzazione batteria Android per mantenere affidabili i controlli.';
	@override String get openBatterySettings => 'Apri impostazioni batteria';
	@override String get batteryUnrestricted => 'Batteria senza restrizioni';
}

// Path: home
class _Translations$home$it extends Translations$home$en {
	_Translations$home$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Vista cartelle';
	@override String get listView => 'Vista elenco';
	@override String get sortWatchlist => 'Ordina elenco';
	@override String get notifications => 'Notifiche';
	@override String get settings => 'Impostazioni';
	@override String get search => 'Cerca';
	@override String get clearSelection => 'Annulla selezione';
	@override String get backToFolders => 'Torna alle cartelle';
	@override String get selectAll => 'Seleziona tutto';
	@override String get pauseSelected => 'Metti in pausa';
	@override String get resumeSelected => 'Riprendi';
	@override String get deleteSelected => 'Elimina';
	@override String get totalSaved => 'Totale risparmiato';
	@override String get checkAll => 'Controlla tutto';
	@override String get tracked => 'Monitorati';
	@override String get priceDrops => 'Ribassi';
	@override String get lastCheck => 'Ultimo controllo';
	@override String get filterAll => 'Tutti';
	@override String get filterActive => 'Attivi';
	@override String get filterPriceDropped => 'In ribasso';
	@override String get filterTargetHit => 'Obiettivo raggiunto';
	@override String get filterErrors => 'Errori';
	@override String get filterPaused => 'In pausa';
	@override String get trackProduct => 'Monitora prodotto';
	@override String get trackFirstProduct => 'Monitora il primo prodotto';
	@override String get resetFilters => 'Ripristina filtri';
	@override String get emptyTitle => 'La tua lista è pronta';
	@override String get emptyBody => 'Aggiungi il link di un negozio e tocca il prezzo sulla pagina per iniziare il monitoraggio privato sul dispositivo.';
	@override String get noMatchTitle => 'Nessun risultato';
	@override String get noMatchBody => 'Prova a cambiare filtri o a svuotare la selezione.';
	@override String get checking => 'Controllo...';
}

// Path: trackSheet
class _Translations$trackSheet$it extends Translations$trackSheet$en {
	_Translations$trackSheet$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Monitora prodotto';
	@override String get subtitle => 'Inserisci o incolla il link di qualsiasi prodotto per caricare la pagina e scegliere il prezzo.';
	@override String get urlLabel => 'URL prodotto';
	@override String get pasteFromClipboard => 'Incolla dagli appunti';
	@override String get continueLabel => 'Continua';
	@override String get clearUrl => 'Cancella URL';
	@override String get invalidUrl => 'Inserisci un URL http:// o https:// valido';
	@override String get emptyClipboard => 'Gli appunti non contengono alcun link.';
}

// Path: settings
class _Translations$settings$it extends Translations$settings$en {
	_Translations$settings$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Impostazioni';
	@override String get appearance => 'Aspetto';
	@override String get theme => 'Tema';
	@override String get themeSystem => 'Sistema';
	@override String get themeLight => 'Chiaro';
	@override String get themeDark => 'Scuro';
	@override String get dynamicColors => 'Colori dinamici';
	@override String get dynamicColorsSubtitle => 'Adatta alla tavolozza dello sfondo';
	@override String get accentTone => 'Colore principale';
	@override String get language => 'Lingua';
	@override String get displaySize => 'Dimensione schermo (DPI)';
	@override String get displaySizeSubtitle => 'Ridimensiona l\'intera interfaccia';
	@override String get trackingNotifications => 'Monitoraggio e notifiche';
	@override String get checkInterval => 'Intervallo controllo';
	@override String get defaultCurrency => 'Valuta predefinita';
	@override String get lastBackgroundSweep => 'Ultimo controllo in background';
	@override String get noSweepYet => 'Nessun controllo in background registrato';
	@override String get headsUpPriceRises => 'Avvisi prioritari per rialzi';
	@override String get headsUpSubtitle => 'Mostra banner pop-up prioritari';
	@override String get desktopWebView => 'WebView desktop predefinita';
	@override String get desktopWebViewSubtitle => 'Usa user-agent Chrome desktop';
	@override String get adBlocker => 'Blocco annunci';
	@override String get quietHours => 'Ore silenziose';
	@override String get organizationApp => 'Organizzazione e app';
	@override String get manageTags => 'Gestisci tag';
	@override String get backupRestore => 'Backup e ripristino';
	@override String get recentlyDeleted => 'Eliminati di recente';
	@override String get permissions => 'Autorizzazioni';
	@override String get aboutTrackUp => 'Informazioni su TrackUp';
	@override String get autoCheckUpdates => 'Controllo automatico aggiornamenti';
	@override String get autoCheckUpdatesSubtitle => 'Controlla GitHub Releases all\'apertura dell\'app';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Silenzia tutti gli avvisi dalle ${start} alle ${end}';
	@override String get quietHoursSheetDesc => 'Silenzia tutte le notifiche e gli allarmi ad alta priorità in questa fascia oraria.';
	@override String get quietHoursStart => 'Ora di inizio';
	@override String get quietHoursEnd => 'Ora di fine';
	@override String get saveQuietHours => 'Salva ore di silenzio';
	@override String get quietHoursAllowAlarms => 'Consenti allarmi ad alta priorità';
	@override String get quietHoursAllowAlarmsSubtitle => 'Attiva comunque gli allarmi a schermo intero durante le ore di silenzio';
}

// Path: permissions
class _Translations$permissions$it extends Translations$permissions$en {
	_Translations$permissions$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Autorizzazioni';
	@override String get refreshStatus => 'Aggiorna stato';
	@override String get priceDropNotifications => 'Notifiche di ribasso';
	@override String get priceDropNotificationsDesc => 'Consente a TrackUp di mostrare avvisi quando i prezzi scendono o raggiungono l\'obiettivo.';
	@override String get enableNotifications => 'Abilita notifiche';
	@override String get granted => 'Concessa';
	@override String get unrestrictedBackgroundChecks => 'Controlli in background senza limiti';
	@override String get unrestrictedBackgroundChecksDesc => 'Apre l\'ottimizzazione batteria Android per impostare TrackUp su Senza restrizioni.';
	@override String get openBatterySettings => 'Apri impostazioni batteria';
	@override String get unrestricted => 'Senza restrizioni';
	@override String get lastBackgroundSweep => 'Ultimo controllo in background';
	@override String get openSystemSettings => 'Apri impostazioni di sistema';
	@override String get alarmsReminders => 'Sveglie e promemoria';
	@override String get alarmsRemindersDesc => 'Consente agli articoli ad alta priorità di attivare subito gli allarmi (rispetta le ore di silenzio).';
	@override String get allowed => 'Consentito';
	@override String get openAlarmSettings => 'Apri impostazioni sveglie';
	@override String get fullScreenAlarms => 'Allarmi a schermo intero';
	@override String get fullScreenAlarmsDesc => 'Consente agli allarmi ad alta priorità di apparire a schermo intero sulla schermata di blocco e sopra altre app.';
	@override String get openFullScreenAlarmSettings => 'Apri impostazioni schermo intero';
}

// Path: about
class _Translations$about$it extends Translations$about$en {
	_Translations$about$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Informazioni su TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Un tracker prezzi open source e privato che funziona al 100% sul tuo dispositivo. Nessun account, nessuna pubblicità, nessuna raccolta dati.';
	@override String get builtBy => 'Creato da Burhanuddin Bohra';
	@override String get version => 'Versione';
	@override String get diagnosticsDebug => 'Diagnostica e strumenti debug';
	@override String get sourceCode => 'Codice sorgente';
	@override String get releasesUpdates => 'Rilasci e aggiornamenti';
	@override String get releasesSubtitle => 'Controlla GitHub Releases per nuovi APK';
	@override String get reportBug => 'Segnala un bug o richiedi una funzione';
	@override String get reportBugSubtitle => 'Apri una issue su GitHub';
	@override String get license => 'Licenza';
	@override String get licenseSubtitle => 'Licenza Apache 2.0';
	@override String get openSourceLicenses => 'Licenze open source';
	@override String get openSourceLicensesSubtitle => 'Vedi note dei pacchetti di terze parti';
	@override String get openLinkError => 'Impossibile aprire il link nel browser.';
	@override String get checkForUpdates => 'Controlla aggiornamenti';
	@override String get checkingForUpdates => 'Controllo di GitHub Releases...';
	@override String get upToDate => 'Stai già usando la versione più recente.';
	@override String get updateCheckFailed => 'Impossibile controllare gli aggiornamenti ora.';
}

// Path: productDetails
class _Translations$productDetails$it extends Translations$productDetails$en {
	_Translations$productDetails$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get current => 'Attuale';
	@override String get target => 'Obiettivo';
	@override String get notSet => 'Non impostato';
	@override String lowest({required Object range}) => 'Minimo (${range})';
	@override String highest({required Object range}) => 'Massimo (${range})';
	@override String get priceHistory => 'Cronologia prezzi';
	@override String get watchLog => 'Registro controlli';
	@override String get checkNow => 'Controlla ora';
	@override String get clearLog => 'Pulisci registro';
	@override String get watchLogCleared => 'Registro controlli svuotato.';
}

// Path: update
class _Translations$update$it extends Translations$update$en {
	_Translations$update$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aggiornamento disponibile';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Novità';
	@override String get noReleaseNotes => 'Correzioni di bug e miglioramenti delle prestazioni.';
	@override String get updateNow => 'Aggiorna ora';
	@override String get downloadApk => 'Scarica APK';
	@override String downloading({required Object percent}) => 'Download APK... ${percent}%';
	@override String get verifyingSha256 => 'Verifica checksum SHA-256...';
	@override String get startingInstaller => 'Apertura programma di installazione Android...';
	@override String savedToDownloads({required Object path}) => 'Salvato in ${path}';
	@override String get installPermissionNeeded => 'Consenti a TrackUp di installare aggiornamenti nelle impostazioni Android, quindi tocca di nuovo Aggiorna ora.';
	@override String get openSettings => 'Apri impostazioni';
	@override String get skipVersion => 'Salta questa versione';
	@override String get viewOnGithub => 'Vedi su GitHub';
	@override String get cancelDownload => 'Annulla';
	@override String downloadFailed({required Object error}) => 'Aggiornamento non riuscito: ${error}';
}

// Path: alarm
class _Translations$alarm$it extends Translations$alarm$en {
	_Translations$alarm$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sveglia ad alta priorità';
	@override String get subtitleDefault => 'Attiva avviso di allarme (rispetta le ore di silenzio)';
	@override String get subtitlePrice => 'Allarme al cambio di prezzo (rispetta le ore di silenzio)';
	@override String get subtitleVisual => 'Allarme per cambio visivo rilevante (rispetta le ore di silenzio)';
	@override String get badge => 'Sveglia';
	@override String get permissionSnackBar => 'Consenti «Sveglie e promemoria» per TrackUp per ricevere gli avvisi prioritari in modo affidabile.';
}

// Path: visual
class _Translations$visual$it extends Translations$visual$en {
	_Translations$visual$it._(TranslationsIt root) : this._root = root, super.internal(root);

	final TranslationsIt _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Scegli prezzo';
	@override String get trackVisual => 'Traccia visivo';
	@override String get badge => 'Visivo';
	@override String get visualWatch => 'Monitoraggio visivo';
	@override String get fullView => 'Vista intera';
	@override String get cropRegion => 'Ritaglia area';
	@override String get cropHint => 'Trascina il riquadro o gli angoli per delimitare l\'area.';
	@override String get scrollHint => 'Scorri alla sezione da monitorare, poi acquisisci.';
	@override String get capturing => 'Acquisizione...';
	@override String get captureAndTrack => 'Acquisisci e traccia';
	@override String get captureFailed => 'Impossibile acquisire lo screenshot. Riprova.';
	@override String get confirmTitle => 'Traccia modifiche visive';
	@override String get watchName => 'Nome';
	@override String alertThresholdTitle({required Object percent}) => 'Soglia avviso: ${percent}% di modifica visiva';
	@override String alertThresholdSubtitle({required Object percent}) => 'Avvisa quando cambia almeno il ${percent}% dell\'area.';
	@override String get thresholdLabel => 'Soglia modifica visiva';
	@override String get updateBaseline => 'Aggiorna riferimento';
	@override String get saveVisualWatch => 'Salva monitoraggio visivo';
	@override String get recaptureArea => 'Riacquisisci pagina / area';
	@override String get recaptureShort => 'Riacquisisci';
	@override String get baseline => 'Riferimento';
	@override String changedStatus({required Object percent}) => 'Cambiato · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Invariato · ${percent}%';
	@override String get modeLabel => 'Modalità';
	@override String get lastDiffLabel => 'Ultima diff.';
	@override String get thresholdMetric => 'Soglia';
	@override String get statusLabel => 'Stato';
	@override String get statusChanged => 'Cambiato';
	@override String get statusUnchanged => 'Invariato';
	@override String get diffTab => 'Diff. visiva';
	@override String get comparisonTitle => 'Confronto visivo';
	@override String get viewOriginal => 'Originale';
	@override String get viewLatest => 'Recente';
	@override String get viewBefore => 'Prima';
	@override String get viewDiff => 'Diff';
	@override String get noScreenshotYet => 'Nessuno screenshot acquisito.';
	@override String get noVisualChangeYet => 'Nessuna modifica visiva registrata.';
	@override String get setAsBaseline => 'Imposta come riferimento';
	@override String get baselineUpdated => 'Screenshot di riferimento aggiornato.';
	@override String get logChanged => 'Modifica visiva rilevata';
	@override String get logNoChangeSingle => 'Nessuna modifica visiva';
	@override String logNoChangeMany({required Object count}) => 'Nessuna modifica visiva · ${count} controlli';
	@override String get notifBadge => 'VISIVO';
	@override String notifDetail({required Object percent}) => 'Modifica visiva (+${percent}%)';
}

/// The flat map containing all translations for locale <it>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsIt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Annulla',
			'common.save' => 'Salva',
			'common.continueLabel' => 'Continua',
			'common.close' => 'Chiudi',
			'common.search' => 'Cerca',
			'common.clear' => 'Cancella',
			'common.done' => 'Fatto',
			'common.reset' => 'Ripristina',
			'common.paste' => 'Incolla',
			'languagePicker.title' => 'Seleziona lingua',
			'languagePicker.searchHint' => 'Cerca lingua o regione...',
			'languagePicker.defaultBadge' => 'Predefinita',
			'onboarding.skip' => 'Salta',
			'onboarding.next' => 'Avanti',
			'onboarding.getStarted' => 'Inizia',
			'onboarding.languageTitle' => 'Scegli la tua lingua',
			'onboarding.languageBody' => 'Seleziona la lingua preferita per TrackUp. L\'inglese è impostato come predefinito e puoi cambiarlo in qualsiasi momento dalle Impostazioni.',
			'onboarding.chooseLanguage' => 'Cambia lingua',
			'onboarding.privateTitle' => 'Privato per design',
			'onboarding.privateBody' => 'Estrazione prezzi, rilevamento anomalie e cronologia restano sul tuo dispositivo — senza account o server esterni.',
			'onboarding.pickerTitle' => 'Tocca qualsiasi prezzo su ogni sito',
			'onboarding.pickerBody' => 'Naviga direttamente in TrackUp, chiudi automaticamente i popup dei cookie e tocca il prezzo per monitorarlo.',
			'onboarding.chartsTitle' => 'Grafici intelligenti e protezione',
			'onboarding.chartsBody' => 'Esplora l\'andamento a 365 giorni e imposta obiettivi mentre i cali sospetti vengono verificati automaticamente.',
			'onboarding.alertsTitle' => 'Avvisi istantanei e ore silenziose',
			'onboarding.alertsBody' => 'Ricevi notifiche quando i prezzi scendono, raggiungono l\'obiettivo o tornano disponibili — con orari silenziosi.',
			'onboarding.openSourceTitle' => '100% Open Source & Illimitato',
			'onboarding.openSourceBody' => 'Nessun abbonamento, nessun paywall, nessuna pubblicità e nessun limite di articoli. Tutte le funzioni sono gratuite.',
			'onboarding.notificationsTitle' => 'Consenti avvisi di ribasso',
			'onboarding.notificationsBody' => 'Attiva le notifiche affinché TrackUp possa avvisarti subito quando un prezzo scende o raggiunge il tuo obiettivo.',
			'onboarding.allowNotifications' => 'Consenti notifiche',
			'onboarding.notificationsEnabled' => 'Notifiche attive',
			'onboarding.batteryTitle' => 'Controlli in background senza limiti',
			'onboarding.batteryBody' => 'Imposta TrackUp su «Senza restrizioni» nell\'ottimizzazione batteria Android per mantenere affidabili i controlli.',
			'onboarding.openBatterySettings' => 'Apri impostazioni batteria',
			'onboarding.batteryUnrestricted' => 'Batteria senza restrizioni',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Vista cartelle',
			'home.listView' => 'Vista elenco',
			'home.sortWatchlist' => 'Ordina elenco',
			'home.notifications' => 'Notifiche',
			'home.settings' => 'Impostazioni',
			'home.search' => 'Cerca',
			'home.clearSelection' => 'Annulla selezione',
			'home.backToFolders' => 'Torna alle cartelle',
			'home.selectAll' => 'Seleziona tutto',
			'home.pauseSelected' => 'Metti in pausa',
			'home.resumeSelected' => 'Riprendi',
			'home.deleteSelected' => 'Elimina',
			'home.totalSaved' => 'Totale risparmiato',
			'home.checkAll' => 'Controlla tutto',
			'home.tracked' => 'Monitorati',
			'home.priceDrops' => 'Ribassi',
			'home.lastCheck' => 'Ultimo controllo',
			'home.filterAll' => 'Tutti',
			'home.filterActive' => 'Attivi',
			'home.filterPriceDropped' => 'In ribasso',
			'home.filterTargetHit' => 'Obiettivo raggiunto',
			'home.filterErrors' => 'Errori',
			'home.filterPaused' => 'In pausa',
			'home.trackProduct' => 'Monitora prodotto',
			'home.trackFirstProduct' => 'Monitora il primo prodotto',
			'home.resetFilters' => 'Ripristina filtri',
			'home.emptyTitle' => 'La tua lista è pronta',
			'home.emptyBody' => 'Aggiungi il link di un negozio e tocca il prezzo sulla pagina per iniziare il monitoraggio privato sul dispositivo.',
			'home.noMatchTitle' => 'Nessun risultato',
			'home.noMatchBody' => 'Prova a cambiare filtri o a svuotare la selezione.',
			'home.checking' => 'Controllo...',
			'trackSheet.title' => 'Monitora prodotto',
			'trackSheet.subtitle' => 'Inserisci o incolla il link di qualsiasi prodotto per caricare la pagina e scegliere il prezzo.',
			'trackSheet.urlLabel' => 'URL prodotto',
			'trackSheet.pasteFromClipboard' => 'Incolla dagli appunti',
			'trackSheet.continueLabel' => 'Continua',
			'trackSheet.clearUrl' => 'Cancella URL',
			'trackSheet.invalidUrl' => 'Inserisci un URL http:// o https:// valido',
			'trackSheet.emptyClipboard' => 'Gli appunti non contengono alcun link.',
			'settings.title' => 'Impostazioni',
			'settings.appearance' => 'Aspetto',
			'settings.theme' => 'Tema',
			'settings.themeSystem' => 'Sistema',
			'settings.themeLight' => 'Chiaro',
			'settings.themeDark' => 'Scuro',
			'settings.dynamicColors' => 'Colori dinamici',
			'settings.dynamicColorsSubtitle' => 'Adatta alla tavolozza dello sfondo',
			'settings.accentTone' => 'Colore principale',
			'settings.language' => 'Lingua',
			'settings.displaySize' => 'Dimensione schermo (DPI)',
			'settings.displaySizeSubtitle' => 'Ridimensiona l\'intera interfaccia',
			'settings.trackingNotifications' => 'Monitoraggio e notifiche',
			'settings.checkInterval' => 'Intervallo controllo',
			'settings.defaultCurrency' => 'Valuta predefinita',
			'settings.lastBackgroundSweep' => 'Ultimo controllo in background',
			'settings.noSweepYet' => 'Nessun controllo in background registrato',
			'settings.headsUpPriceRises' => 'Avvisi prioritari per rialzi',
			'settings.headsUpSubtitle' => 'Mostra banner pop-up prioritari',
			'settings.desktopWebView' => 'WebView desktop predefinita',
			'settings.desktopWebViewSubtitle' => 'Usa user-agent Chrome desktop',
			'settings.adBlocker' => 'Blocco annunci',
			'settings.quietHours' => 'Ore silenziose',
			'settings.organizationApp' => 'Organizzazione e app',
			'settings.manageTags' => 'Gestisci tag',
			'settings.backupRestore' => 'Backup e ripristino',
			'settings.recentlyDeleted' => 'Eliminati di recente',
			'settings.permissions' => 'Autorizzazioni',
			'settings.aboutTrackUp' => 'Informazioni su TrackUp',
			'settings.autoCheckUpdates' => 'Controllo automatico aggiornamenti',
			'settings.autoCheckUpdatesSubtitle' => 'Controlla GitHub Releases all\'apertura dell\'app',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Silenzia tutti gli avvisi dalle ${start} alle ${end}',
			'settings.quietHoursSheetDesc' => 'Silenzia tutte le notifiche e gli allarmi ad alta priorità in questa fascia oraria.',
			'settings.quietHoursStart' => 'Ora di inizio',
			'settings.quietHoursEnd' => 'Ora di fine',
			'settings.saveQuietHours' => 'Salva ore di silenzio',
			'settings.quietHoursAllowAlarms' => 'Consenti allarmi ad alta priorità',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Attiva comunque gli allarmi a schermo intero durante le ore di silenzio',
			'permissions.title' => 'Autorizzazioni',
			'permissions.refreshStatus' => 'Aggiorna stato',
			'permissions.priceDropNotifications' => 'Notifiche di ribasso',
			'permissions.priceDropNotificationsDesc' => 'Consente a TrackUp di mostrare avvisi quando i prezzi scendono o raggiungono l\'obiettivo.',
			'permissions.enableNotifications' => 'Abilita notifiche',
			'permissions.granted' => 'Concessa',
			'permissions.unrestrictedBackgroundChecks' => 'Controlli in background senza limiti',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Apre l\'ottimizzazione batteria Android per impostare TrackUp su Senza restrizioni.',
			'permissions.openBatterySettings' => 'Apri impostazioni batteria',
			'permissions.unrestricted' => 'Senza restrizioni',
			'permissions.lastBackgroundSweep' => 'Ultimo controllo in background',
			'permissions.openSystemSettings' => 'Apri impostazioni di sistema',
			'permissions.alarmsReminders' => 'Sveglie e promemoria',
			'permissions.alarmsRemindersDesc' => 'Consente agli articoli ad alta priorità di attivare subito gli allarmi (rispetta le ore di silenzio).',
			'permissions.allowed' => 'Consentito',
			'permissions.openAlarmSettings' => 'Apri impostazioni sveglie',
			'permissions.fullScreenAlarms' => 'Allarmi a schermo intero',
			'permissions.fullScreenAlarmsDesc' => 'Consente agli allarmi ad alta priorità di apparire a schermo intero sulla schermata di blocco e sopra altre app.',
			'permissions.openFullScreenAlarmSettings' => 'Apri impostazioni schermo intero',
			'about.title' => 'Informazioni su TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Un tracker prezzi open source e privato che funziona al 100% sul tuo dispositivo. Nessun account, nessuna pubblicità, nessuna raccolta dati.',
			'about.builtBy' => 'Creato da Burhanuddin Bohra',
			'about.version' => 'Versione',
			'about.diagnosticsDebug' => 'Diagnostica e strumenti debug',
			'about.sourceCode' => 'Codice sorgente',
			'about.releasesUpdates' => 'Rilasci e aggiornamenti',
			'about.releasesSubtitle' => 'Controlla GitHub Releases per nuovi APK',
			'about.reportBug' => 'Segnala un bug o richiedi una funzione',
			'about.reportBugSubtitle' => 'Apri una issue su GitHub',
			'about.license' => 'Licenza',
			'about.licenseSubtitle' => 'Licenza Apache 2.0',
			'about.openSourceLicenses' => 'Licenze open source',
			'about.openSourceLicensesSubtitle' => 'Vedi note dei pacchetti di terze parti',
			'about.openLinkError' => 'Impossibile aprire il link nel browser.',
			'about.checkForUpdates' => 'Controlla aggiornamenti',
			'about.checkingForUpdates' => 'Controllo di GitHub Releases...',
			'about.upToDate' => 'Stai già usando la versione più recente.',
			'about.updateCheckFailed' => 'Impossibile controllare gli aggiornamenti ora.',
			'productDetails.current' => 'Attuale',
			'productDetails.target' => 'Obiettivo',
			'productDetails.notSet' => 'Non impostato',
			'productDetails.lowest' => ({required Object range}) => 'Minimo (${range})',
			'productDetails.highest' => ({required Object range}) => 'Massimo (${range})',
			'productDetails.priceHistory' => 'Cronologia prezzi',
			'productDetails.watchLog' => 'Registro controlli',
			'productDetails.checkNow' => 'Controlla ora',
			'productDetails.clearLog' => 'Pulisci registro',
			'productDetails.watchLogCleared' => 'Registro controlli svuotato.',
			'update.title' => 'Aggiornamento disponibile',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Novità',
			'update.noReleaseNotes' => 'Correzioni di bug e miglioramenti delle prestazioni.',
			'update.updateNow' => 'Aggiorna ora',
			'update.downloadApk' => 'Scarica APK',
			'update.downloading' => ({required Object percent}) => 'Download APK... ${percent}%',
			'update.verifyingSha256' => 'Verifica checksum SHA-256...',
			'update.startingInstaller' => 'Apertura programma di installazione Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Salvato in ${path}',
			'update.installPermissionNeeded' => 'Consenti a TrackUp di installare aggiornamenti nelle impostazioni Android, quindi tocca di nuovo Aggiorna ora.',
			'update.openSettings' => 'Apri impostazioni',
			'update.skipVersion' => 'Salta questa versione',
			'update.viewOnGithub' => 'Vedi su GitHub',
			'update.cancelDownload' => 'Annulla',
			'update.downloadFailed' => ({required Object error}) => 'Aggiornamento non riuscito: ${error}',
			'alarm.title' => 'Sveglia ad alta priorità',
			'alarm.subtitleDefault' => 'Attiva avviso di allarme (rispetta le ore di silenzio)',
			'alarm.subtitlePrice' => 'Allarme al cambio di prezzo (rispetta le ore di silenzio)',
			'alarm.subtitleVisual' => 'Allarme per cambio visivo rilevante (rispetta le ore di silenzio)',
			'alarm.badge' => 'Sveglia',
			'alarm.permissionSnackBar' => 'Consenti «Sveglie e promemoria» per TrackUp per ricevere gli avvisi prioritari in modo affidabile.',
			'visual.pickPrice' => 'Scegli prezzo',
			'visual.trackVisual' => 'Traccia visivo',
			'visual.badge' => 'Visivo',
			'visual.visualWatch' => 'Monitoraggio visivo',
			'visual.fullView' => 'Vista intera',
			'visual.cropRegion' => 'Ritaglia area',
			'visual.cropHint' => 'Trascina il riquadro o gli angoli per delimitare l\'area.',
			'visual.scrollHint' => 'Scorri alla sezione da monitorare, poi acquisisci.',
			'visual.capturing' => 'Acquisizione...',
			'visual.captureAndTrack' => 'Acquisisci e traccia',
			'visual.captureFailed' => 'Impossibile acquisire lo screenshot. Riprova.',
			'visual.confirmTitle' => 'Traccia modifiche visive',
			'visual.watchName' => 'Nome',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Soglia avviso: ${percent}% di modifica visiva',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Avvisa quando cambia almeno il ${percent}% dell\'area.',
			'visual.thresholdLabel' => 'Soglia modifica visiva',
			'visual.updateBaseline' => 'Aggiorna riferimento',
			'visual.saveVisualWatch' => 'Salva monitoraggio visivo',
			'visual.recaptureArea' => 'Riacquisisci pagina / area',
			'visual.recaptureShort' => 'Riacquisisci',
			'visual.baseline' => 'Riferimento',
			'visual.changedStatus' => ({required Object percent}) => 'Cambiato · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Invariato · ${percent}%',
			'visual.modeLabel' => 'Modalità',
			'visual.lastDiffLabel' => 'Ultima diff.',
			'visual.thresholdMetric' => 'Soglia',
			'visual.statusLabel' => 'Stato',
			'visual.statusChanged' => 'Cambiato',
			'visual.statusUnchanged' => 'Invariato',
			'visual.diffTab' => 'Diff. visiva',
			'visual.comparisonTitle' => 'Confronto visivo',
			'visual.viewOriginal' => 'Originale',
			'visual.viewLatest' => 'Recente',
			'visual.viewBefore' => 'Prima',
			'visual.viewDiff' => 'Diff',
			'visual.noScreenshotYet' => 'Nessuno screenshot acquisito.',
			'visual.noVisualChangeYet' => 'Nessuna modifica visiva registrata.',
			'visual.setAsBaseline' => 'Imposta come riferimento',
			'visual.baselineUpdated' => 'Screenshot di riferimento aggiornato.',
			'visual.logChanged' => 'Modifica visiva rilevata',
			'visual.logNoChangeSingle' => 'Nessuna modifica visiva',
			'visual.logNoChangeMany' => ({required Object count}) => 'Nessuna modifica visiva · ${count} controlli',
			'visual.notifBadge' => 'VISIVO',
			'visual.notifDetail' => ({required Object percent}) => 'Modifica visiva (+${percent}%)',
			_ => null,
		};
	}
}
