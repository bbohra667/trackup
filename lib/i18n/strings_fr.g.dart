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
class TranslationsFr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsFr _root = this; // ignore: unused_field

	@override 
	TranslationsFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$fr common = _Translations$common$fr._(_root);
	@override late final _Translations$languagePicker$fr languagePicker = _Translations$languagePicker$fr._(_root);
	@override late final _Translations$onboarding$fr onboarding = _Translations$onboarding$fr._(_root);
	@override late final _Translations$home$fr home = _Translations$home$fr._(_root);
	@override late final _Translations$trackSheet$fr trackSheet = _Translations$trackSheet$fr._(_root);
	@override late final _Translations$settings$fr settings = _Translations$settings$fr._(_root);
	@override late final _Translations$permissions$fr permissions = _Translations$permissions$fr._(_root);
	@override late final _Translations$about$fr about = _Translations$about$fr._(_root);
	@override late final _Translations$productDetails$fr productDetails = _Translations$productDetails$fr._(_root);
	@override late final _Translations$update$fr update = _Translations$update$fr._(_root);
	@override late final _Translations$alarm$fr alarm = _Translations$alarm$fr._(_root);
	@override late final _Translations$visual$fr visual = _Translations$visual$fr._(_root);
}

// Path: common
class _Translations$common$fr extends Translations$common$en {
	_Translations$common$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Annuler';
	@override String get save => 'Enregistrer';
	@override String get continueLabel => 'Continuer';
	@override String get close => 'Fermer';
	@override String get search => 'Rechercher';
	@override String get clear => 'Effacer';
	@override String get done => 'Terminé';
	@override String get reset => 'Réinitialiser';
	@override String get paste => 'Coller';
}

// Path: languagePicker
class _Translations$languagePicker$fr extends Translations$languagePicker$en {
	_Translations$languagePicker$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Choisir la langue';
	@override String get searchHint => 'Rechercher une langue ou un pays...';
	@override String get defaultBadge => 'Par défaut';
}

// Path: onboarding
class _Translations$onboarding$fr extends Translations$onboarding$en {
	_Translations$onboarding$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Ignorer';
	@override String get next => 'Suivant';
	@override String get getStarted => 'Commencer';
	@override String get languageTitle => 'Choisissez votre langue';
	@override String get languageBody => 'Sélectionnez votre langue préférée pour TrackUp. L\'anglais est défini par défaut et vous pouvez changer à tout moment dans les Paramètres.';
	@override String get chooseLanguage => 'Changer de langue';
	@override String get privateTitle => 'Privé par conception';
	@override String get privateBody => 'Extraction des prix, détection d\'anomalies et historique restent strictement sur votre appareil — sans compte ni serveur externe.';
	@override String get pickerTitle => 'Touchez n\'importe quel prix';
	@override String get pickerBody => 'Naviguez directement dans TrackUp, fermez automatiquement les fenêtres de cookies et touchez le prix pour le suivre.';
	@override String get chartsTitle => 'Graphiques intelligents & quarantaine';
	@override String get chartsBody => 'Explorez les tendances sur 365 jours et vos objectifs pendant que les baisses suspectes sont vérifiées automatiquement.';
	@override String get alertsTitle => 'Alertes instantanées & heures calmes';
	@override String get alertsBody => 'Soyez averti dès qu\'un prix baisse, atteint votre cible ou revient en stock — avec heures calmes et partage de cartes.';
	@override String get openSourceTitle => '100% Open Source & Illimité';
	@override String get openSourceBody => 'Aucun abonnement, aucun mur payant, aucune publicité ni limite d\'articles. Toutes les fonctionnalités sont gratuites.';
	@override String get notificationsTitle => 'Autoriser les alertes de prix';
	@override String get notificationsBody => 'Activez les notifications pour être averti dès qu\'un prix suivi baisse, atteint votre objectif ou revient en stock.';
	@override String get allowNotifications => 'Autoriser les notifications';
	@override String get notificationsEnabled => 'Notifications activées';
	@override String get batteryTitle => 'Vérifications en arrière-plan sans restriction';
	@override String get batteryBody => 'Définissez TrackUp sur « Non restreinte » dans l\'optimisation de la batterie Android pour des vérifications fiables.';
	@override String get openBatterySettings => 'Ouvrir les paramètres batterie';
	@override String get batteryUnrestricted => 'Batterie sans restriction';
}

