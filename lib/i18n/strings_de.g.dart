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
class TranslationsDe extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsDe({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.de,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <de>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsDe _root = this; // ignore: unused_field

	@override 
	TranslationsDe $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsDe(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$de common = _Translations$common$de._(_root);
	@override late final _Translations$languagePicker$de languagePicker = _Translations$languagePicker$de._(_root);
	@override late final _Translations$onboarding$de onboarding = _Translations$onboarding$de._(_root);
	@override late final _Translations$home$de home = _Translations$home$de._(_root);
	@override late final _Translations$trackSheet$de trackSheet = _Translations$trackSheet$de._(_root);
	@override late final _Translations$settings$de settings = _Translations$settings$de._(_root);
	@override late final _Translations$permissions$de permissions = _Translations$permissions$de._(_root);
	@override late final _Translations$about$de about = _Translations$about$de._(_root);
	@override late final _Translations$productDetails$de productDetails = _Translations$productDetails$de._(_root);
	@override late final _Translations$update$de update = _Translations$update$de._(_root);
	@override late final _Translations$alarm$de alarm = _Translations$alarm$de._(_root);
	@override late final _Translations$visual$de visual = _Translations$visual$de._(_root);
}

// Path: common
class _Translations$common$de extends Translations$common$en {
	_Translations$common$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Abbrechen';
	@override String get save => 'Speichern';
	@override String get continueLabel => 'Weiter';
	@override String get close => 'Schließen';
	@override String get search => 'Suchen';
	@override String get clear => 'Leeren';
	@override String get done => 'Fertig';
	@override String get reset => 'Zurücksetzen';
	@override String get paste => 'Einfügen';
}

// Path: languagePicker
class _Translations$languagePicker$de extends Translations$languagePicker$en {
	_Translations$languagePicker$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sprache wählen';
	@override String get searchHint => 'Sprache oder Region suchen...';
	@override String get defaultBadge => 'Standard';
}

// Path: onboarding
class _Translations$onboarding$de extends Translations$onboarding$en {
	_Translations$onboarding$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Überspringen';
	@override String get next => 'Weiter';
	@override String get getStarted => 'Los geht\'s';
	@override String get languageTitle => 'Sprache wählen';
	@override String get languageBody => 'Wähle deine bevorzugte Sprache für TrackUp. Englisch ist standardmäßig eingestellt und lässt sich jederzeit in den Einstellungen ändern.';
	@override String get chooseLanguage => 'Sprache ändern';
	@override String get privateTitle => 'Datenschutz ab Werk';
	@override String get privateBody => 'Preisabfrage, Anomalieerkennung und Preisverlauf bleiben komplett lokal auf deinem Gerät — ohne Konten oder Server.';
	@override String get pickerTitle => 'Jeden Preis antippen';
	@override String get pickerBody => 'Surfe direkt in TrackUp, schließe Cookie-Banner automatisch und tippe einfach auf den Preis, um ihn zu verfolgen.';
	@override String get chartsTitle => 'Smarte Diagramme & Schutz';
	@override String get chartsBody => 'Analysiere 365-Tage-Preistrends und Zielpreise, während verdächtige Preissprünge automatisch geprüft werden.';
	@override String get alertsTitle => 'Sofort-Alarme & Ruhezeiten';
	@override String get alertsBody => 'Erhalte Benachrichtigungen bei Preissenkungen, Zielpreisen oder Verfügbarkeit — mit Ruhezeiten und Deal-Karten.';
	@override String get openSourceTitle => '100% Open Source & Unbegrenzt';
	@override String get openSourceBody => 'Keine Abos, keine Paywalls, keine Werbung und keine Limits. Alle Funktionen von TrackUp sind kostenlos.';
	@override String get notificationsTitle => 'Preisalarme erlauben';
	@override String get notificationsBody => 'Aktiviere Benachrichtigungen, damit dich TrackUp sofort informiert, wenn ein Preis fällt oder dein Ziel erreicht.';
	@override String get allowNotifications => 'Benachrichtigungen erlauben';
	@override String get notificationsEnabled => 'Benachrichtigungen aktiv';
	@override String get batteryTitle => 'Uneingeschränkte Hintergrundprüfungen';
	@override String get batteryBody => 'Stelle TrackUp in den Android-Akku-Einstellungen auf „Uneingeschränkt“, damit geplante Preischecks zuverlässig laufen.';
	@override String get openBatterySettings => 'Akku-Einstellungen öffnen';
	@override String get batteryUnrestricted => 'Akku uneingeschränkt';
}

// Path: home
class _Translations$home$de extends Translations$home$en {
	_Translations$home$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Ordneransicht';
	@override String get listView => 'Listenansicht';
	@override String get sortWatchlist => 'Liste sortieren';
	@override String get notifications => 'Benachrichtigungen';
	@override String get settings => 'Einstellungen';
	@override String get search => 'Suchen';
	@override String get clearSelection => 'Auswahl aufheben';
	@override String get backToFolders => 'Zurück zu Ordnern';
	@override String get selectAll => 'Alle auswählen';
	@override String get pauseSelected => 'Auswahl pausieren';
	@override String get resumeSelected => 'Auswahl fortsetzen';
	@override String get deleteSelected => 'Auswahl löschen';
	@override String get totalSaved => 'Gesamt gespart';
	@override String get checkAll => 'Alle prüfen';
	@override String get tracked => 'Verfolgt';
	@override String get priceDrops => 'Preissenkungen';
	@override String get lastCheck => 'Letzte Prüfung';
	@override String get filterAll => 'Alle';
	@override String get filterActive => 'Aktiv';
	@override String get filterPriceDropped => 'Gesunken';
	@override String get filterTargetHit => 'Ziel erreicht';
	@override String get filterErrors => 'Fehler';
	@override String get filterPaused => 'Pausiert';
	@override String get trackProduct => 'Produkt verfolgen';
	@override String get trackFirstProduct => 'Erstes Produkt verfolgen';
	@override String get resetFilters => 'Filter zurücksetzen';
	@override String get emptyTitle => 'Deine Merkliste ist bereit';
	@override String get emptyBody => 'Füge einen Shop-Link hinzu und tippe auf den Preis auf der Seite, um lokal die Überwachung zu starten.';
	@override String get noMatchTitle => 'Keine passenden Einträge';
	@override String get noMatchBody => 'Wechsle die Filter oder hebe deine aktive Auswahl auf.';
	@override String get checking => 'Prüfe...';
}

// Path: trackSheet
class _Translations$trackSheet$de extends Translations$trackSheet$en {
	_Translations$trackSheet$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Produkt verfolgen';
	@override String get subtitle => 'Gib einen Produktlink ein oder füge ihn ein, um die Seite zu laden und den Preis zu wählen.';
	@override String get urlLabel => 'Produkt-URL';
	@override String get pasteFromClipboard => 'Aus Zwischenablage einfügen';
	@override String get continueLabel => 'Weiter';
	@override String get clearUrl => 'URL löschen';
	@override String get invalidUrl => 'Gültige http:// oder https:// Produkt-URL eingeben';
	@override String get emptyClipboard => 'Zwischenablage enthält keinen Link.';
}

// Path: settings
class _Translations$settings$de extends Translations$settings$en {
	_Translations$settings$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Einstellungen';
	@override String get appearance => 'Darstellung';
	@override String get theme => 'Design';
	@override String get themeSystem => 'System';
	@override String get themeLight => 'Hell';
	@override String get themeDark => 'Dunkel';
	@override String get dynamicColors => 'Dynamische Farben';
	@override String get dynamicColorsSubtitle => 'Hintergrundfarben übernehmen, falls unterstützt';
	@override String get accentTone => 'Akzentfarbe';
	@override String get language => 'Sprache';
	@override String get displaySize => 'Anzeigegröße (DPI)';
	@override String get displaySizeSubtitle => 'Gesamte App-Oberfläche skalieren';
	@override String get trackingNotifications => 'Tracking & Benachrichtigungen';
	@override String get checkInterval => 'Prüfintervall';
	@override String get defaultCurrency => 'Standardwährung';
	@override String get lastBackgroundSweep => 'Letzter Hintergrundlauf';
	@override String get noSweepYet => 'Noch kein Hintergrundlauf aufgezeichnet';
	@override String get headsUpPriceRises => 'Pop-up bei Preisanstieg';
	@override String get headsUpSubtitle => 'Prioritätsbanner anzeigen';
	@override String get desktopWebView => 'Desktop-WebView Standard';
	@override String get desktopWebViewSubtitle => 'Desktop-Chrome-User-Agent verwenden';
	@override String get adBlocker => 'Werbeblocker';
	@override String get quietHours => 'Ruhezeiten';
	@override String get organizationApp => 'Organisation & App';
	@override String get manageTags => 'Tags verwalten';
	@override String get backupRestore => 'Backup & Wiederherstellung';
	@override String get recentlyDeleted => 'Zuletzt gelöscht';
	@override String get permissions => 'Berechtigungen';
	@override String get aboutTrackUp => 'Über TrackUp';
	@override String get autoCheckUpdates => 'Automatisch nach Updates suchen';
	@override String get autoCheckUpdatesSubtitle => 'Beim App-Start auf GitHub Releases prüfen';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Alle Warnungen von ${start} bis ${end} stummschalten';
	@override String get quietHoursSheetDesc => 'Alle Benachrichtigungen und Alarme mit hoher Priorität in diesem Zeitraum stummschalten.';
	@override String get quietHoursStart => 'Startzeit';
	@override String get quietHoursEnd => 'Endzeit';
	@override String get saveQuietHours => 'Ruhezeiten speichern';
	@override String get quietHoursAllowAlarms => 'Alarme mit hoher Priorität erlauben';
	@override String get quietHoursAllowAlarmsSubtitle => 'Vollbildalarme auch während der Ruhezeiten auslösen';
}

// Path: permissions
class _Translations$permissions$de extends Translations$permissions$en {
	_Translations$permissions$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Berechtigungen';
	@override String get refreshStatus => 'Status aktualisieren';
	@override String get priceDropNotifications => 'Preissenkungs-Benachrichtigungen';
	@override String get priceDropNotificationsDesc => 'Erlaubt TrackUp Pop-up-Banner, wenn Preise fallen oder dein Ziel erreichen.';
	@override String get enableNotifications => 'Benachrichtigungen aktivieren';
	@override String get granted => 'Erteilt';
	@override String get unrestrictedBackgroundChecks => 'Uneingeschränkte Hintergrundprüfungen';
	@override String get unrestrictedBackgroundChecksDesc => 'Öffnet die Android-Akkuoptimierung, damit du TrackUp auf Uneingeschränkt setzen kannst.';
	@override String get openBatterySettings => 'Akku-Einstellungen öffnen';
	@override String get unrestricted => 'Uneingeschränkt';
	@override String get lastBackgroundSweep => 'Letzter Hintergrundlauf';
	@override String get openSystemSettings => 'Systemeinstellungen öffnen';
	@override String get alarmsReminders => 'Wecker & Erinnerungen';
	@override String get alarmsRemindersDesc => 'Erlaubt Elementen mit hoher Priorität sofortige Alarmmeldungen (beachtet Ruhezeiten).';
	@override String get allowed => 'Erlaubt';
	@override String get openAlarmSettings => 'Wecker-Einstellungen öffnen';
	@override String get fullScreenAlarms => 'Vollbild-Alarme';
	@override String get fullScreenAlarmsDesc => 'Ermöglicht die Vollbildanzeige von Hochprioritäts-Alarmen auf dem Sperrbildschirm und über anderen Apps.';
	@override String get openFullScreenAlarmSettings => 'Vollbild-Einstellungen öffnen';
}

// Path: about
class _Translations$about$de extends Translations$about$en {
	_Translations$about$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Über TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Ein vollständig quelloffener, privater Preiswächter, der zu 100 % auf deinem Gerät läuft. Keine Konten, keine Werbung, keine Datensammlung.';
	@override String get builtBy => 'Entwickelt von Burhanuddin Bohra';
	@override String get version => 'Version';
	@override String get diagnosticsDebug => 'Diagnose & Debug-Tools';
	@override String get sourceCode => 'Quellcode';
	@override String get releasesUpdates => 'Releases & Updates';
	@override String get releasesSubtitle => 'Neue APKs auf GitHub Releases ansehen';
	@override String get reportBug => 'Fehler melden oder Feature vorschlagen';
	@override String get reportBugSubtitle => 'Issue auf GitHub öffnen';
	@override String get license => 'Lizenz';
	@override String get licenseSubtitle => 'Apache-Lizenz 2.0';
	@override String get openSourceLicenses => 'Open-Source-Lizenzen';
	@override String get openSourceLicensesSubtitle => 'Hinweise zu Drittanbieter-Paketen ansehen';
	@override String get openLinkError => 'Link konnte nicht im Browser geöffnet werden.';
	@override String get checkForUpdates => 'Nach Updates suchen';
	@override String get checkingForUpdates => 'GitHub Releases werden geprüft...';
	@override String get upToDate => 'Du nutzt bereits die neueste Version.';
	@override String get updateCheckFailed => 'Updates konnten derzeit nicht geprüft werden.';
}

// Path: productDetails
class _Translations$productDetails$de extends Translations$productDetails$en {
	_Translations$productDetails$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get current => 'Aktuell';
	@override String get target => 'Ziel';
	@override String get notSet => 'Nicht festgelegt';
	@override String lowest({required Object range}) => 'Niedrigster (${range})';
	@override String highest({required Object range}) => 'Höchster (${range})';
	@override String get priceHistory => 'Preisverlauf';
	@override String get watchLog => 'Prüfprotokoll';
	@override String get checkNow => 'Jetzt prüfen';
	@override String get clearLog => 'Protokoll leeren';
	@override String get watchLogCleared => 'Prüfprotokoll geleert.';
}

// Path: update
class _Translations$update$de extends Translations$update$en {
	_Translations$update$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Update verfügbar';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Neuigkeiten';
	@override String get noReleaseNotes => 'Fehlerbehebungen und Leistungsverbesserungen.';
	@override String get updateNow => 'Jetzt aktualisieren';
	@override String get downloadApk => 'APK herunterladen';
	@override String downloading({required Object percent}) => 'APK wird heruntergeladen... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256-Prüfsumme wird überprüft...';
	@override String get startingInstaller => 'Android-Installer wird geöffnet...';
	@override String savedToDownloads({required Object path}) => 'Gespeichert unter ${path}';
	@override String get installPermissionNeeded => 'Erlaube TrackUp in den Android-Einstellungen die Installation von Updates und tippe dann erneut auf „Jetzt aktualisieren“.';
	@override String get openSettings => 'Einstellungen öffnen';
	@override String get skipVersion => 'Diese Version überspringen';
	@override String get viewOnGithub => 'Auf GitHub ansehen';
	@override String get cancelDownload => 'Abbrechen';
	@override String downloadFailed({required Object error}) => 'Update fehlgeschlagen: ${error}';
}

// Path: alarm
class _Translations$alarm$de extends Translations$alarm$en {
	_Translations$alarm$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alarm mit hoher Priorität';
	@override String get subtitleDefault => 'Alarmmeldung auslösen (beachtet Ruhezeiten)';
	@override String get subtitlePrice => 'Alarm bei Preisänderung (beachtet Ruhezeiten)';
	@override String get subtitleVisual => 'Alarm bei deutlicher visueller Änderung (beachtet Ruhezeiten)';
	@override String get badge => 'Alarm';
	@override String get permissionSnackBar => 'Erlaube „Wecker und Erinnerungen“ für TrackUp, damit wichtige Alarme zuverlässig klingeln.';
}

// Path: visual
class _Translations$visual$de extends Translations$visual$en {
	_Translations$visual$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Preis wählen';
	@override String get trackVisual => 'Visuell verfolgen';
	@override String get badge => 'Visuell';
	@override String get visualWatch => 'Visuelle Überwachung';
	@override String get fullView => 'Ganze Ansicht';
	@override String get cropRegion => 'Bereich wählen';
	@override String get cropHint => 'Ziehe den Rahmen oder die Ecken auf den gewünschten Bereich.';
	@override String get scrollHint => 'Scrolle zum gewünschten Abschnitt und erstelle eine Aufnahme.';
	@override String get capturing => 'Aufnahme...';
	@override String get captureAndTrack => 'Aufnehmen & verfolgen';
	@override String get captureFailed => 'Screenshot konnte nicht erstellt werden. Erneut versuchen.';
	@override String get confirmTitle => 'Visuelle Änderungen verfolgen';
	@override String get watchName => 'Name';
	@override String alertThresholdTitle({required Object percent}) => 'Alarmschwelle: ${percent}% visuelle Änderung';
	@override String alertThresholdSubtitle({required Object percent}) => 'Benachrichtigen, wenn sich mindestens ${percent}% des Bereichs ändern.';
	@override String get thresholdLabel => 'Schwelle für visuelle Änderung';
	@override String get updateBaseline => 'Referenz aktualisieren';
	@override String get saveVisualWatch => 'Überwachung speichern';
	@override String get recaptureArea => 'Seite / Bereich neu aufnehmen';
	@override String get recaptureShort => 'Neu aufnehmen';
	@override String get baseline => 'Referenz';
	@override String changedStatus({required Object percent}) => 'Geändert · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Unverändert · ${percent}%';
	@override String get modeLabel => 'Modus';
	@override String get lastDiffLabel => 'Letzte Differenz';
	@override String get thresholdMetric => 'Schwelle';
	@override String get statusLabel => 'Status';
	@override String get statusChanged => 'Geändert';
	@override String get statusUnchanged => 'Unverändert';
	@override String get diffTab => 'Visueller Vergleich';
	@override String get comparisonTitle => 'Bildvergleich';
	@override String get viewOriginal => 'Original';
	@override String get viewLatest => 'Aktuell';
	@override String get viewBefore => 'Vorher';
	@override String get viewDiff => 'Differenz';
	@override String get noScreenshotYet => 'Noch kein Screenshot aufgenommen.';
	@override String get noVisualChangeYet => 'Noch keine visuelle Änderung erfasst.';
	@override String get setAsBaseline => 'Als Referenz festlegen';
	@override String get baselineUpdated => 'Referenz-Screenshot aktualisiert.';
	@override String get logChanged => 'Visuelle Änderung erkannt';
	@override String get logNoChangeSingle => 'Keine visuelle Änderung';
	@override String logNoChangeMany({required Object count}) => 'Keine visuelle Änderung · ${count} Prüfungen';
	@override String get notifBadge => 'VISUELL';
	@override String notifDetail({required Object percent}) => 'Visuelle Änderung (+${percent}%)';
}

/// The flat map containing all translations for locale <de>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsDe {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Abbrechen',
			'common.save' => 'Speichern',
			'common.continueLabel' => 'Weiter',
			'common.close' => 'Schließen',
			'common.search' => 'Suchen',
			'common.clear' => 'Leeren',
			'common.done' => 'Fertig',
			'common.reset' => 'Zurücksetzen',
			'common.paste' => 'Einfügen',
			'languagePicker.title' => 'Sprache wählen',
			'languagePicker.searchHint' => 'Sprache oder Region suchen...',
			'languagePicker.defaultBadge' => 'Standard',
			'onboarding.skip' => 'Überspringen',
			'onboarding.next' => 'Weiter',
			'onboarding.getStarted' => 'Los geht\'s',
			'onboarding.languageTitle' => 'Sprache wählen',
			'onboarding.languageBody' => 'Wähle deine bevorzugte Sprache für TrackUp. Englisch ist standardmäßig eingestellt und lässt sich jederzeit in den Einstellungen ändern.',
			'onboarding.chooseLanguage' => 'Sprache ändern',
			'onboarding.privateTitle' => 'Datenschutz ab Werk',
			'onboarding.privateBody' => 'Preisabfrage, Anomalieerkennung und Preisverlauf bleiben komplett lokal auf deinem Gerät — ohne Konten oder Server.',
			'onboarding.pickerTitle' => 'Jeden Preis antippen',
			'onboarding.pickerBody' => 'Surfe direkt in TrackUp, schließe Cookie-Banner automatisch und tippe einfach auf den Preis, um ihn zu verfolgen.',
			'onboarding.chartsTitle' => 'Smarte Diagramme & Schutz',
			'onboarding.chartsBody' => 'Analysiere 365-Tage-Preistrends und Zielpreise, während verdächtige Preissprünge automatisch geprüft werden.',
			'onboarding.alertsTitle' => 'Sofort-Alarme & Ruhezeiten',
			'onboarding.alertsBody' => 'Erhalte Benachrichtigungen bei Preissenkungen, Zielpreisen oder Verfügbarkeit — mit Ruhezeiten und Deal-Karten.',
			'onboarding.openSourceTitle' => '100% Open Source & Unbegrenzt',
			'onboarding.openSourceBody' => 'Keine Abos, keine Paywalls, keine Werbung und keine Limits. Alle Funktionen von TrackUp sind kostenlos.',
			'onboarding.notificationsTitle' => 'Preisalarme erlauben',
			'onboarding.notificationsBody' => 'Aktiviere Benachrichtigungen, damit dich TrackUp sofort informiert, wenn ein Preis fällt oder dein Ziel erreicht.',
			'onboarding.allowNotifications' => 'Benachrichtigungen erlauben',
			'onboarding.notificationsEnabled' => 'Benachrichtigungen aktiv',
			'onboarding.batteryTitle' => 'Uneingeschränkte Hintergrundprüfungen',
			'onboarding.batteryBody' => 'Stelle TrackUp in den Android-Akku-Einstellungen auf „Uneingeschränkt“, damit geplante Preischecks zuverlässig laufen.',
			'onboarding.openBatterySettings' => 'Akku-Einstellungen öffnen',
			'onboarding.batteryUnrestricted' => 'Akku uneingeschränkt',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Ordneransicht',
			'home.listView' => 'Listenansicht',
			'home.sortWatchlist' => 'Liste sortieren',
			'home.notifications' => 'Benachrichtigungen',
			'home.settings' => 'Einstellungen',
			'home.search' => 'Suchen',
			'home.clearSelection' => 'Auswahl aufheben',
			'home.backToFolders' => 'Zurück zu Ordnern',
			'home.selectAll' => 'Alle auswählen',
			'home.pauseSelected' => 'Auswahl pausieren',
			'home.resumeSelected' => 'Auswahl fortsetzen',
			'home.deleteSelected' => 'Auswahl löschen',
			'home.totalSaved' => 'Gesamt gespart',
			'home.checkAll' => 'Alle prüfen',
			'home.tracked' => 'Verfolgt',
			'home.priceDrops' => 'Preissenkungen',
			'home.lastCheck' => 'Letzte Prüfung',
			'home.filterAll' => 'Alle',
			'home.filterActive' => 'Aktiv',
			'home.filterPriceDropped' => 'Gesunken',
			'home.filterTargetHit' => 'Ziel erreicht',
			'home.filterErrors' => 'Fehler',
			'home.filterPaused' => 'Pausiert',
			'home.trackProduct' => 'Produkt verfolgen',
			'home.trackFirstProduct' => 'Erstes Produkt verfolgen',
			'home.resetFilters' => 'Filter zurücksetzen',
			'home.emptyTitle' => 'Deine Merkliste ist bereit',
			'home.emptyBody' => 'Füge einen Shop-Link hinzu und tippe auf den Preis auf der Seite, um lokal die Überwachung zu starten.',
			'home.noMatchTitle' => 'Keine passenden Einträge',
			'home.noMatchBody' => 'Wechsle die Filter oder hebe deine aktive Auswahl auf.',
			'home.checking' => 'Prüfe...',
			'trackSheet.title' => 'Produkt verfolgen',
			'trackSheet.subtitle' => 'Gib einen Produktlink ein oder füge ihn ein, um die Seite zu laden und den Preis zu wählen.',
			'trackSheet.urlLabel' => 'Produkt-URL',
			'trackSheet.pasteFromClipboard' => 'Aus Zwischenablage einfügen',
			'trackSheet.continueLabel' => 'Weiter',
			'trackSheet.clearUrl' => 'URL löschen',
			'trackSheet.invalidUrl' => 'Gültige http:// oder https:// Produkt-URL eingeben',
			'trackSheet.emptyClipboard' => 'Zwischenablage enthält keinen Link.',
			'settings.title' => 'Einstellungen',
			'settings.appearance' => 'Darstellung',
			'settings.theme' => 'Design',
			'settings.themeSystem' => 'System',
			'settings.themeLight' => 'Hell',
			'settings.themeDark' => 'Dunkel',
			'settings.dynamicColors' => 'Dynamische Farben',
			'settings.dynamicColorsSubtitle' => 'Hintergrundfarben übernehmen, falls unterstützt',
			'settings.accentTone' => 'Akzentfarbe',
			'settings.language' => 'Sprache',
			'settings.displaySize' => 'Anzeigegröße (DPI)',
			'settings.displaySizeSubtitle' => 'Gesamte App-Oberfläche skalieren',
			'settings.trackingNotifications' => 'Tracking & Benachrichtigungen',
			'settings.checkInterval' => 'Prüfintervall',
			'settings.defaultCurrency' => 'Standardwährung',
			'settings.lastBackgroundSweep' => 'Letzter Hintergrundlauf',
			'settings.noSweepYet' => 'Noch kein Hintergrundlauf aufgezeichnet',
			'settings.headsUpPriceRises' => 'Pop-up bei Preisanstieg',
			'settings.headsUpSubtitle' => 'Prioritätsbanner anzeigen',
			'settings.desktopWebView' => 'Desktop-WebView Standard',
			'settings.desktopWebViewSubtitle' => 'Desktop-Chrome-User-Agent verwenden',
			'settings.adBlocker' => 'Werbeblocker',
			'settings.quietHours' => 'Ruhezeiten',
			'settings.organizationApp' => 'Organisation & App',
			'settings.manageTags' => 'Tags verwalten',
			'settings.backupRestore' => 'Backup & Wiederherstellung',
			'settings.recentlyDeleted' => 'Zuletzt gelöscht',
			'settings.permissions' => 'Berechtigungen',
			'settings.aboutTrackUp' => 'Über TrackUp',
			'settings.autoCheckUpdates' => 'Automatisch nach Updates suchen',
			'settings.autoCheckUpdatesSubtitle' => 'Beim App-Start auf GitHub Releases prüfen',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Alle Warnungen von ${start} bis ${end} stummschalten',
			'settings.quietHoursSheetDesc' => 'Alle Benachrichtigungen und Alarme mit hoher Priorität in diesem Zeitraum stummschalten.',
			'settings.quietHoursStart' => 'Startzeit',
			'settings.quietHoursEnd' => 'Endzeit',
			'settings.saveQuietHours' => 'Ruhezeiten speichern',
			'settings.quietHoursAllowAlarms' => 'Alarme mit hoher Priorität erlauben',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Vollbildalarme auch während der Ruhezeiten auslösen',
			'permissions.title' => 'Berechtigungen',
			'permissions.refreshStatus' => 'Status aktualisieren',
			'permissions.priceDropNotifications' => 'Preissenkungs-Benachrichtigungen',
			'permissions.priceDropNotificationsDesc' => 'Erlaubt TrackUp Pop-up-Banner, wenn Preise fallen oder dein Ziel erreichen.',
			'permissions.enableNotifications' => 'Benachrichtigungen aktivieren',
			'permissions.granted' => 'Erteilt',
			'permissions.unrestrictedBackgroundChecks' => 'Uneingeschränkte Hintergrundprüfungen',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Öffnet die Android-Akkuoptimierung, damit du TrackUp auf Uneingeschränkt setzen kannst.',
			'permissions.openBatterySettings' => 'Akku-Einstellungen öffnen',
			'permissions.unrestricted' => 'Uneingeschränkt',
			'permissions.lastBackgroundSweep' => 'Letzter Hintergrundlauf',
			'permissions.openSystemSettings' => 'Systemeinstellungen öffnen',
			'permissions.alarmsReminders' => 'Wecker & Erinnerungen',
			'permissions.alarmsRemindersDesc' => 'Erlaubt Elementen mit hoher Priorität sofortige Alarmmeldungen (beachtet Ruhezeiten).',
			'permissions.allowed' => 'Erlaubt',
			'permissions.openAlarmSettings' => 'Wecker-Einstellungen öffnen',
			'permissions.fullScreenAlarms' => 'Vollbild-Alarme',
			'permissions.fullScreenAlarmsDesc' => 'Ermöglicht die Vollbildanzeige von Hochprioritäts-Alarmen auf dem Sperrbildschirm und über anderen Apps.',
			'permissions.openFullScreenAlarmSettings' => 'Vollbild-Einstellungen öffnen',
			'about.title' => 'Über TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Ein vollständig quelloffener, privater Preiswächter, der zu 100 % auf deinem Gerät läuft. Keine Konten, keine Werbung, keine Datensammlung.',
			'about.builtBy' => 'Entwickelt von Burhanuddin Bohra',
			'about.version' => 'Version',
			'about.diagnosticsDebug' => 'Diagnose & Debug-Tools',
			'about.sourceCode' => 'Quellcode',
			'about.releasesUpdates' => 'Releases & Updates',
			'about.releasesSubtitle' => 'Neue APKs auf GitHub Releases ansehen',
			'about.reportBug' => 'Fehler melden oder Feature vorschlagen',
			'about.reportBugSubtitle' => 'Issue auf GitHub öffnen',
			'about.license' => 'Lizenz',
			'about.licenseSubtitle' => 'Apache-Lizenz 2.0',
			'about.openSourceLicenses' => 'Open-Source-Lizenzen',
			'about.openSourceLicensesSubtitle' => 'Hinweise zu Drittanbieter-Paketen ansehen',
			'about.openLinkError' => 'Link konnte nicht im Browser geöffnet werden.',
			'about.checkForUpdates' => 'Nach Updates suchen',
			'about.checkingForUpdates' => 'GitHub Releases werden geprüft...',
			'about.upToDate' => 'Du nutzt bereits die neueste Version.',
			'about.updateCheckFailed' => 'Updates konnten derzeit nicht geprüft werden.',
			'productDetails.current' => 'Aktuell',
			'productDetails.target' => 'Ziel',
			'productDetails.notSet' => 'Nicht festgelegt',
			'productDetails.lowest' => ({required Object range}) => 'Niedrigster (${range})',
			'productDetails.highest' => ({required Object range}) => 'Höchster (${range})',
			'productDetails.priceHistory' => 'Preisverlauf',
			'productDetails.watchLog' => 'Prüfprotokoll',
			'productDetails.checkNow' => 'Jetzt prüfen',
			'productDetails.clearLog' => 'Protokoll leeren',
			'productDetails.watchLogCleared' => 'Prüfprotokoll geleert.',
			'update.title' => 'Update verfügbar',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Neuigkeiten',
			'update.noReleaseNotes' => 'Fehlerbehebungen und Leistungsverbesserungen.',
			'update.updateNow' => 'Jetzt aktualisieren',
			'update.downloadApk' => 'APK herunterladen',
			'update.downloading' => ({required Object percent}) => 'APK wird heruntergeladen... ${percent}%',
			'update.verifyingSha256' => 'SHA-256-Prüfsumme wird überprüft...',
			'update.startingInstaller' => 'Android-Installer wird geöffnet...',
			'update.savedToDownloads' => ({required Object path}) => 'Gespeichert unter ${path}',
			'update.installPermissionNeeded' => 'Erlaube TrackUp in den Android-Einstellungen die Installation von Updates und tippe dann erneut auf „Jetzt aktualisieren“.',
			'update.openSettings' => 'Einstellungen öffnen',
			'update.skipVersion' => 'Diese Version überspringen',
			'update.viewOnGithub' => 'Auf GitHub ansehen',
			'update.cancelDownload' => 'Abbrechen',
			'update.downloadFailed' => ({required Object error}) => 'Update fehlgeschlagen: ${error}',
			'alarm.title' => 'Alarm mit hoher Priorität',
			'alarm.subtitleDefault' => 'Alarmmeldung auslösen (beachtet Ruhezeiten)',
			'alarm.subtitlePrice' => 'Alarm bei Preisänderung (beachtet Ruhezeiten)',
			'alarm.subtitleVisual' => 'Alarm bei deutlicher visueller Änderung (beachtet Ruhezeiten)',
			'alarm.badge' => 'Alarm',
			'alarm.permissionSnackBar' => 'Erlaube „Wecker und Erinnerungen“ für TrackUp, damit wichtige Alarme zuverlässig klingeln.',
			'visual.pickPrice' => 'Preis wählen',
			'visual.trackVisual' => 'Visuell verfolgen',
			'visual.badge' => 'Visuell',
			'visual.visualWatch' => 'Visuelle Überwachung',
			'visual.fullView' => 'Ganze Ansicht',
			'visual.cropRegion' => 'Bereich wählen',
			'visual.cropHint' => 'Ziehe den Rahmen oder die Ecken auf den gewünschten Bereich.',
			'visual.scrollHint' => 'Scrolle zum gewünschten Abschnitt und erstelle eine Aufnahme.',
			'visual.capturing' => 'Aufnahme...',
			'visual.captureAndTrack' => 'Aufnehmen & verfolgen',
			'visual.captureFailed' => 'Screenshot konnte nicht erstellt werden. Erneut versuchen.',
			'visual.confirmTitle' => 'Visuelle Änderungen verfolgen',
			'visual.watchName' => 'Name',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Alarmschwelle: ${percent}% visuelle Änderung',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Benachrichtigen, wenn sich mindestens ${percent}% des Bereichs ändern.',
			'visual.thresholdLabel' => 'Schwelle für visuelle Änderung',
			'visual.updateBaseline' => 'Referenz aktualisieren',
			'visual.saveVisualWatch' => 'Überwachung speichern',
			'visual.recaptureArea' => 'Seite / Bereich neu aufnehmen',
			'visual.recaptureShort' => 'Neu aufnehmen',
			'visual.baseline' => 'Referenz',
			'visual.changedStatus' => ({required Object percent}) => 'Geändert · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Unverändert · ${percent}%',
			'visual.modeLabel' => 'Modus',
			'visual.lastDiffLabel' => 'Letzte Differenz',
			'visual.thresholdMetric' => 'Schwelle',
			'visual.statusLabel' => 'Status',
			'visual.statusChanged' => 'Geändert',
			'visual.statusUnchanged' => 'Unverändert',
			'visual.diffTab' => 'Visueller Vergleich',
			'visual.comparisonTitle' => 'Bildvergleich',
			'visual.viewOriginal' => 'Original',
			'visual.viewLatest' => 'Aktuell',
			'visual.viewBefore' => 'Vorher',
			'visual.viewDiff' => 'Differenz',
			'visual.noScreenshotYet' => 'Noch kein Screenshot aufgenommen.',
			'visual.noVisualChangeYet' => 'Noch keine visuelle Änderung erfasst.',
			'visual.setAsBaseline' => 'Als Referenz festlegen',
			'visual.baselineUpdated' => 'Referenz-Screenshot aktualisiert.',
			'visual.logChanged' => 'Visuelle Änderung erkannt',
			'visual.logNoChangeSingle' => 'Keine visuelle Änderung',
			'visual.logNoChangeMany' => ({required Object count}) => 'Keine visuelle Änderung · ${count} Prüfungen',
			'visual.notifBadge' => 'VISUELL',
			'visual.notifDetail' => ({required Object percent}) => 'Visuelle Änderung (+${percent}%)',
			_ => null,
		};
	}
}
