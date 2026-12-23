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
class TranslationsEl extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEl({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.el,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <el>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsEl _root = this; // ignore: unused_field

	@override 
	TranslationsEl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEl(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$el common = _Translations$common$el._(_root);
	@override late final _Translations$languagePicker$el languagePicker = _Translations$languagePicker$el._(_root);
	@override late final _Translations$onboarding$el onboarding = _Translations$onboarding$el._(_root);
	@override late final _Translations$home$el home = _Translations$home$el._(_root);
	@override late final _Translations$trackSheet$el trackSheet = _Translations$trackSheet$el._(_root);
	@override late final _Translations$settings$el settings = _Translations$settings$el._(_root);
	@override late final _Translations$permissions$el permissions = _Translations$permissions$el._(_root);
	@override late final _Translations$about$el about = _Translations$about$el._(_root);
	@override late final _Translations$productDetails$el productDetails = _Translations$productDetails$el._(_root);
	@override late final _Translations$update$el update = _Translations$update$el._(_root);
	@override late final _Translations$alarm$el alarm = _Translations$alarm$el._(_root);
	@override late final _Translations$visual$el visual = _Translations$visual$el._(_root);
}

// Path: common
class _Translations$common$el extends Translations$common$en {
	_Translations$common$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Ακύρωση';
	@override String get save => 'Αποθήκευση';
	@override String get continueLabel => 'Συνέχεια';
	@override String get close => 'Κλείσιμο';
	@override String get search => 'Αναζήτηση';
	@override String get clear => 'Εκκαθάριση';
	@override String get done => 'Τέλος';
	@override String get reset => 'Επαναφορά';
	@override String get paste => 'Επικόλληση';
}

// Path: languagePicker
class _Translations$languagePicker$el extends Translations$languagePicker$en {
	_Translations$languagePicker$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Επιλογή γλώσσας';
	@override String get searchHint => 'Αναζήτηση γλώσσας ή περιοχής...';
	@override String get defaultBadge => 'Προεπιλογή';
}

// Path: onboarding
class _Translations$onboarding$el extends Translations$onboarding$en {
	_Translations$onboarding$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Παράλειψη';
	@override String get next => 'Επόμενο';
	@override String get getStarted => 'Ξεκινήστε';
	@override String get languageTitle => 'Επιλέξτε γλώσσα';
	@override String get languageBody => 'Επιλέξτε την προτιμώμενη γλώσσα για το TrackUp. Τα Αγγλικά είναι η προεπιλογή και μπορείτε να την αλλάξετε στις Ρυθμίσεις.';
	@override String get chooseLanguage => 'Αλλαγή γλώσσας';
	@override String get privateTitle => 'Ιδιωτικότητα εκ σχεδιασμού';
	@override String get privateBody => 'Η εξαγωγή τιμών, ο εντοπισμός ανωμαλιών και το ιστορικό μένουν στη συσκευή σας — χωρίς λογαριασμούς ή διακομιστές.';
	@override String get pickerTitle => 'Πατήστε οποιαδήποτε τιμή';
	@override String get pickerBody => 'Περιηγηθείτε απευθείας στο TrackUp, κλείστε αυτόματα τα παράθυρα cookies και πατήστε την τιμή για παρακολούθηση.';
	@override String get chartsTitle => 'Έξυπνα γραφήματα & προστασία';
	@override String get chartsBody => 'Δείτε τάσεις 365 ημερών και στόχους, ενώ οι ύποπτες μειώσεις ελέγχονται αυτόματα πριν ειδοποιηθείτε.';
	@override String get alertsTitle => 'Άμεσες ειδοποιήσεις & ώρες ησυχίας';
	@override String get alertsBody => 'Ειδοποιηθείτε όταν πέφτει η τιμή, επιτυγχάνεται ο στόχος ή επιστρέφει σε απόθεμα — με ώρες ησυχίας.';
	@override String get openSourceTitle => '100% Ανοιχτού Κώδικα & Απεριόριστο';
	@override String get openSourceBody => 'Χωρίς συνδρομές, χωρίς διαφημίσεις και χωρίς όρια προϊόντων. Όλες οι λειτουργίες του TrackUp είναι δωρεάν.';
	@override String get notificationsTitle => 'Επιτρέψτε ειδοποιήσεις τιμών';
	@override String get notificationsBody => 'Ενεργοποιήστε τις ειδοποιήσεις ώστε το TrackUp να σας ενημερώνει αμέσως όταν πέσει μια τιμή.';
	@override String get allowNotifications => 'Επιτρέψτε ειδοποιήσεις';
	@override String get notificationsEnabled => 'Ειδοποιήσεις ενεργές';
	@override String get batteryTitle => 'Απεριόριστοι έλεγχοι παρασκηνίου';
	@override String get batteryBody => 'Ορίστε το TrackUp σε «Χωρίς περιορισμούς» στη βελτιστοποίηση μπαταρίας Android για αξιόπιστους ελέγχους.';
	@override String get openBatterySettings => 'Ρυθμίσεις μπαταρίας';
	@override String get batteryUnrestricted => 'Μπαταρία χωρίς περιορισμούς';
}

// Path: home
class _Translations$home$el extends Translations$home$en {
	_Translations$home$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Προβολή φακέλων';
	@override String get listView => 'Προβολή λίστας';
	@override String get sortWatchlist => 'Ταξινόμηση λίστας';
	@override String get notifications => 'Ειδοποιήσεις';
	@override String get settings => 'Ρυθμίσεις';
	@override String get search => 'Αναζήτηση';
	@override String get clearSelection => 'Καθαρισμός επιλογής';
	@override String get backToFolders => 'Πίσω στους φακέλους';
	@override String get selectAll => 'Επιλογή όλων';
	@override String get pauseSelected => 'Παύση επιλεγμένων';
	@override String get resumeSelected => 'Συνέχιση επιλεγμένων';
	@override String get deleteSelected => 'Διαγραφή επιλεγμένων';
	@override String get totalSaved => 'Συνολική εξοικονόμηση';
	@override String get checkAll => 'Έλεγχος όλων';
	@override String get tracked => 'Παρακολουθούνται';
	@override String get priceDrops => 'Μειώσεις τιμών';
	@override String get lastCheck => 'Τελ. έλεγχος';
	@override String get filterAll => 'Όλα';
	@override String get filterActive => 'Ενεργά';
	@override String get filterPriceDropped => 'Μειώθηκε';
	@override String get filterTargetHit => 'Στόχος επετεύχθη';
	@override String get filterErrors => 'Σφάλματα';
	@override String get filterPaused => 'Σε παύση';
	@override String get trackProduct => 'Παρακολούθηση προϊόντος';
	@override String get trackFirstProduct => 'Παρακολουθήστε το πρώτο προϊόν';
	@override String get resetFilters => 'Επαναφορά φίλτρων';
	@override String get emptyTitle => 'Η λίστα σας είναι έτοιμη';
	@override String get emptyBody => 'Προσθέστε έναν σύνδεσμο καταστήματος και πατήστε την τιμή στη σελίδα για ιδιωτική παρακολούθηση στη συσκευή.';
	@override String get noMatchTitle => 'Δεν βρέθηκαν αποτελέσματα';
	@override String get noMatchBody => 'Δοκιμάστε να αλλάξετε φίλτρα ή να καθαρίσετε την επιλογή.';
	@override String get checking => 'Έλεγχος...';
}

// Path: trackSheet
class _Translations$trackSheet$el extends Translations$trackSheet$en {
	_Translations$trackSheet$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Παρακολούθηση προϊόντος';
	@override String get subtitle => 'Εισαγάγετε ή επικολλήστε έναν σύνδεσμο προϊόντος για φόρτωση της σελίδας και επιλογή τιμής.';
	@override String get urlLabel => 'URL προϊόντος';
	@override String get pasteFromClipboard => 'Επικόλληση από πρόχειρο';
	@override String get continueLabel => 'Συνέχεια';
	@override String get clearUrl => 'Εκκαθάριση URL';
	@override String get invalidUrl => 'Εισαγάγετε έγκυρο URL http:// ή https://';
	@override String get emptyClipboard => 'Το πρόχειρο δεν περιέχει σύνδεσμο.';
}

// Path: settings
class _Translations$settings$el extends Translations$settings$en {
	_Translations$settings$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ρυθμίσεις';
	@override String get appearance => 'Εμφάνιση';
	@override String get theme => 'Θέμα';
	@override String get themeSystem => 'Σύστημα';
	@override String get themeLight => 'Φωτεινό';
	@override String get themeDark => 'Σκοτεινό';
	@override String get dynamicColors => 'Δυναμικά χρώματα';
	@override String get dynamicColorsSubtitle => 'Προσαρμογή στην παλέτα της ταπετσαρίας';
	@override String get accentTone => 'Χρώμα έμφασης';
	@override String get language => 'Γλώσσα';
	@override String get displaySize => 'Μέγεθος οθόνης (DPI)';
	@override String get displaySizeSubtitle => 'Αλλαγή κλίμακας όλης της διεπαφής';
	@override String get trackingNotifications => 'Παρακολούθηση & Ειδοποιήσεις';
	@override String get checkInterval => 'Συχνότητα ελέγχου';
	@override String get defaultCurrency => 'Προεπιλεγμένο νόμισμα';
	@override String get lastBackgroundSweep => 'Τελευταίος έλεγχος παρασκηνίου';
	@override String get noSweepYet => 'Δεν καταγράφηκε ακόμη έλεγχος παρασκηνίου';
	@override String get headsUpPriceRises => 'Ειδοποίηση για αυξήσεις τιμών';
	@override String get headsUpSubtitle => 'Εμφάνιση αναδυόμενων ειδοποιήσεων προτεραιότητας';
	@override String get desktopWebView => 'Προεπιλογή Desktop WebView';
	@override String get desktopWebViewSubtitle => 'Χρήση Chrome user-agent υπολογιστή';
	@override String get adBlocker => 'Αποκλεισμός διαφημίσεων';
	@override String get quietHours => 'Ώρες ησυχίας';
	@override String get organizationApp => 'Οργάνωση & Εφαρμογή';
	@override String get manageTags => 'Διαχείριση ετικετών';
	@override String get backupRestore => 'Αντίγραφο ασφαλείας & επαναφορά';
	@override String get recentlyDeleted => 'Πρόσφατα διαγραμμένα';
	@override String get permissions => 'Δικαιώματα';
	@override String get aboutTrackUp => 'Σχετικά με το TrackUp';
	@override String get autoCheckUpdates => 'Αυτόματος έλεγχος ενημερώσεων';
	@override String get autoCheckUpdatesSubtitle => 'Έλεγχος του GitHub Releases κατά το άνοιγμα της εφαρμογής';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Σίγαση όλων των ειδοποιήσεων από ${start} έως ${end}';
	@override String get quietHoursSheetDesc => 'Σίγαση όλων των ειδοποιήσεων και συναγερμών υψηλής προτεραιότητας σε αυτό το διάστημα.';
	@override String get quietHoursStart => 'Ώρα έναρξης';
	@override String get quietHoursEnd => 'Ώρα λήξης';
	@override String get saveQuietHours => 'Αποθήκευση ωρών ησυχίας';
	@override String get quietHoursAllowAlarms => 'Να επιτρέπονται συναγερμοί υψηλής προτεραιότητας';
	@override String get quietHoursAllowAlarmsSubtitle => 'Να ηχούν συναγερμοί πλήρους οθόνης κατά τις ώρες ησυχίας';
}

// Path: permissions
class _Translations$permissions$el extends Translations$permissions$en {
	_Translations$permissions$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Δικαιώματα';
	@override String get refreshStatus => 'Ανανέωση κατάστασης';
	@override String get priceDropNotifications => 'Ειδοποιήσεις μείωσης τιμής';
	@override String get priceDropNotificationsDesc => 'Επιτρέπει στο TrackUp να εμφανίζει ειδοποιήσεις όταν πέφτουν οι τιμές ή επιτυγχάνεται ο στόχος.';
	@override String get enableNotifications => 'Ενεργοποίηση ειδοποιήσεων';
	@override String get granted => 'Χορηγήθηκε';
	@override String get unrestrictedBackgroundChecks => 'Απεριόριστοι έλεγχοι παρασκηνίου';
	@override String get unrestrictedBackgroundChecksDesc => 'Ανοίγει τη βελτιστοποίηση μπαταρίας Android για να ορίσετε το TrackUp σε Χωρίς περιορισμούς.';
	@override String get openBatterySettings => 'Ρυθμίσεις μπαταρίας';
	@override String get unrestricted => 'Χωρίς περιορισμούς';
	@override String get lastBackgroundSweep => 'Τελευταίος έλεγχος παρασκηνίου';
	@override String get openSystemSettings => 'Ρυθμίσεις συστήματος';
	@override String get alarmsReminders => 'Ξυπνητήρια & Υπενθυμίσεις';
	@override String get alarmsRemindersDesc => 'Επιτρέπει σε στοιχεία υψηλής προτεραιότητας να ενεργοποιούν άμεσα συναγερμούς (σέβεται τις ώρες ησυχίας).';
	@override String get allowed => 'Επιτρέπεται';
	@override String get openAlarmSettings => 'Άνοιγμα ρυθμίσεων ξυπνητηριών';
	@override String get fullScreenAlarms => 'Ξυπνητήρια πλήρους οθόνης';
	@override String get fullScreenAlarmsDesc => 'Επιτρέπει την εμφάνιση ειδοποιήσεων υψηλής προτεραιότητας σε πλήρη οθόνη στην οθόνη κλειδώματος και πάνω από άλλες εφαρμογές.';
	@override String get openFullScreenAlarmSettings => 'Άνοιγμα ρυθμίσεων πλήρους οθόνης';
}

// Path: about
class _Translations$about$el extends Translations$about$en {
	_Translations$about$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Σχετικά με το TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Πλήρως ανοιχτού κώδικα, ιδιωτικός εντοπιστής τιμών που εκτελείται 100% στη συσκευή σας. Χωρίς λογαριασμούς, διαφημίσεις ή συλλογή δεδομένων.';
	@override String get builtBy => 'Δημιουργός: Burhanuddin Bohra';
	@override String get version => 'Έκδοση';
	@override String get diagnosticsDebug => 'Διαγνωστικά & εργαλεία αποσφαλμάτωσης';
	@override String get sourceCode => 'Πηγαίος κώδικας';
	@override String get releasesUpdates => 'Εκδόσεις & ενημερώσεις';
	@override String get releasesSubtitle => 'Δείτε νέα APK στο GitHub Releases';
	@override String get reportBug => 'Αναφορά σφάλματος ή πρόταση';
	@override String get reportBugSubtitle => 'Άνοιγμα issue στο GitHub';
	@override String get license => 'Άδεια';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'Άδειες ανοιχτού κώδικα';
	@override String get openSourceLicensesSubtitle => 'Προβολή ειδοποιήσεων πακέτων τρίτων';
	@override String get openLinkError => 'Αδυναμία ανοίγματος συνδέσμου στον browser.';
	@override String get checkForUpdates => 'Έλεγχος για ενημερώσεις';
	@override String get checkingForUpdates => 'Έλεγχος στο GitHub Releases...';
	@override String get upToDate => 'Χρησιμοποιείτε ήδη την πιο πρόσφατη έκδοση.';
	@override String get updateCheckFailed => 'Δεν ήταν δυνατός ο έλεγχος ενημερώσεων αυτή τη στιγμή.';
}

// Path: productDetails
class _Translations$productDetails$el extends Translations$productDetails$en {
	_Translations$productDetails$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get current => 'Τρέχουσα';
	@override String get target => 'Στόχος';
	@override String get notSet => 'Μη ορισμένος';
	@override String lowest({required Object range}) => 'Χαμηλότερη (${range})';
	@override String highest({required Object range}) => 'Υψηλότερη (${range})';
	@override String get priceHistory => 'Ιστορικό τιμών';
	@override String get watchLog => 'Αρχείο ελέγχων';
	@override String get checkNow => 'Έλεγχος τώρα';
	@override String get clearLog => 'Καθαρισμός';
	@override String get watchLogCleared => 'Το αρχείο ελέγχων καθαρίστηκε.';
}

// Path: update
class _Translations$update$el extends Translations$update$en {
	_Translations$update$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Διαθέσιμη ενημέρωση';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Τι νέο υπάρχει';
	@override String get noReleaseNotes => 'Διορθώσεις σφαλμάτων και βελτιώσεις απόδοσης.';
	@override String get updateNow => 'Ενημέρωση τώρα';
	@override String get downloadApk => 'Λήψη APK';
	@override String downloading({required Object percent}) => 'Λήψη APK... ${percent}%';
	@override String get verifyingSha256 => 'Επαλήθευση αθροίσματος ελέγχου SHA-256...';
	@override String get startingInstaller => 'Άνοιγμα προγράμματος εγκατάστασης Android...';
	@override String savedToDownloads({required Object path}) => 'Αποθηκεύτηκε στο ${path}';
	@override String get installPermissionNeeded => 'Επιτρέψτε στο TrackUp να εγκαθιστά ενημερώσεις στις ρυθμίσεις Android και πατήστε ξανά Ενημέρωση τώρα.';
	@override String get openSettings => 'Άνοιγμα ρυθμίσεων';
	@override String get skipVersion => 'Παράλειψη αυτής της έκδοσης';
	@override String get viewOnGithub => 'Προβολή στο GitHub';
	@override String get cancelDownload => 'Ακύρωση';
	@override String downloadFailed({required Object error}) => 'Η ενημέρωση απέτυχε: ${error}';
}

// Path: alarm
class _Translations$alarm$el extends Translations$alarm$en {
	_Translations$alarm$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Συναγερμός υψηλής προτεραιότητας';
	@override String get subtitleDefault => 'Ενεργοποίηση συναγερμού (σέβεται τις ώρες ησυχίας)';
	@override String get subtitlePrice => 'Συναγερμός σε αλλαγή τιμής (σέβεται τις ώρες ησυχίας)';
	@override String get subtitleVisual => 'Συναγερμός σε σημαντική οπτική αλλαγή (σέβεται τις ώρες ησυχίας)';
	@override String get badge => 'Συναγερμός';
	@override String get permissionSnackBar => 'Επιτρέψτε «Ξυπνητήρια και υπενθυμίσεις» για το TrackUp ώστε οι συναγερμοί να λειτουργούν αξιόπιστα.';
}

// Path: visual
class _Translations$visual$el extends Translations$visual$en {
	_Translations$visual$el._(TranslationsEl root) : this._root = root, super.internal(root);

	final TranslationsEl _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Επιλογή τιμής';
	@override String get trackVisual => 'Οπτική παρακολούθηση';
	@override String get badge => 'Οπτικό';
	@override String get visualWatch => 'Οπτική παρακολούθηση';
	@override String get fullView => 'Πλήρης προβολή';
	@override String get cropRegion => 'Περιοχή αποκοπής';
	@override String get cropHint => 'Σύρετε το πλαίσιο ή τις γωνίες για να ορίσετε την περιοχή.';
	@override String get scrollHint => 'Κυλήστε στο σημείο που θέλετε και καταγράψτε.';
	@override String get capturing => 'Καταγραφή...';
	@override String get captureAndTrack => 'Καταγραφή & παρακολούθηση';
	@override String get captureFailed => 'Δεν ήταν δυνατή η λήψη στιγμιότυπου. Δοκιμάστε ξανά.';
	@override String get confirmTitle => 'Παρακολούθηση οπτικών αλλαγών';
	@override String get watchName => 'Όνομα';
	@override String alertThresholdTitle({required Object percent}) => 'Όριο ειδοποίησης: ${percent}% οπτική αλλαγή';
	@override String alertThresholdSubtitle({required Object percent}) => 'Ειδοποίηση όταν αλλάξει τουλάχιστον το ${percent}% της περιοχής.';
	@override String get thresholdLabel => 'Όριο οπτικής αλλαγής';
	@override String get updateBaseline => 'Ενημέρωση βάσης';
	@override String get saveVisualWatch => 'Αποθήκευση παρακολούθησης';
	@override String get recaptureArea => 'Επαναλήψη λήψης σελίδας / περιοχής';
	@override String get recaptureShort => 'Νέα λήψη';
	@override String get baseline => 'Βάση';
	@override String changedStatus({required Object percent}) => 'Άλλαξε · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Καμία αλλαγή · ${percent}%';
	@override String get modeLabel => 'Λειτουργία';
	@override String get lastDiffLabel => 'Τελευταία διαφορά';
	@override String get thresholdMetric => 'Όριο';
	@override String get statusLabel => 'Κατάσταση';
	@override String get statusChanged => 'Άλλαξε';
	@override String get statusUnchanged => 'Αμετάβλητο';
	@override String get diffTab => 'Οπτική διαφορά';
	@override String get comparisonTitle => 'Οπτική σύγκριση';
	@override String get viewOriginal => 'Αρχική';
	@override String get viewLatest => 'Τελευταίο';
	@override String get viewBefore => 'Πριν';
	@override String get viewDiff => 'Διαφορά';
	@override String get noScreenshotYet => 'Δεν υπάρχει ακόμη στιγμιότυπο.';
	@override String get noVisualChangeYet => 'Δεν έχει καταγραφεί ακόμη οπτική αλλαγή.';
	@override String get setAsBaseline => 'Ορισμός ως βάση';
	@override String get baselineUpdated => 'Το στιγμιότυπο βάσης ενημερώθηκε.';
	@override String get logChanged => 'Εντοπίστηκε οπτική αλλαγή';
	@override String get logNoChangeSingle => 'Καμία οπτική αλλαγή';
	@override String logNoChangeMany({required Object count}) => 'Καμία οπτική αλλαγή · ${count} έλεγχοι';
	@override String get notifBadge => 'ΟΠΤΙΚΟ';
	@override String notifDetail({required Object percent}) => 'Οπτική αλλαγή (+${percent}%)';
}

/// The flat map containing all translations for locale <el>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEl {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Ακύρωση',
			'common.save' => 'Αποθήκευση',
			'common.continueLabel' => 'Συνέχεια',
			'common.close' => 'Κλείσιμο',
			'common.search' => 'Αναζήτηση',
			'common.clear' => 'Εκκαθάριση',
			'common.done' => 'Τέλος',
			'common.reset' => 'Επαναφορά',
			'common.paste' => 'Επικόλληση',
			'languagePicker.title' => 'Επιλογή γλώσσας',
			'languagePicker.searchHint' => 'Αναζήτηση γλώσσας ή περιοχής...',
			'languagePicker.defaultBadge' => 'Προεπιλογή',
			'onboarding.skip' => 'Παράλειψη',
			'onboarding.next' => 'Επόμενο',
			'onboarding.getStarted' => 'Ξεκινήστε',
			'onboarding.languageTitle' => 'Επιλέξτε γλώσσα',
			'onboarding.languageBody' => 'Επιλέξτε την προτιμώμενη γλώσσα για το TrackUp. Τα Αγγλικά είναι η προεπιλογή και μπορείτε να την αλλάξετε στις Ρυθμίσεις.',
			'onboarding.chooseLanguage' => 'Αλλαγή γλώσσας',
			'onboarding.privateTitle' => 'Ιδιωτικότητα εκ σχεδιασμού',
			'onboarding.privateBody' => 'Η εξαγωγή τιμών, ο εντοπισμός ανωμαλιών και το ιστορικό μένουν στη συσκευή σας — χωρίς λογαριασμούς ή διακομιστές.',
			'onboarding.pickerTitle' => 'Πατήστε οποιαδήποτε τιμή',
			'onboarding.pickerBody' => 'Περιηγηθείτε απευθείας στο TrackUp, κλείστε αυτόματα τα παράθυρα cookies και πατήστε την τιμή για παρακολούθηση.',
			'onboarding.chartsTitle' => 'Έξυπνα γραφήματα & προστασία',
			'onboarding.chartsBody' => 'Δείτε τάσεις 365 ημερών και στόχους, ενώ οι ύποπτες μειώσεις ελέγχονται αυτόματα πριν ειδοποιηθείτε.',
			'onboarding.alertsTitle' => 'Άμεσες ειδοποιήσεις & ώρες ησυχίας',
			'onboarding.alertsBody' => 'Ειδοποιηθείτε όταν πέφτει η τιμή, επιτυγχάνεται ο στόχος ή επιστρέφει σε απόθεμα — με ώρες ησυχίας.',
			'onboarding.openSourceTitle' => '100% Ανοιχτού Κώδικα & Απεριόριστο',
			'onboarding.openSourceBody' => 'Χωρίς συνδρομές, χωρίς διαφημίσεις και χωρίς όρια προϊόντων. Όλες οι λειτουργίες του TrackUp είναι δωρεάν.',
			'onboarding.notificationsTitle' => 'Επιτρέψτε ειδοποιήσεις τιμών',
			'onboarding.notificationsBody' => 'Ενεργοποιήστε τις ειδοποιήσεις ώστε το TrackUp να σας ενημερώνει αμέσως όταν πέσει μια τιμή.',
			'onboarding.allowNotifications' => 'Επιτρέψτε ειδοποιήσεις',
			'onboarding.notificationsEnabled' => 'Ειδοποιήσεις ενεργές',
			'onboarding.batteryTitle' => 'Απεριόριστοι έλεγχοι παρασκηνίου',
			'onboarding.batteryBody' => 'Ορίστε το TrackUp σε «Χωρίς περιορισμούς» στη βελτιστοποίηση μπαταρίας Android για αξιόπιστους ελέγχους.',
			'onboarding.openBatterySettings' => 'Ρυθμίσεις μπαταρίας',
			'onboarding.batteryUnrestricted' => 'Μπαταρία χωρίς περιορισμούς',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Προβολή φακέλων',
			'home.listView' => 'Προβολή λίστας',
			'home.sortWatchlist' => 'Ταξινόμηση λίστας',
			'home.notifications' => 'Ειδοποιήσεις',
			'home.settings' => 'Ρυθμίσεις',
			'home.search' => 'Αναζήτηση',
			'home.clearSelection' => 'Καθαρισμός επιλογής',
			'home.backToFolders' => 'Πίσω στους φακέλους',
			'home.selectAll' => 'Επιλογή όλων',
			'home.pauseSelected' => 'Παύση επιλεγμένων',
			'home.resumeSelected' => 'Συνέχιση επιλεγμένων',
			'home.deleteSelected' => 'Διαγραφή επιλεγμένων',
			'home.totalSaved' => 'Συνολική εξοικονόμηση',
			'home.checkAll' => 'Έλεγχος όλων',
			'home.tracked' => 'Παρακολουθούνται',
			'home.priceDrops' => 'Μειώσεις τιμών',
			'home.lastCheck' => 'Τελ. έλεγχος',
			'home.filterAll' => 'Όλα',
			'home.filterActive' => 'Ενεργά',
			'home.filterPriceDropped' => 'Μειώθηκε',
			'home.filterTargetHit' => 'Στόχος επετεύχθη',
			'home.filterErrors' => 'Σφάλματα',
			'home.filterPaused' => 'Σε παύση',
			'home.trackProduct' => 'Παρακολούθηση προϊόντος',
			'home.trackFirstProduct' => 'Παρακολουθήστε το πρώτο προϊόν',
			'home.resetFilters' => 'Επαναφορά φίλτρων',
			'home.emptyTitle' => 'Η λίστα σας είναι έτοιμη',
			'home.emptyBody' => 'Προσθέστε έναν σύνδεσμο καταστήματος και πατήστε την τιμή στη σελίδα για ιδιωτική παρακολούθηση στη συσκευή.',
			'home.noMatchTitle' => 'Δεν βρέθηκαν αποτελέσματα',
			'home.noMatchBody' => 'Δοκιμάστε να αλλάξετε φίλτρα ή να καθαρίσετε την επιλογή.',
			'home.checking' => 'Έλεγχος...',
			'trackSheet.title' => 'Παρακολούθηση προϊόντος',
			'trackSheet.subtitle' => 'Εισαγάγετε ή επικολλήστε έναν σύνδεσμο προϊόντος για φόρτωση της σελίδας και επιλογή τιμής.',
			'trackSheet.urlLabel' => 'URL προϊόντος',
			'trackSheet.pasteFromClipboard' => 'Επικόλληση από πρόχειρο',
			'trackSheet.continueLabel' => 'Συνέχεια',
			'trackSheet.clearUrl' => 'Εκκαθάριση URL',
			'trackSheet.invalidUrl' => 'Εισαγάγετε έγκυρο URL http:// ή https://',
			'trackSheet.emptyClipboard' => 'Το πρόχειρο δεν περιέχει σύνδεσμο.',
			'settings.title' => 'Ρυθμίσεις',
			'settings.appearance' => 'Εμφάνιση',
			'settings.theme' => 'Θέμα',
			'settings.themeSystem' => 'Σύστημα',
			'settings.themeLight' => 'Φωτεινό',
			'settings.themeDark' => 'Σκοτεινό',
			'settings.dynamicColors' => 'Δυναμικά χρώματα',
			'settings.dynamicColorsSubtitle' => 'Προσαρμογή στην παλέτα της ταπετσαρίας',
			'settings.accentTone' => 'Χρώμα έμφασης',
			'settings.language' => 'Γλώσσα',
			'settings.displaySize' => 'Μέγεθος οθόνης (DPI)',
			'settings.displaySizeSubtitle' => 'Αλλαγή κλίμακας όλης της διεπαφής',
			'settings.trackingNotifications' => 'Παρακολούθηση & Ειδοποιήσεις',
			'settings.checkInterval' => 'Συχνότητα ελέγχου',
			'settings.defaultCurrency' => 'Προεπιλεγμένο νόμισμα',
			'settings.lastBackgroundSweep' => 'Τελευταίος έλεγχος παρασκηνίου',
			'settings.noSweepYet' => 'Δεν καταγράφηκε ακόμη έλεγχος παρασκηνίου',
			'settings.headsUpPriceRises' => 'Ειδοποίηση για αυξήσεις τιμών',
			'settings.headsUpSubtitle' => 'Εμφάνιση αναδυόμενων ειδοποιήσεων προτεραιότητας',
			'settings.desktopWebView' => 'Προεπιλογή Desktop WebView',
			'settings.desktopWebViewSubtitle' => 'Χρήση Chrome user-agent υπολογιστή',
			'settings.adBlocker' => 'Αποκλεισμός διαφημίσεων',
			'settings.quietHours' => 'Ώρες ησυχίας',
			'settings.organizationApp' => 'Οργάνωση & Εφαρμογή',
			'settings.manageTags' => 'Διαχείριση ετικετών',
			'settings.backupRestore' => 'Αντίγραφο ασφαλείας & επαναφορά',
			'settings.recentlyDeleted' => 'Πρόσφατα διαγραμμένα',
			'settings.permissions' => 'Δικαιώματα',
			'settings.aboutTrackUp' => 'Σχετικά με το TrackUp',
			'settings.autoCheckUpdates' => 'Αυτόματος έλεγχος ενημερώσεων',
			'settings.autoCheckUpdatesSubtitle' => 'Έλεγχος του GitHub Releases κατά το άνοιγμα της εφαρμογής',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Σίγαση όλων των ειδοποιήσεων από ${start} έως ${end}',
			'settings.quietHoursSheetDesc' => 'Σίγαση όλων των ειδοποιήσεων και συναγερμών υψηλής προτεραιότητας σε αυτό το διάστημα.',
			'settings.quietHoursStart' => 'Ώρα έναρξης',
			'settings.quietHoursEnd' => 'Ώρα λήξης',
			'settings.saveQuietHours' => 'Αποθήκευση ωρών ησυχίας',
			'settings.quietHoursAllowAlarms' => 'Να επιτρέπονται συναγερμοί υψηλής προτεραιότητας',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Να ηχούν συναγερμοί πλήρους οθόνης κατά τις ώρες ησυχίας',
			'permissions.title' => 'Δικαιώματα',
			'permissions.refreshStatus' => 'Ανανέωση κατάστασης',
			'permissions.priceDropNotifications' => 'Ειδοποιήσεις μείωσης τιμής',
			'permissions.priceDropNotificationsDesc' => 'Επιτρέπει στο TrackUp να εμφανίζει ειδοποιήσεις όταν πέφτουν οι τιμές ή επιτυγχάνεται ο στόχος.',
			'permissions.enableNotifications' => 'Ενεργοποίηση ειδοποιήσεων',
			'permissions.granted' => 'Χορηγήθηκε',
			'permissions.unrestrictedBackgroundChecks' => 'Απεριόριστοι έλεγχοι παρασκηνίου',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Ανοίγει τη βελτιστοποίηση μπαταρίας Android για να ορίσετε το TrackUp σε Χωρίς περιορισμούς.',
			'permissions.openBatterySettings' => 'Ρυθμίσεις μπαταρίας',
			'permissions.unrestricted' => 'Χωρίς περιορισμούς',
			'permissions.lastBackgroundSweep' => 'Τελευταίος έλεγχος παρασκηνίου',
			'permissions.openSystemSettings' => 'Ρυθμίσεις συστήματος',
			'permissions.alarmsReminders' => 'Ξυπνητήρια & Υπενθυμίσεις',
			'permissions.alarmsRemindersDesc' => 'Επιτρέπει σε στοιχεία υψηλής προτεραιότητας να ενεργοποιούν άμεσα συναγερμούς (σέβεται τις ώρες ησυχίας).',
			'permissions.allowed' => 'Επιτρέπεται',
			'permissions.openAlarmSettings' => 'Άνοιγμα ρυθμίσεων ξυπνητηριών',
			'permissions.fullScreenAlarms' => 'Ξυπνητήρια πλήρους οθόνης',
			'permissions.fullScreenAlarmsDesc' => 'Επιτρέπει την εμφάνιση ειδοποιήσεων υψηλής προτεραιότητας σε πλήρη οθόνη στην οθόνη κλειδώματος και πάνω από άλλες εφαρμογές.',
			'permissions.openFullScreenAlarmSettings' => 'Άνοιγμα ρυθμίσεων πλήρους οθόνης',
			'about.title' => 'Σχετικά με το TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Πλήρως ανοιχτού κώδικα, ιδιωτικός εντοπιστής τιμών που εκτελείται 100% στη συσκευή σας. Χωρίς λογαριασμούς, διαφημίσεις ή συλλογή δεδομένων.',
			'about.builtBy' => 'Δημιουργός: Burhanuddin Bohra',
			'about.version' => 'Έκδοση',
			'about.diagnosticsDebug' => 'Διαγνωστικά & εργαλεία αποσφαλμάτωσης',
			'about.sourceCode' => 'Πηγαίος κώδικας',
			'about.releasesUpdates' => 'Εκδόσεις & ενημερώσεις',
			'about.releasesSubtitle' => 'Δείτε νέα APK στο GitHub Releases',
			'about.reportBug' => 'Αναφορά σφάλματος ή πρόταση',
			'about.reportBugSubtitle' => 'Άνοιγμα issue στο GitHub',
			'about.license' => 'Άδεια',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'Άδειες ανοιχτού κώδικα',
			'about.openSourceLicensesSubtitle' => 'Προβολή ειδοποιήσεων πακέτων τρίτων',
			'about.openLinkError' => 'Αδυναμία ανοίγματος συνδέσμου στον browser.',
			'about.checkForUpdates' => 'Έλεγχος για ενημερώσεις',
			'about.checkingForUpdates' => 'Έλεγχος στο GitHub Releases...',
			'about.upToDate' => 'Χρησιμοποιείτε ήδη την πιο πρόσφατη έκδοση.',
			'about.updateCheckFailed' => 'Δεν ήταν δυνατός ο έλεγχος ενημερώσεων αυτή τη στιγμή.',
			'productDetails.current' => 'Τρέχουσα',
			'productDetails.target' => 'Στόχος',
			'productDetails.notSet' => 'Μη ορισμένος',
			'productDetails.lowest' => ({required Object range}) => 'Χαμηλότερη (${range})',
			'productDetails.highest' => ({required Object range}) => 'Υψηλότερη (${range})',
			'productDetails.priceHistory' => 'Ιστορικό τιμών',
			'productDetails.watchLog' => 'Αρχείο ελέγχων',
			'productDetails.checkNow' => 'Έλεγχος τώρα',
			'productDetails.clearLog' => 'Καθαρισμός',
			'productDetails.watchLogCleared' => 'Το αρχείο ελέγχων καθαρίστηκε.',
			'update.title' => 'Διαθέσιμη ενημέρωση',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Τι νέο υπάρχει',
			'update.noReleaseNotes' => 'Διορθώσεις σφαλμάτων και βελτιώσεις απόδοσης.',
			'update.updateNow' => 'Ενημέρωση τώρα',
			'update.downloadApk' => 'Λήψη APK',
			'update.downloading' => ({required Object percent}) => 'Λήψη APK... ${percent}%',
			'update.verifyingSha256' => 'Επαλήθευση αθροίσματος ελέγχου SHA-256...',
			'update.startingInstaller' => 'Άνοιγμα προγράμματος εγκατάστασης Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Αποθηκεύτηκε στο ${path}',
			'update.installPermissionNeeded' => 'Επιτρέψτε στο TrackUp να εγκαθιστά ενημερώσεις στις ρυθμίσεις Android και πατήστε ξανά Ενημέρωση τώρα.',
			'update.openSettings' => 'Άνοιγμα ρυθμίσεων',
			'update.skipVersion' => 'Παράλειψη αυτής της έκδοσης',
			'update.viewOnGithub' => 'Προβολή στο GitHub',
			'update.cancelDownload' => 'Ακύρωση',
			'update.downloadFailed' => ({required Object error}) => 'Η ενημέρωση απέτυχε: ${error}',
			'alarm.title' => 'Συναγερμός υψηλής προτεραιότητας',
			'alarm.subtitleDefault' => 'Ενεργοποίηση συναγερμού (σέβεται τις ώρες ησυχίας)',
			'alarm.subtitlePrice' => 'Συναγερμός σε αλλαγή τιμής (σέβεται τις ώρες ησυχίας)',
			'alarm.subtitleVisual' => 'Συναγερμός σε σημαντική οπτική αλλαγή (σέβεται τις ώρες ησυχίας)',
			'alarm.badge' => 'Συναγερμός',
			'alarm.permissionSnackBar' => 'Επιτρέψτε «Ξυπνητήρια και υπενθυμίσεις» για το TrackUp ώστε οι συναγερμοί να λειτουργούν αξιόπιστα.',
			'visual.pickPrice' => 'Επιλογή τιμής',
			'visual.trackVisual' => 'Οπτική παρακολούθηση',
			'visual.badge' => 'Οπτικό',
			'visual.visualWatch' => 'Οπτική παρακολούθηση',
			'visual.fullView' => 'Πλήρης προβολή',
			'visual.cropRegion' => 'Περιοχή αποκοπής',
			'visual.cropHint' => 'Σύρετε το πλαίσιο ή τις γωνίες για να ορίσετε την περιοχή.',
			'visual.scrollHint' => 'Κυλήστε στο σημείο που θέλετε και καταγράψτε.',
			'visual.capturing' => 'Καταγραφή...',
			'visual.captureAndTrack' => 'Καταγραφή & παρακολούθηση',
			'visual.captureFailed' => 'Δεν ήταν δυνατή η λήψη στιγμιότυπου. Δοκιμάστε ξανά.',
			'visual.confirmTitle' => 'Παρακολούθηση οπτικών αλλαγών',
			'visual.watchName' => 'Όνομα',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Όριο ειδοποίησης: ${percent}% οπτική αλλαγή',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Ειδοποίηση όταν αλλάξει τουλάχιστον το ${percent}% της περιοχής.',
			'visual.thresholdLabel' => 'Όριο οπτικής αλλαγής',
			'visual.updateBaseline' => 'Ενημέρωση βάσης',
			'visual.saveVisualWatch' => 'Αποθήκευση παρακολούθησης',
			'visual.recaptureArea' => 'Επαναλήψη λήψης σελίδας / περιοχής',
			'visual.recaptureShort' => 'Νέα λήψη',
			'visual.baseline' => 'Βάση',
			'visual.changedStatus' => ({required Object percent}) => 'Άλλαξε · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Καμία αλλαγή · ${percent}%',
			'visual.modeLabel' => 'Λειτουργία',
			'visual.lastDiffLabel' => 'Τελευταία διαφορά',
			'visual.thresholdMetric' => 'Όριο',
			'visual.statusLabel' => 'Κατάσταση',
			'visual.statusChanged' => 'Άλλαξε',
			'visual.statusUnchanged' => 'Αμετάβλητο',
			'visual.diffTab' => 'Οπτική διαφορά',
			'visual.comparisonTitle' => 'Οπτική σύγκριση',
			'visual.viewOriginal' => 'Αρχική',
			'visual.viewLatest' => 'Τελευταίο',
			'visual.viewBefore' => 'Πριν',
			'visual.viewDiff' => 'Διαφορά',
			'visual.noScreenshotYet' => 'Δεν υπάρχει ακόμη στιγμιότυπο.',
			'visual.noVisualChangeYet' => 'Δεν έχει καταγραφεί ακόμη οπτική αλλαγή.',
			'visual.setAsBaseline' => 'Ορισμός ως βάση',
			'visual.baselineUpdated' => 'Το στιγμιότυπο βάσης ενημερώθηκε.',
			'visual.logChanged' => 'Εντοπίστηκε οπτική αλλαγή',
			'visual.logNoChangeSingle' => 'Καμία οπτική αλλαγή',
			'visual.logNoChangeMany' => ({required Object count}) => 'Καμία οπτική αλλαγή · ${count} έλεγχοι',
			'visual.notifBadge' => 'ΟΠΤΙΚΟ',
			'visual.notifDetail' => ({required Object percent}) => 'Οπτική αλλαγή (+${percent}%)',
			_ => null,
		};
	}
}