// Path: home
class _Translations$home$fr extends Translations$home$en {
	_Translations$home$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Vue dossiers';
	@override String get listView => 'Vue liste';
	@override String get sortWatchlist => 'Trier la liste';
	@override String get notifications => 'Notifications';
	@override String get settings => 'Paramètres';
	@override String get search => 'Rechercher';
	@override String get clearSelection => 'Effacer la sélection';
	@override String get backToFolders => 'Retour aux dossiers';
	@override String get selectAll => 'Tout sélectionner';
	@override String get pauseSelected => 'Mettre en pause';
	@override String get resumeSelected => 'Reprendre';
	@override String get deleteSelected => 'Supprimer';
	@override String get totalSaved => 'Total économisé';
	@override String get checkAll => 'Tout vérifier';
	@override String get tracked => 'Suivis';
	@override String get priceDrops => 'Baisses';
	@override String get lastCheck => 'Dernière vérif.';
	@override String get filterAll => 'Tous';
	@override String get filterActive => 'Actifs';
	@override String get filterPriceDropped => 'En baisse';
	@override String get filterTargetHit => 'Objectif atteint';
	@override String get filterErrors => 'Erreurs';
	@override String get filterPaused => 'En pause';
	@override String get trackProduct => 'Suivre un produit';
	@override String get trackFirstProduct => 'Suivre un premier produit';
	@override String get resetFilters => 'Réinitialiser les filtres';
	@override String get emptyTitle => 'Votre liste est prête';
	@override String get emptyBody => 'Ajoutez un lien marchand et touchez le prix sur la page pour lancer le suivi privé sur votre appareil.';
	@override String get noMatchTitle => 'Aucun élément correspondant';
	@override String get noMatchBody => 'Essayez de changer de filtre ou d\'effacer la sélection.';
	@override String get checking => 'Vérification...';
}

// Path: trackSheet
class _Translations$trackSheet$fr extends Translations$trackSheet$en {
	_Translations$trackSheet$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Suivre un produit';
	@override String get subtitle => 'Saisissez ou collez le lien d\'un produit pour charger la page et sélectionner son prix.';
	@override String get urlLabel => 'URL du produit';
	@override String get pasteFromClipboard => 'Coller du presse-papiers';
	@override String get continueLabel => 'Continuer';
	@override String get clearUrl => 'Effacer l\'URL';
	@override String get invalidUrl => 'Entrez une URL http:// ou https:// valide';
	@override String get emptyClipboard => 'Le presse-papiers ne contient aucun lien.';
}

// Path: settings
class _Translations$settings$fr extends Translations$settings$en {
	_Translations$settings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paramètres';
	@override String get appearance => 'Apparence';
	@override String get theme => 'Thème';
	@override String get themeSystem => 'Système';
	@override String get themeLight => 'Clair';
	@override String get themeDark => 'Sombre';
	@override String get dynamicColors => 'Couleurs dynamiques';
	@override String get dynamicColorsSubtitle => 'Adapter aux couleurs du fond d\'écran';
	@override String get accentTone => 'Couleur d\'accentuation';
	@override String get language => 'Langue';
	@override String get displaySize => 'Taille d\'affichage (DPI)';
	@override String get displaySizeSubtitle => 'Redimensionner toute l\'interface';
	@override String get trackingNotifications => 'Suivi et notifications';
	@override String get checkInterval => 'Fréquence de vérification';
	@override String get defaultCurrency => 'Devise par défaut';
	@override String get lastBackgroundSweep => 'Dernier balayage en arrière-plan';
	@override String get noSweepYet => 'Aucun balayage enregistré';
	@override String get headsUpPriceRises => 'Alertes prioritaires de hausse';
	@override String get headsUpSubtitle => 'Afficher les bannières prioritaires';
	@override String get desktopWebView => 'Mode bureau par défaut';
	@override String get desktopWebViewSubtitle => 'Utiliser l\'agent Chrome bureau';
	@override String get adBlocker => 'Bloqueur de publicités';
	@override String get quietHours => 'Heures calmes';
	@override String get organizationApp => 'Organisation et application';
	@override String get manageTags => 'Gérer les étiquettes';
	@override String get backupRestore => 'Sauvegarde et restauration';
	@override String get recentlyDeleted => 'Supprimés récemment';
	@override String get permissions => 'Autorisations';
	@override String get aboutTrackUp => 'À propos de TrackUp';
	@override String get autoCheckUpdates => 'Vérifier automatiquement les mises à jour';
	@override String get autoCheckUpdatesSubtitle => 'Consulter GitHub Releases à l\'ouverture de l\'app';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Couper toutes les alertes de ${start} à ${end}';
	@override String get quietHoursSheetDesc => 'Couper toutes les notifications et alarmes haute priorité pendant cette plage horaire.';
	@override String get quietHoursStart => 'Heure de début';
	@override String get quietHoursEnd => 'Heure de fin';
	@override String get saveQuietHours => 'Enregistrer les heures calmes';
	@override String get quietHoursAllowAlarms => 'Autoriser les alarmes haute priorité';
	@override String get quietHoursAllowAlarmsSubtitle => 'Faire sonner les alarmes plein écran pendant les heures calmes';
}

// Path: permissions
class _Translations$permissions$fr extends Translations$permissions$en {
	_Translations$permissions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Autorisations';
	@override String get refreshStatus => 'Actualiser';
	@override String get priceDropNotifications => 'Notifications de baisse de prix';
	@override String get priceDropNotificationsDesc => 'Permet à TrackUp d\'afficher des alertes lorsque les prix baissent ou atteignent votre cible.';
	@override String get enableNotifications => 'Activer les notifications';
	@override String get granted => 'Accordée';
	@override String get unrestrictedBackgroundChecks => 'Vérifications en arrière-plan sans restriction';
	@override String get unrestrictedBackgroundChecksDesc => 'Ouvre les paramètres de batterie Android pour passer TrackUp sur Sans restriction.';
	@override String get openBatterySettings => 'Ouvrir les paramètres batterie';
	@override String get unrestricted => 'Sans restriction';
	@override String get lastBackgroundSweep => 'Dernier balayage en arrière-plan';
	@override String get openSystemSettings => 'Ouvrir les paramètres système';
	@override String get alarmsReminders => 'Alarmes et rappels';
	@override String get alarmsRemindersDesc => 'Permet aux articles haute priorité de déclencher immédiatement une alarme (respecte les heures calmes).';
	@override String get allowed => 'Autorisé';
	@override String get openAlarmSettings => 'Ouvrir les paramètres d\'alarme';
	@override String get fullScreenAlarms => 'Alarmes plein écran';
	@override String get fullScreenAlarmsDesc => 'Permet aux alarmes haute priorité d\'apparaître en plein écran sur l\'écran verrouillé et au-dessus des autres applications.';
	@override String get openFullScreenAlarmSettings => 'Ouvrir les réglages plein écran';
}

// Path: about
class _Translations$about$fr extends Translations$about$en {
	_Translations$about$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'À propos de TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Un outil open source de suivi des prix fonctionnant à 100% sur votre appareil. Sans compte, sans pub ni collecte de données.';
	@override String get builtBy => 'Développé par Burhanuddin Bohra';
	@override String get version => 'Version';
	@override String get diagnosticsDebug => 'Diagnostics et débogage';
	@override String get sourceCode => 'Code source';
	@override String get releasesUpdates => 'Versions et mises à jour';
	@override String get releasesSubtitle => 'Voir les nouveaux APK sur GitHub Releases';
	@override String get reportBug => 'Signaler un bug ou suggérer';
	@override String get reportBugSubtitle => 'Ouvrir une issue sur GitHub';
	@override String get license => 'Licence';
	@override String get licenseSubtitle => 'Licence Apache 2.0';
	@override String get openSourceLicenses => 'Licences open source';
	@override String get openSourceLicensesSubtitle => 'Voir les mentions des paquets tiers';
	@override String get openLinkError => 'Impossible d\'ouvrir le lien dans le navigateur.';
	@override String get checkForUpdates => 'Rechercher des mises à jour';
	@override String get checkingForUpdates => 'Vérification de GitHub Releases...';
	@override String get upToDate => 'Vous utilisez déjà la dernière version.';
	@override String get updateCheckFailed => 'Impossible de vérifier les mises à jour pour le moment.';
}

// Path: productDetails
class _Translations$productDetails$fr extends Translations$productDetails$en {
	_Translations$productDetails$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get current => 'Actuel';
	@override String get target => 'Cible';
	@override String get notSet => 'Non définie';
	@override String lowest({required Object range}) => 'Plus bas (${range})';
	@override String highest({required Object range}) => 'Plus haut (${range})';
	@override String get priceHistory => 'Historique des prix';
	@override String get watchLog => 'Journal de suivi';
	@override String get checkNow => 'Vérifier';
	@override String get clearLog => 'Vider le journal';
	@override String get watchLogCleared => 'Journal de suivi vidé.';
}

// Path: update
class _Translations$update$fr extends Translations$update$en {
	_Translations$update$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mise à jour disponible';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Nouveautés';
	@override String get noReleaseNotes => 'Corrections de bogues et améliorations des performances.';
	@override String get updateNow => 'Mettre à jour';
	@override String get downloadApk => 'Télécharger l\'APK';
	@override String downloading({required Object percent}) => 'Téléchargement de l\'APK... ${percent}%';
	@override String get verifyingSha256 => 'Vérification de la somme SHA-256...';
	@override String get startingInstaller => 'Ouverture de l\'installateur Android...';
	@override String savedToDownloads({required Object path}) => 'Enregistré dans ${path}';
	@override String get installPermissionNeeded => 'Autorisez TrackUp à installer des mises à jour dans les paramètres Android, puis appuyez à nouveau sur Mettre à jour.';
	@override String get openSettings => 'Ouvrir les paramètres';
	@override String get skipVersion => 'Ignorer cette version';
	@override String get viewOnGithub => 'Voir sur GitHub';
	@override String get cancelDownload => 'Annuler';
	@override String downloadFailed({required Object error}) => 'Échec de la mise à jour : ${error}';
}

// Path: alarm
class _Translations$alarm$fr extends Translations$alarm$en {
	_Translations$alarm$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alarme haute priorité';
	@override String get subtitleDefault => 'Déclencher une alerte d\'alarme (respecte les heures calmes)';
	@override String get subtitlePrice => 'Alarme lors d\'un changement de prix (respecte les heures calmes)';
	@override String get subtitleVisual => 'Alarme lors d\'un changement visuel important (respecte les heures calmes)';
	@override String get badge => 'Alarme';
	@override String get permissionSnackBar => 'Autorisez « Alarmes et rappels » pour TrackUp afin que les alarmes prioritaires sonnent de manière fiable.';
}

// Path: visual
class _Translations$visual$fr extends Translations$visual$en {
	_Translations$visual$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Choisir le prix';
	@override String get trackVisual => 'Suivi visuel';
	@override String get badge => 'Visuel';
	@override String get visualWatch => 'Suivi visuel';
	@override String get fullView => 'Vue complète';
	@override String get cropRegion => 'Zone à recadrer';
	@override String get cropHint => 'Faites glisser le cadre ou les coins pour définir la zone.';
	@override String get scrollHint => 'Faites défiler vers la section souhaitée puis capturez.';
	@override String get capturing => 'Capture...';
	@override String get captureAndTrack => 'Capturer et suivre';
	@override String get captureFailed => 'Impossible de prendre la capture. Réessayez.';
	@override String get confirmTitle => 'Suivre les changements visuels';
	@override String get watchName => 'Nom';
	@override String alertThresholdTitle({required Object percent}) => 'Seuil d\'alerte : ${percent}% de changement visuel';
	@override String alertThresholdSubtitle({required Object percent}) => 'Notifier si au moins ${percent}% de la zone capturée change.';
	@override String get thresholdLabel => 'Seuil de changement visuel';
	@override String get updateBaseline => 'Mettre à jour la référence';
	@override String get saveVisualWatch => 'Enregistrer le suivi visuel';
	@override String get recaptureArea => 'Recapturer la page / zone';
	@override String get recaptureShort => 'Recapturer';
	@override String get baseline => 'Référence';
	@override String changedStatus({required Object percent}) => 'Modifié · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Inchangé · ${percent}%';
	@override String get modeLabel => 'Mode';
	@override String get lastDiffLabel => 'Dernier écart';
	@override String get thresholdMetric => 'Seuil';
	@override String get statusLabel => 'Statut';
	@override String get statusChanged => 'Modifié';
	@override String get statusUnchanged => 'Inchangé';
	@override String get diffTab => 'Diff visuelle';
	@override String get comparisonTitle => 'Comparaison visuelle';
	@override String get viewOriginal => 'Originale';
	@override String get viewLatest => 'Actuel';
	@override String get viewBefore => 'Avant';
	@override String get viewDiff => 'Diff';
	@override String get noScreenshotYet => 'Aucune capture enregistrée.';
	@override String get noVisualChangeYet => 'Aucun changement visuel enregistré.';
	@override String get setAsBaseline => 'Définir comme référence';
	@override String get baselineUpdated => 'Capture de référence mise à jour.';
	@override String get logChanged => 'Changement visuel détecté';
	@override String get logNoChangeSingle => 'Aucun changement visuel';
	@override String logNoChangeMany({required Object count}) => 'Aucun changement visuel · ${count} vérifications';
	@override String get notifBadge => 'VISUEL';
	@override String notifDetail({required Object percent}) => 'Changement visuel (+${percent}%)';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Annuler',
			'common.save' => 'Enregistrer',
			'common.continueLabel' => 'Continuer',
			'common.close' => 'Fermer',
			'common.search' => 'Rechercher',
			'common.clear' => 'Effacer',
			'common.done' => 'Terminé',
			'common.reset' => 'Réinitialiser',
			'common.paste' => 'Coller',
			'languagePicker.title' => 'Choisir la langue',
			'languagePicker.searchHint' => 'Rechercher une langue ou un pays...',
			'languagePicker.defaultBadge' => 'Par défaut',
			'onboarding.skip' => 'Ignorer',
			'onboarding.next' => 'Suivant',
			'onboarding.getStarted' => 'Commencer',
			'onboarding.languageTitle' => 'Choisissez votre langue',
			'onboarding.languageBody' => 'Sélectionnez votre langue préférée pour TrackUp. L\'anglais est défini par défaut et vous pouvez changer à tout moment dans les Paramètres.',
			'onboarding.chooseLanguage' => 'Changer de langue',
			'onboarding.privateTitle' => 'Privé par conception',
			'onboarding.privateBody' => 'Extraction des prix, détection d\'anomalies et historique restent strictement sur votre appareil — sans compte ni serveur externe.',
			'onboarding.pickerTitle' => 'Touchez n\'importe quel prix',
			'onboarding.pickerBody' => 'Naviguez directement dans TrackUp, fermez automatiquement les fenêtres de cookies et touchez le prix pour le suivre.',
			'onboarding.chartsTitle' => 'Graphiques intelligents & quarantaine',
			'onboarding.chartsBody' => 'Explorez les tendances sur 365 jours et vos objectifs pendant que les baisses suspectes sont vérifiées automatiquement.',
			'onboarding.alertsTitle' => 'Alertes instantanées & heures calmes',
			'onboarding.alertsBody' => 'Soyez averti dès qu\'un prix baisse, atteint votre cible ou revient en stock — avec heures calmes et partage de cartes.',
			'onboarding.openSourceTitle' => '100% Open Source & Illimité',
			'onboarding.openSourceBody' => 'Aucun abonnement, aucun mur payant, aucune publicité ni limite d\'articles. Toutes les fonctionnalités sont gratuites.',
			'onboarding.notificationsTitle' => 'Autoriser les alertes de prix',
			'onboarding.notificationsBody' => 'Activez les notifications pour être averti dès qu\'un prix suivi baisse, atteint votre objectif ou revient en stock.',
			'onboarding.allowNotifications' => 'Autoriser les notifications',
			'onboarding.notificationsEnabled' => 'Notifications activées',
			'onboarding.batteryTitle' => 'Vérifications en arrière-plan sans restriction',
			'onboarding.batteryBody' => 'Définissez TrackUp sur « Non restreinte » dans l\'optimisation de la batterie Android pour des vérifications fiables.',
			'onboarding.openBatterySettings' => 'Ouvrir les paramètres batterie',
			'onboarding.batteryUnrestricted' => 'Batterie sans restriction',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Vue dossiers',
			'home.listView' => 'Vue liste',
			'home.sortWatchlist' => 'Trier la liste',
			'home.notifications' => 'Notifications',
			'home.settings' => 'Paramètres',
			'home.search' => 'Rechercher',
			'home.clearSelection' => 'Effacer la sélection',
			'home.backToFolders' => 'Retour aux dossiers',
			'home.selectAll' => 'Tout sélectionner',
			'home.pauseSelected' => 'Mettre en pause',
			'home.resumeSelected' => 'Reprendre',
			'home.deleteSelected' => 'Supprimer',
			'home.totalSaved' => 'Total économisé',
			'home.checkAll' => 'Tout vérifier',
			'home.tracked' => 'Suivis',
			'home.priceDrops' => 'Baisses',
			'home.lastCheck' => 'Dernière vérif.',
			'home.filterAll' => 'Tous',
			'home.filterActive' => 'Actifs',
			'home.filterPriceDropped' => 'En baisse',
			'home.filterTargetHit' => 'Objectif atteint',
			'home.filterErrors' => 'Erreurs',
			'home.filterPaused' => 'En pause',
			'home.trackProduct' => 'Suivre un produit',
			'home.trackFirstProduct' => 'Suivre un premier produit',
			'home.resetFilters' => 'Réinitialiser les filtres',
			'home.emptyTitle' => 'Votre liste est prête',
			'home.emptyBody' => 'Ajoutez un lien marchand et touchez le prix sur la page pour lancer le suivi privé sur votre appareil.',
			'home.noMatchTitle' => 'Aucun élément correspondant',
			'home.noMatchBody' => 'Essayez de changer de filtre ou d\'effacer la sélection.',
			'home.checking' => 'Vérification...',
			'trackSheet.title' => 'Suivre un produit',
			'trackSheet.subtitle' => 'Saisissez ou collez le lien d\'un produit pour charger la page et sélectionner son prix.',
			'trackSheet.urlLabel' => 'URL du produit',
			'trackSheet.pasteFromClipboard' => 'Coller du presse-papiers',
			'trackSheet.continueLabel' => 'Continuer',
			'trackSheet.clearUrl' => 'Effacer l\'URL',
			'trackSheet.invalidUrl' => 'Entrez une URL http:// ou https:// valide',
			'trackSheet.emptyClipboard' => 'Le presse-papiers ne contient aucun lien.',
			'settings.title' => 'Paramètres',
			'settings.appearance' => 'Apparence',
			'settings.theme' => 'Thème',
			'settings.themeSystem' => 'Système',
			'settings.themeLight' => 'Clair',
			'settings.themeDark' => 'Sombre',
			'settings.dynamicColors' => 'Couleurs dynamiques',
			'settings.dynamicColorsSubtitle' => 'Adapter aux couleurs du fond d\'écran',
			'settings.accentTone' => 'Couleur d\'accentuation',
			'settings.language' => 'Langue',
			'settings.displaySize' => 'Taille d\'affichage (DPI)',
			'settings.displaySizeSubtitle' => 'Redimensionner toute l\'interface',
			'settings.trackingNotifications' => 'Suivi et notifications',
			'settings.checkInterval' => 'Fréquence de vérification',
			'settings.defaultCurrency' => 'Devise par défaut',
			'settings.lastBackgroundSweep' => 'Dernier balayage en arrière-plan',
			'settings.noSweepYet' => 'Aucun balayage enregistré',
			'settings.headsUpPriceRises' => 'Alertes prioritaires de hausse',
			'settings.headsUpSubtitle' => 'Afficher les bannières prioritaires',
			'settings.desktopWebView' => 'Mode bureau par défaut',
			'settings.desktopWebViewSubtitle' => 'Utiliser l\'agent Chrome bureau',
			'settings.adBlocker' => 'Bloqueur de publicités',
			'settings.quietHours' => 'Heures calmes',
			'settings.organizationApp' => 'Organisation et application',
			'settings.manageTags' => 'Gérer les étiquettes',
			'settings.backupRestore' => 'Sauvegarde et restauration',
			'settings.recentlyDeleted' => 'Supprimés récemment',
			'settings.permissions' => 'Autorisations',
			'settings.aboutTrackUp' => 'À propos de TrackUp',
			'settings.autoCheckUpdates' => 'Vérifier automatiquement les mises à jour',
			'settings.autoCheckUpdatesSubtitle' => 'Consulter GitHub Releases à l\'ouverture de l\'app',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Couper toutes les alertes de ${start} à ${end}',
			'settings.quietHoursSheetDesc' => 'Couper toutes les notifications et alarmes haute priorité pendant cette plage horaire.',
			'settings.quietHoursStart' => 'Heure de début',
			'settings.quietHoursEnd' => 'Heure de fin',
			'settings.saveQuietHours' => 'Enregistrer les heures calmes',
			'settings.quietHoursAllowAlarms' => 'Autoriser les alarmes haute priorité',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Faire sonner les alarmes plein écran pendant les heures calmes',
			'permissions.title' => 'Autorisations',
			'permissions.refreshStatus' => 'Actualiser',
			'permissions.priceDropNotifications' => 'Notifications de baisse de prix',
			'permissions.priceDropNotificationsDesc' => 'Permet à TrackUp d\'afficher des alertes lorsque les prix baissent ou atteignent votre cible.',
			'permissions.enableNotifications' => 'Activer les notifications',
			'permissions.granted' => 'Accordée',
			'permissions.unrestrictedBackgroundChecks' => 'Vérifications en arrière-plan sans restriction',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Ouvre les paramètres de batterie Android pour passer TrackUp sur Sans restriction.',
			'permissions.openBatterySettings' => 'Ouvrir les paramètres batterie',
			'permissions.unrestricted' => 'Sans restriction',
			'permissions.lastBackgroundSweep' => 'Dernier balayage en arrière-plan',
			'permissions.openSystemSettings' => 'Ouvrir les paramètres système',
			'permissions.alarmsReminders' => 'Alarmes et rappels',
			'permissions.alarmsRemindersDesc' => 'Permet aux articles haute priorité de déclencher immédiatement une alarme (respecte les heures calmes).',
			'permissions.allowed' => 'Autorisé',
			'permissions.openAlarmSettings' => 'Ouvrir les paramètres d\'alarme',
			'permissions.fullScreenAlarms' => 'Alarmes plein écran',
			'permissions.fullScreenAlarmsDesc' => 'Permet aux alarmes haute priorité d\'apparaître en plein écran sur l\'écran verrouillé et au-dessus des autres applications.',
			'permissions.openFullScreenAlarmSettings' => 'Ouvrir les réglages plein écran',
			'about.title' => 'À propos de TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Un outil open source de suivi des prix fonctionnant à 100% sur votre appareil. Sans compte, sans pub ni collecte de données.',
			'about.builtBy' => 'Développé par Burhanuddin Bohra',
			'about.version' => 'Version',
			'about.diagnosticsDebug' => 'Diagnostics et débogage',
			'about.sourceCode' => 'Code source',
			'about.releasesUpdates' => 'Versions et mises à jour',
			'about.releasesSubtitle' => 'Voir les nouveaux APK sur GitHub Releases',
			'about.reportBug' => 'Signaler un bug ou suggérer',
			'about.reportBugSubtitle' => 'Ouvrir une issue sur GitHub',
			'about.license' => 'Licence',
			'about.licenseSubtitle' => 'Licence Apache 2.0',
			'about.openSourceLicenses' => 'Licences open source',
			'about.openSourceLicensesSubtitle' => 'Voir les mentions des paquets tiers',
			'about.openLinkError' => 'Impossible d\'ouvrir le lien dans le navigateur.',
			'about.checkForUpdates' => 'Rechercher des mises à jour',
			'about.checkingForUpdates' => 'Vérification de GitHub Releases...',
			'about.upToDate' => 'Vous utilisez déjà la dernière version.',
			'about.updateCheckFailed' => 'Impossible de vérifier les mises à jour pour le moment.',
			'productDetails.current' => 'Actuel',
			'productDetails.target' => 'Cible',
			'productDetails.notSet' => 'Non définie',
			'productDetails.lowest' => ({required Object range}) => 'Plus bas (${range})',
			'productDetails.highest' => ({required Object range}) => 'Plus haut (${range})',
			'productDetails.priceHistory' => 'Historique des prix',
			'productDetails.watchLog' => 'Journal de suivi',
			'productDetails.checkNow' => 'Vérifier',
			'productDetails.clearLog' => 'Vider le journal',
			'productDetails.watchLogCleared' => 'Journal de suivi vidé.',
			'update.title' => 'Mise à jour disponible',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Nouveautés',
			'update.noReleaseNotes' => 'Corrections de bogues et améliorations des performances.',
			'update.updateNow' => 'Mettre à jour',
			'update.downloadApk' => 'Télécharger l\'APK',
			'update.downloading' => ({required Object percent}) => 'Téléchargement de l\'APK... ${percent}%',
			'update.verifyingSha256' => 'Vérification de la somme SHA-256...',
			'update.startingInstaller' => 'Ouverture de l\'installateur Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Enregistré dans ${path}',
			'update.installPermissionNeeded' => 'Autorisez TrackUp à installer des mises à jour dans les paramètres Android, puis appuyez à nouveau sur Mettre à jour.',
			'update.openSettings' => 'Ouvrir les paramètres',
			'update.skipVersion' => 'Ignorer cette version',
			'update.viewOnGithub' => 'Voir sur GitHub',
			'update.cancelDownload' => 'Annuler',
			'update.downloadFailed' => ({required Object error}) => 'Échec de la mise à jour : ${error}',
			'alarm.title' => 'Alarme haute priorité',
			'alarm.subtitleDefault' => 'Déclencher une alerte d\'alarme (respecte les heures calmes)',
			'alarm.subtitlePrice' => 'Alarme lors d\'un changement de prix (respecte les heures calmes)',
			'alarm.subtitleVisual' => 'Alarme lors d\'un changement visuel important (respecte les heures calmes)',
			'alarm.badge' => 'Alarme',
			'alarm.permissionSnackBar' => 'Autorisez « Alarmes et rappels » pour TrackUp afin que les alarmes prioritaires sonnent de manière fiable.',
			'visual.pickPrice' => 'Choisir le prix',
			'visual.trackVisual' => 'Suivi visuel',
			'visual.badge' => 'Visuel',
			'visual.visualWatch' => 'Suivi visuel',
			'visual.fullView' => 'Vue complète',
			'visual.cropRegion' => 'Zone à recadrer',
			'visual.cropHint' => 'Faites glisser le cadre ou les coins pour définir la zone.',
			'visual.scrollHint' => 'Faites défiler vers la section souhaitée puis capturez.',
			'visual.capturing' => 'Capture...',
			'visual.captureAndTrack' => 'Capturer et suivre',
			'visual.captureFailed' => 'Impossible de prendre la capture. Réessayez.',
			'visual.confirmTitle' => 'Suivre les changements visuels',
			'visual.watchName' => 'Nom',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Seuil d\'alerte : ${percent}% de changement visuel',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Notifier si au moins ${percent}% de la zone capturée change.',
			'visual.thresholdLabel' => 'Seuil de changement visuel',
			'visual.updateBaseline' => 'Mettre à jour la référence',
			'visual.saveVisualWatch' => 'Enregistrer le suivi visuel',
			'visual.recaptureArea' => 'Recapturer la page / zone',
			'visual.recaptureShort' => 'Recapturer',
			'visual.baseline' => 'Référence',
			'visual.changedStatus' => ({required Object percent}) => 'Modifié · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Inchangé · ${percent}%',
			'visual.modeLabel' => 'Mode',
			'visual.lastDiffLabel' => 'Dernier écart',
			'visual.thresholdMetric' => 'Seuil',
			'visual.statusLabel' => 'Statut',
			'visual.statusChanged' => 'Modifié',
			'visual.statusUnchanged' => 'Inchangé',
			'visual.diffTab' => 'Diff visuelle',
			'visual.comparisonTitle' => 'Comparaison visuelle',
			'visual.viewOriginal' => 'Originale',
			'visual.viewLatest' => 'Actuel',
			'visual.viewBefore' => 'Avant',
			'visual.viewDiff' => 'Diff',
			'visual.noScreenshotYet' => 'Aucune capture enregistrée.',
			'visual.noVisualChangeYet' => 'Aucun changement visuel enregistré.',
			'visual.setAsBaseline' => 'Définir comme référence',
			'visual.baselineUpdated' => 'Capture de référence mise à jour.',
			'visual.logChanged' => 'Changement visuel détecté',
			'visual.logNoChangeSingle' => 'Aucun changement visuel',
			'visual.logNoChangeMany' => ({required Object count}) => 'Aucun changement visuel · ${count} vérifications',
			'visual.notifBadge' => 'VISUEL',
			'visual.notifDetail' => ({required Object percent}) => 'Changement visuel (+${percent}%)',
			_ => null,
		};
	}
}
