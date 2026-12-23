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
class TranslationsPl extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPl({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pl,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pl>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsPl _root = this; // ignore: unused_field

	@override 
	TranslationsPl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPl(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$pl common = _Translations$common$pl._(_root);
	@override late final _Translations$languagePicker$pl languagePicker = _Translations$languagePicker$pl._(_root);
	@override late final _Translations$onboarding$pl onboarding = _Translations$onboarding$pl._(_root);
	@override late final _Translations$home$pl home = _Translations$home$pl._(_root);
	@override late final _Translations$trackSheet$pl trackSheet = _Translations$trackSheet$pl._(_root);
	@override late final _Translations$settings$pl settings = _Translations$settings$pl._(_root);
	@override late final _Translations$permissions$pl permissions = _Translations$permissions$pl._(_root);
	@override late final _Translations$about$pl about = _Translations$about$pl._(_root);
	@override late final _Translations$productDetails$pl productDetails = _Translations$productDetails$pl._(_root);
	@override late final _Translations$update$pl update = _Translations$update$pl._(_root);
	@override late final _Translations$alarm$pl alarm = _Translations$alarm$pl._(_root);
	@override late final _Translations$visual$pl visual = _Translations$visual$pl._(_root);
}

// Path: common
class _Translations$common$pl extends Translations$common$en {
	_Translations$common$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Anuluj';
	@override String get save => 'Zapisz';
	@override String get continueLabel => 'Kontynuuj';
	@override String get close => 'Zamknij';
	@override String get search => 'Szukaj';
	@override String get clear => 'Wyczyść';
	@override String get done => 'Gotowe';
	@override String get reset => 'Resetuj';
	@override String get paste => 'Wklej';
}

// Path: languagePicker
class _Translations$languagePicker$pl extends Translations$languagePicker$en {
	_Translations$languagePicker$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wybierz język';
	@override String get searchHint => 'Szukaj języka lub regionu...';
	@override String get defaultBadge => 'Domyślny';
}

// Path: onboarding
class _Translations$onboarding$pl extends Translations$onboarding$en {
	_Translations$onboarding$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Pomiń';
	@override String get next => 'Dalej';
	@override String get getStarted => 'Rozpocznij';
	@override String get languageTitle => 'Wybierz język';
	@override String get languageBody => 'Wybierz preferowany język dla TrackUp. Domyślnie ustawiony jest angielski — możesz go zmienić w dowolnym momencie w Ustawieniach.';
	@override String get chooseLanguage => 'Zmień język';
	@override String get privateTitle => 'Prywatność w standardzie';
	@override String get privateBody => 'Pobieranie cen, wykrywanie anomalii i historia zostają wyłącznie na Twoim urządzeniu — bez kont i zewnętrznych serwerów.';
	@override String get pickerTitle => 'Dotknij dowolnej ceny w sklepie';
	@override String get pickerBody => 'Przeglądaj sklepy bezpośrednio w TrackUp, automatycznie zamykaj komunikaty o cookies i dotknij ceny, by ją śledzić.';
	@override String get chartsTitle => 'Inteligentne wykresy i ochrona';
	@override String get chartsBody => 'Przeglądaj trendy z 365 dni i ustawiaj ceny docelowe, a podejrzane spadki są weryfikowane przed powiadomieniem.';
	@override String get alertsTitle => 'Natychmiastowe alerty i cisza nocna';
	@override String get alertsBody => 'Otrzymuj powiadomienia o obniżkach, osiągnięciu celu i powrocie do sprzedaży — z godzinami ciszy i kartami okazji.';
	@override String get openSourceTitle => '100% Open Source i bez limitów';
	@override String get openSourceBody => 'Bez subskrypcji, bez płatnych ścian, bez reklam i bez limitów produktów. Wszystkie funkcje są darmowe.';
	@override String get notificationsTitle => 'Zezwól na alerty cenowe';
	@override String get notificationsBody => 'Włącz powiadomienia, aby TrackUp mógł informować Cię od razu po spadku ceny lub osiągnięciu celu.';
	@override String get allowNotifications => 'Zezwól na powiadomienia';
	@override String get notificationsEnabled => 'Powiadomienia włączone';
	@override String get batteryTitle => 'Sprawdzanie w tle bez ograniczeń';
	@override String get batteryBody => 'Ustaw TrackUp jako Bez ograniczeń w optymalizacji baterii Androida, aby zaplanowane sprawdzenia działały niezawodnie.';
	@override String get openBatterySettings => 'Otwórz ustawienia baterii';
	@override String get batteryUnrestricted => 'Bateria bez ograniczeń';
}

// Path: home
class _Translations$home$pl extends Translations$home$en {
	_Translations$home$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Widok folderów';
	@override String get listView => 'Widok listy';
	@override String get sortWatchlist => 'Sortuj listę';
	@override String get notifications => 'Powiadomienia';
	@override String get settings => 'Ustawienia';
	@override String get search => 'Szukaj';
	@override String get clearSelection => 'Wyczyść zaznaczenie';
	@override String get backToFolders => 'Powrót do folderów';
	@override String get selectAll => 'Zaznacz wszystko';
	@override String get pauseSelected => 'Wstrzymaj wybrane';
	@override String get resumeSelected => 'Wznów wybrane';
	@override String get deleteSelected => 'Usuń wybrane';
	@override String get totalSaved => 'Zaoszczędzono';
	@override String get checkAll => 'Sprawdź wszystko';
	@override String get tracked => 'Śledzone';
	@override String get priceDrops => 'Obniżki';
	@override String get lastCheck => 'Ostatnie spr.';
	@override String get filterAll => 'Wszystkie';
	@override String get filterActive => 'Aktywne';
	@override String get filterPriceDropped => 'Obniżka';
	@override String get filterTargetHit => 'Cel osiągnięty';
	@override String get filterErrors => 'Błędy';
	@override String get filterPaused => 'Wstrzymane';
	@override String get trackProduct => 'Śledź produkt';
	@override String get trackFirstProduct => 'Śledź pierwszy produkt';
	@override String get resetFilters => 'Resetuj filtry';
	@override String get emptyTitle => 'Twoja lista jest gotowa';
	@override String get emptyBody => 'Dodaj link ze sklepu i dotknij ceny na stronie, aby rozpocząć prywatne śledzenie na urządzeniu.';
	@override String get noMatchTitle => 'Brak pasujących pozycji';
	@override String get noMatchBody => 'Spróbuj zmienić filtry lub wyczyścić zaznaczenie.';
	@override String get checking => 'Sprawdzanie...';
}

// Path: trackSheet
class _Translations$trackSheet$pl extends Translations$trackSheet$en {
	_Translations$trackSheet$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Śledź produkt';
	@override String get subtitle => 'Wpisz lub wklej link do produktu, aby otworzyć stronę i wskazać cenę.';
	@override String get urlLabel => 'URL produktu';
	@override String get pasteFromClipboard => 'Wklej ze schowka';
	@override String get continueLabel => 'Kontynuuj';
	@override String get clearUrl => 'Wyczyść URL';
	@override String get invalidUrl => 'Wpisz poprawny adres http:// lub https://';
	@override String get emptyClipboard => 'Schowek nie zawiera linku.';
}

// Path: settings
class _Translations$settings$pl extends Translations$settings$en {
	_Translations$settings$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ustawienia';
	@override String get appearance => 'Wygląd';
	@override String get theme => 'Motyw';
	@override String get themeSystem => 'Systemowy';
	@override String get themeLight => 'Jasny';
	@override String get themeDark => 'Ciemny';
	@override String get dynamicColors => 'Kolory dynamiczne';
	@override String get dynamicColorsSubtitle => 'Dopasuj paletę tapety, jeśli obsługiwane';
	@override String get accentTone => 'Kolor akcentu';
	@override String get language => 'Język';
	@override String get displaySize => 'Rozmiar wyświetlania (DPI)';
	@override String get displaySizeSubtitle => 'Przeskaluj cały interfejs aplikacji';
	@override String get trackingNotifications => 'Śledzenie i powiadomienia';
	@override String get checkInterval => 'Częstotliwość sprawdzeń';
	@override String get defaultCurrency => 'Domyślna waluta';
	@override String get lastBackgroundSweep => 'Ostatnie sprawdzenie w tle';
	@override String get noSweepYet => 'Brak zapisanych sprawdzeń w tle';
	@override String get headsUpPriceRises => 'Wyskakujące alerty wzrostu ceny';
	@override String get headsUpSubtitle => 'Pokazuj priorytetowe banery';
	@override String get desktopWebView => 'Domyślny widok desktopowy';
	@override String get desktopWebViewSubtitle => 'Używaj Chrome User-Agent dla komputerów';
	@override String get adBlocker => 'Bloker reklam';
	@override String get quietHours => 'Godziny ciszy';
	@override String get organizationApp => 'Organizacja i aplikacja';
	@override String get manageTags => 'Zarządzaj tagami';
	@override String get backupRestore => 'Kopia zapasowa i przywracanie';
	@override String get recentlyDeleted => 'Ostatnio usunięte';
	@override String get permissions => 'Uprawnienia';
	@override String get aboutTrackUp => 'O TrackUp';
	@override String get autoCheckUpdates => 'Automatycznie sprawdzaj aktualizacje';
	@override String get autoCheckUpdatesSubtitle => 'Sprawdzaj GitHub Releases przy otwarciu aplikacji';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Wycisz wszystkie alerty od ${start} do ${end}';
	@override String get quietHoursSheetDesc => 'Wycisz wszystkie powiadomienia i alarmy o wysokim priorytecie w tym przedziale.';
	@override String get quietHoursStart => 'Godzina rozpoczęcia';
	@override String get quietHoursEnd => 'Godzina zakończenia';
	@override String get saveQuietHours => 'Zapisz godziny ciszy';
	@override String get quietHoursAllowAlarms => 'Zezwalaj na alarmy o wysokim priorytecie';
	@override String get quietHoursAllowAlarmsSubtitle => 'Odtwarzaj pełnoekranowe alarmy również w godzinach ciszy';
}

// Path: permissions
class _Translations$permissions$pl extends Translations$permissions$en {
	_Translations$permissions$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Uprawnienia';
	@override String get refreshStatus => 'Odśwież status';
	@override String get priceDropNotifications => 'Powiadomienia o spadku ceny';
	@override String get priceDropNotificationsDesc => 'Pozwala TrackUp wyświetlać banery przy obniżce ceny lub osiągnięciu celu.';
	@override String get enableNotifications => 'Włącz powiadomienia';
	@override String get granted => 'Przyznane';
	@override String get unrestrictedBackgroundChecks => 'Sprawdzanie w tle bez ograniczeń';
	@override String get unrestrictedBackgroundChecksDesc => 'Otwiera optymalizację baterii Androida, aby ustawić TrackUp jako Bez ograniczeń.';
	@override String get openBatterySettings => 'Otwórz ustawienia baterii';
	@override String get unrestricted => 'Bez ograniczeń';
	@override String get lastBackgroundSweep => 'Ostatnie sprawdzenie w tle';
	@override String get openSystemSettings => 'Otwórz ustawienia systemu';
	@override String get alarmsReminders => 'Alarmy i przypomnienia';
	@override String get alarmsRemindersDesc => 'Pozwala elementom o wysokim priorytecie uruchamiać alarmy (respektuje godziny ciszy).';
	@override String get allowed => 'Dozwolone';
	@override String get openAlarmSettings => 'Otwórz ustawienia alarmów';
	@override String get fullScreenAlarms => 'Alarmy pełnoekranowe';
	@override String get fullScreenAlarmsDesc => 'Pozwala wyświetlać alarmy o wysokim priorytecie na pełnym ekranie blokady i nad innymi aplikacjami.';
	@override String get openFullScreenAlarmSettings => 'Otwórz ustawienia pełnego ekranu';
}

// Path: about
class _Translations$about$pl extends Translations$about$en {
	_Translations$about$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'O TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'W pełni otwartoźródłowy, prywatny tracker cen działający w 100% na Twoim urządzeniu. Bez kont, reklam i zbierania danych.';
	@override String get builtBy => 'Autor: Burhanuddin Bohra';
	@override String get version => 'Wersja';
	@override String get diagnosticsDebug => 'Diagnostyka i narzędzia debugowania';
	@override String get sourceCode => 'Kod źródłowy';
	@override String get releasesUpdates => 'Wydania i aktualizacje';
	@override String get releasesSubtitle => 'Sprawdź nowe pliki APK na GitHub Releases';
	@override String get reportBug => 'Zgłoś błąd lub zaproponuj funkcję';
	@override String get reportBugSubtitle => 'Otwórz zgłoszenie na GitHub';
	@override String get license => 'Licencja';
	@override String get licenseSubtitle => 'Licencja Apache 2.0';
	@override String get openSourceLicenses => 'Licencje open-source';
	@override String get openSourceLicensesSubtitle => 'Zobacz informacje o bibliotekach';
	@override String get openLinkError => 'Nie można otworzyć linku w przeglądarce.';
	@override String get checkForUpdates => 'Sprawdź aktualizacje';
	@override String get checkingForUpdates => 'Sprawdzanie GitHub Releases...';
	@override String get upToDate => 'Korzystasz już z najnowszej wersji.';
	@override String get updateCheckFailed => 'Nie udało się teraz sprawdzić aktualizacji.';
}

// Path: productDetails
class _Translations$productDetails$pl extends Translations$productDetails$en {
	_Translations$productDetails$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get current => 'Obecna';
	@override String get target => 'Cel';
	@override String get notSet => 'Nie ustawiono';
	@override String lowest({required Object range}) => 'Najniższa (${range})';
	@override String highest({required Object range}) => 'Najwyższa (${range})';
	@override String get priceHistory => 'Historia cen';
	@override String get watchLog => 'Dziennik sprawdzeń';
	@override String get checkNow => 'Sprawdź teraz';
	@override String get clearLog => 'Wyczyść dziennik';
	@override String get watchLogCleared => 'Dziennik sprawdzeń wyczyszczony.';
}

// Path: update
class _Translations$update$pl extends Translations$update$en {
	_Translations$update$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dostępna aktualizacja';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Co nowego';
	@override String get noReleaseNotes => 'Poprawki błędów i usprawnienia wydajności.';
	@override String get updateNow => 'Aktualizuj teraz';
	@override String get downloadApk => 'Pobierz APK';
	@override String downloading({required Object percent}) => 'Pobieranie APK... ${percent}%';
	@override String get verifyingSha256 => 'Weryfikacja sumy kontrolnej SHA-256...';
	@override String get startingInstaller => 'Otwieranie instalatora Androida...';
	@override String savedToDownloads({required Object path}) => 'Zapisano w ${path}';
	@override String get installPermissionNeeded => 'Zezwól TrackUp na instalowanie aktualizacji w ustawieniach Androida, a następnie stuknij ponownie Aktualizuj teraz.';
	@override String get openSettings => 'Otwórz ustawienia';
	@override String get skipVersion => 'Pomiń tę wersję';
	@override String get viewOnGithub => 'Zobacz na GitHubie';
	@override String get cancelDownload => 'Anuluj';
	@override String downloadFailed({required Object error}) => 'Aktualizacja nie powiodła się: ${error}';
}

// Path: alarm
class _Translations$alarm$pl extends Translations$alarm$en {
	_Translations$alarm$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alarm wysokiego priorytetu';
	@override String get subtitleDefault => 'Uruchom alarm (respektuje godziny ciszy)';
	@override String get subtitlePrice => 'Alarm przy zmianie ceny (respektuje godziny ciszy)';
	@override String get subtitleVisual => 'Alarm przy istotnej zmianie wizualnej (respektuje godziny ciszy)';
	@override String get badge => 'Alarm';
	@override String get permissionSnackBar => 'Zezwól TrackUp na „Alarmy i przypomnienia”, aby alarmy działały niezawodnie.';
}

// Path: visual
class _Translations$visual$pl extends Translations$visual$en {
	_Translations$visual$pl._(TranslationsPl root) : this._root = root, super.internal(root);

	final TranslationsPl _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Wybierz cenę';
	@override String get trackVisual => 'Śledź wizualnie';
	@override String get badge => 'Wizualne';
	@override String get visualWatch => 'Obserwacja wizualna';
	@override String get fullView => 'Pełny widok';
	@override String get cropRegion => 'Przytnij obszar';
	@override String get cropHint => 'Przeciągnij ramkę lub rogi, aby wskazać obserwowany obszar.';
	@override String get scrollHint => 'Przewiń do wybranego fragmentu strony i zrób zrzut.';
	@override String get capturing => 'Przechwytywanie...';
	@override String get captureAndTrack => 'Przechwyć i śledź';
	@override String get captureFailed => 'Nie udało się wykonać zrzutu ekranu. Spróbuj ponownie.';
	@override String get confirmTitle => 'Śledź zmiany wizualne';
	@override String get watchName => 'Nazwa';
	@override String alertThresholdTitle({required Object percent}) => 'Próg alertu: ${percent}% zmiany wizualnej';
	@override String alertThresholdSubtitle({required Object percent}) => 'Powiadom, gdy zmieni się co najmniej ${percent}% obszaru.';
	@override String get thresholdLabel => 'Próg zmiany wizualnej';
	@override String get updateBaseline => 'Aktualizuj obraz bazowy';
	@override String get saveVisualWatch => 'Zapisz obserwację';
	@override String get recaptureArea => 'Ponów zrzut strony / obszaru';
	@override String get recaptureShort => 'Ponów zrzut';
	@override String get baseline => 'Bazowy';
	@override String changedStatus({required Object percent}) => 'Zmiana · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Bez zmian · ${percent}%';
	@override String get modeLabel => 'Tryb';
	@override String get lastDiffLabel => 'Ostatnia różn.';
	@override String get thresholdMetric => 'Próg';
	@override String get statusLabel => 'Status';
	@override String get statusChanged => 'Zmieniono';
	@override String get statusUnchanged => 'Bez zmian';
	@override String get diffTab => 'Różnica wizualna';
	@override String get comparisonTitle => 'Porównanie wizualne';
	@override String get viewOriginal => 'Oryginał';
	@override String get viewLatest => 'Najnowszy';
	@override String get viewBefore => 'Wcześniej';
	@override String get viewDiff => 'Różnica';
	@override String get noScreenshotYet => 'Brak zrzutu ekranu.';
	@override String get noVisualChangeYet => 'Nie wykryto jeszcze zmian wizualnych.';
	@override String get setAsBaseline => 'Ustaw jako bazowy';
	@override String get baselineUpdated => 'Zaktualizowano obraz bazowy.';
	@override String get logChanged => 'Wykryto zmianę wizualną';
	@override String get logNoChangeSingle => 'Brak zmian wizualnych';
	@override String logNoChangeMany({required Object count}) => 'Brak zmian wizualnych · ${count} sprawdz.';
	@override String get notifBadge => 'WIZUALNE';
	@override String notifDetail({required Object percent}) => 'Zmiana wizualna (+${percent}%)';
}

/// The flat map containing all translations for locale <pl>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPl {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Anuluj',
			'common.save' => 'Zapisz',
			'common.continueLabel' => 'Kontynuuj',
			'common.close' => 'Zamknij',
			'common.search' => 'Szukaj',
			'common.clear' => 'Wyczyść',
			'common.done' => 'Gotowe',
			'common.reset' => 'Resetuj',
			'common.paste' => 'Wklej',
			'languagePicker.title' => 'Wybierz język',
			'languagePicker.searchHint' => 'Szukaj języka lub regionu...',
			'languagePicker.defaultBadge' => 'Domyślny',
			'onboarding.skip' => 'Pomiń',
			'onboarding.next' => 'Dalej',
			'onboarding.getStarted' => 'Rozpocznij',
			'onboarding.languageTitle' => 'Wybierz język',
			'onboarding.languageBody' => 'Wybierz preferowany język dla TrackUp. Domyślnie ustawiony jest angielski — możesz go zmienić w dowolnym momencie w Ustawieniach.',
			'onboarding.chooseLanguage' => 'Zmień język',
			'onboarding.privateTitle' => 'Prywatność w standardzie',
			'onboarding.privateBody' => 'Pobieranie cen, wykrywanie anomalii i historia zostają wyłącznie na Twoim urządzeniu — bez kont i zewnętrznych serwerów.',
			'onboarding.pickerTitle' => 'Dotknij dowolnej ceny w sklepie',
			'onboarding.pickerBody' => 'Przeglądaj sklepy bezpośrednio w TrackUp, automatycznie zamykaj komunikaty o cookies i dotknij ceny, by ją śledzić.',
			'onboarding.chartsTitle' => 'Inteligentne wykresy i ochrona',
			'onboarding.chartsBody' => 'Przeglądaj trendy z 365 dni i ustawiaj ceny docelowe, a podejrzane spadki są weryfikowane przed powiadomieniem.',
			'onboarding.alertsTitle' => 'Natychmiastowe alerty i cisza nocna',
			'onboarding.alertsBody' => 'Otrzymuj powiadomienia o obniżkach, osiągnięciu celu i powrocie do sprzedaży — z godzinami ciszy i kartami okazji.',
			'onboarding.openSourceTitle' => '100% Open Source i bez limitów',
			'onboarding.openSourceBody' => 'Bez subskrypcji, bez płatnych ścian, bez reklam i bez limitów produktów. Wszystkie funkcje są darmowe.',
			'onboarding.notificationsTitle' => 'Zezwól na alerty cenowe',
			'onboarding.notificationsBody' => 'Włącz powiadomienia, aby TrackUp mógł informować Cię od razu po spadku ceny lub osiągnięciu celu.',
			'onboarding.allowNotifications' => 'Zezwól na powiadomienia',
			'onboarding.notificationsEnabled' => 'Powiadomienia włączone',
			'onboarding.batteryTitle' => 'Sprawdzanie w tle bez ograniczeń',
			'onboarding.batteryBody' => 'Ustaw TrackUp jako Bez ograniczeń w optymalizacji baterii Androida, aby zaplanowane sprawdzenia działały niezawodnie.',
			'onboarding.openBatterySettings' => 'Otwórz ustawienia baterii',
			'onboarding.batteryUnrestricted' => 'Bateria bez ograniczeń',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Widok folderów',
			'home.listView' => 'Widok listy',
			'home.sortWatchlist' => 'Sortuj listę',
			'home.notifications' => 'Powiadomienia',
			'home.settings' => 'Ustawienia',
			'home.search' => 'Szukaj',
			'home.clearSelection' => 'Wyczyść zaznaczenie',
			'home.backToFolders' => 'Powrót do folderów',
			'home.selectAll' => 'Zaznacz wszystko',
			'home.pauseSelected' => 'Wstrzymaj wybrane',
			'home.resumeSelected' => 'Wznów wybrane',
			'home.deleteSelected' => 'Usuń wybrane',
			'home.totalSaved' => 'Zaoszczędzono',
			'home.checkAll' => 'Sprawdź wszystko',
			'home.tracked' => 'Śledzone',
			'home.priceDrops' => 'Obniżki',
			'home.lastCheck' => 'Ostatnie spr.',
			'home.filterAll' => 'Wszystkie',
			'home.filterActive' => 'Aktywne',
			'home.filterPriceDropped' => 'Obniżka',
			'home.filterTargetHit' => 'Cel osiągnięty',
			'home.filterErrors' => 'Błędy',
			'home.filterPaused' => 'Wstrzymane',
			'home.trackProduct' => 'Śledź produkt',
			'home.trackFirstProduct' => 'Śledź pierwszy produkt',
			'home.resetFilters' => 'Resetuj filtry',
			'home.emptyTitle' => 'Twoja lista jest gotowa',
			'home.emptyBody' => 'Dodaj link ze sklepu i dotknij ceny na stronie, aby rozpocząć prywatne śledzenie na urządzeniu.',
			'home.noMatchTitle' => 'Brak pasujących pozycji',
			'home.noMatchBody' => 'Spróbuj zmienić filtry lub wyczyścić zaznaczenie.',
			'home.checking' => 'Sprawdzanie...',
			'trackSheet.title' => 'Śledź produkt',
			'trackSheet.subtitle' => 'Wpisz lub wklej link do produktu, aby otworzyć stronę i wskazać cenę.',
			'trackSheet.urlLabel' => 'URL produktu',
			'trackSheet.pasteFromClipboard' => 'Wklej ze schowka',
			'trackSheet.continueLabel' => 'Kontynuuj',
			'trackSheet.clearUrl' => 'Wyczyść URL',
			'trackSheet.invalidUrl' => 'Wpisz poprawny adres http:// lub https://',
			'trackSheet.emptyClipboard' => 'Schowek nie zawiera linku.',
			'settings.title' => 'Ustawienia',
			'settings.appearance' => 'Wygląd',
			'settings.theme' => 'Motyw',
			'settings.themeSystem' => 'Systemowy',
			'settings.themeLight' => 'Jasny',
			'settings.themeDark' => 'Ciemny',
			'settings.dynamicColors' => 'Kolory dynamiczne',
			'settings.dynamicColorsSubtitle' => 'Dopasuj paletę tapety, jeśli obsługiwane',
			'settings.accentTone' => 'Kolor akcentu',
			'settings.language' => 'Język',
			'settings.displaySize' => 'Rozmiar wyświetlania (DPI)',
			'settings.displaySizeSubtitle' => 'Przeskaluj cały interfejs aplikacji',
			'settings.trackingNotifications' => 'Śledzenie i powiadomienia',
			'settings.checkInterval' => 'Częstotliwość sprawdzeń',
			'settings.defaultCurrency' => 'Domyślna waluta',
			'settings.lastBackgroundSweep' => 'Ostatnie sprawdzenie w tle',
			'settings.noSweepYet' => 'Brak zapisanych sprawdzeń w tle',
			'settings.headsUpPriceRises' => 'Wyskakujące alerty wzrostu ceny',
			'settings.headsUpSubtitle' => 'Pokazuj priorytetowe banery',
			'settings.desktopWebView' => 'Domyślny widok desktopowy',
			'settings.desktopWebViewSubtitle' => 'Używaj Chrome User-Agent dla komputerów',
			'settings.adBlocker' => 'Bloker reklam',
			'settings.quietHours' => 'Godziny ciszy',
			'settings.organizationApp' => 'Organizacja i aplikacja',
			'settings.manageTags' => 'Zarządzaj tagami',
			'settings.backupRestore' => 'Kopia zapasowa i przywracanie',
			'settings.recentlyDeleted' => 'Ostatnio usunięte',
			'settings.permissions' => 'Uprawnienia',
			'settings.aboutTrackUp' => 'O TrackUp',
			'settings.autoCheckUpdates' => 'Automatycznie sprawdzaj aktualizacje',
			'settings.autoCheckUpdatesSubtitle' => 'Sprawdzaj GitHub Releases przy otwarciu aplikacji',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Wycisz wszystkie alerty od ${start} do ${end}',
			'settings.quietHoursSheetDesc' => 'Wycisz wszystkie powiadomienia i alarmy o wysokim priorytecie w tym przedziale.',
			'settings.quietHoursStart' => 'Godzina rozpoczęcia',
			'settings.quietHoursEnd' => 'Godzina zakończenia',
			'settings.saveQuietHours' => 'Zapisz godziny ciszy',
			'settings.quietHoursAllowAlarms' => 'Zezwalaj na alarmy o wysokim priorytecie',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Odtwarzaj pełnoekranowe alarmy również w godzinach ciszy',
			'permissions.title' => 'Uprawnienia',
			'permissions.refreshStatus' => 'Odśwież status',
			'permissions.priceDropNotifications' => 'Powiadomienia o spadku ceny',
			'permissions.priceDropNotificationsDesc' => 'Pozwala TrackUp wyświetlać banery przy obniżce ceny lub osiągnięciu celu.',
			'permissions.enableNotifications' => 'Włącz powiadomienia',
			'permissions.granted' => 'Przyznane',
			'permissions.unrestrictedBackgroundChecks' => 'Sprawdzanie w tle bez ograniczeń',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Otwiera optymalizację baterii Androida, aby ustawić TrackUp jako Bez ograniczeń.',
			'permissions.openBatterySettings' => 'Otwórz ustawienia baterii',
			'permissions.unrestricted' => 'Bez ograniczeń',
			'permissions.lastBackgroundSweep' => 'Ostatnie sprawdzenie w tle',
			'permissions.openSystemSettings' => 'Otwórz ustawienia systemu',
			'permissions.alarmsReminders' => 'Alarmy i przypomnienia',
			'permissions.alarmsRemindersDesc' => 'Pozwala elementom o wysokim priorytecie uruchamiać alarmy (respektuje godziny ciszy).',
			'permissions.allowed' => 'Dozwolone',
			'permissions.openAlarmSettings' => 'Otwórz ustawienia alarmów',
			'permissions.fullScreenAlarms' => 'Alarmy pełnoekranowe',
			'permissions.fullScreenAlarmsDesc' => 'Pozwala wyświetlać alarmy o wysokim priorytecie na pełnym ekranie blokady i nad innymi aplikacjami.',
			'permissions.openFullScreenAlarmSettings' => 'Otwórz ustawienia pełnego ekranu',
			'about.title' => 'O TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'W pełni otwartoźródłowy, prywatny tracker cen działający w 100% na Twoim urządzeniu. Bez kont, reklam i zbierania danych.',
			'about.builtBy' => 'Autor: Burhanuddin Bohra',
			'about.version' => 'Wersja',
			'about.diagnosticsDebug' => 'Diagnostyka i narzędzia debugowania',
			'about.sourceCode' => 'Kod źródłowy',
			'about.releasesUpdates' => 'Wydania i aktualizacje',
			'about.releasesSubtitle' => 'Sprawdź nowe pliki APK na GitHub Releases',
			'about.reportBug' => 'Zgłoś błąd lub zaproponuj funkcję',
			'about.reportBugSubtitle' => 'Otwórz zgłoszenie na GitHub',
			'about.license' => 'Licencja',
			'about.licenseSubtitle' => 'Licencja Apache 2.0',
			'about.openSourceLicenses' => 'Licencje open-source',
			'about.openSourceLicensesSubtitle' => 'Zobacz informacje o bibliotekach',
			'about.openLinkError' => 'Nie można otworzyć linku w przeglądarce.',
			'about.checkForUpdates' => 'Sprawdź aktualizacje',
			'about.checkingForUpdates' => 'Sprawdzanie GitHub Releases...',
			'about.upToDate' => 'Korzystasz już z najnowszej wersji.',
			'about.updateCheckFailed' => 'Nie udało się teraz sprawdzić aktualizacji.',
			'productDetails.current' => 'Obecna',
			'productDetails.target' => 'Cel',
			'productDetails.notSet' => 'Nie ustawiono',
			'productDetails.lowest' => ({required Object range}) => 'Najniższa (${range})',
			'productDetails.highest' => ({required Object range}) => 'Najwyższa (${range})',
			'productDetails.priceHistory' => 'Historia cen',
			'productDetails.watchLog' => 'Dziennik sprawdzeń',
			'productDetails.checkNow' => 'Sprawdź teraz',
			'productDetails.clearLog' => 'Wyczyść dziennik',
			'productDetails.watchLogCleared' => 'Dziennik sprawdzeń wyczyszczony.',
			'update.title' => 'Dostępna aktualizacja',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Co nowego',
			'update.noReleaseNotes' => 'Poprawki błędów i usprawnienia wydajności.',
			'update.updateNow' => 'Aktualizuj teraz',
			'update.downloadApk' => 'Pobierz APK',
			'update.downloading' => ({required Object percent}) => 'Pobieranie APK... ${percent}%',
			'update.verifyingSha256' => 'Weryfikacja sumy kontrolnej SHA-256...',
			'update.startingInstaller' => 'Otwieranie instalatora Androida...',
			'update.savedToDownloads' => ({required Object path}) => 'Zapisano w ${path}',
			'update.installPermissionNeeded' => 'Zezwól TrackUp na instalowanie aktualizacji w ustawieniach Androida, a następnie stuknij ponownie Aktualizuj teraz.',
			'update.openSettings' => 'Otwórz ustawienia',
			'update.skipVersion' => 'Pomiń tę wersję',
			'update.viewOnGithub' => 'Zobacz na GitHubie',
			'update.cancelDownload' => 'Anuluj',
			'update.downloadFailed' => ({required Object error}) => 'Aktualizacja nie powiodła się: ${error}',
			'alarm.title' => 'Alarm wysokiego priorytetu',
			'alarm.subtitleDefault' => 'Uruchom alarm (respektuje godziny ciszy)',
			'alarm.subtitlePrice' => 'Alarm przy zmianie ceny (respektuje godziny ciszy)',
			'alarm.subtitleVisual' => 'Alarm przy istotnej zmianie wizualnej (respektuje godziny ciszy)',
			'alarm.badge' => 'Alarm',
			'alarm.permissionSnackBar' => 'Zezwól TrackUp na „Alarmy i przypomnienia”, aby alarmy działały niezawodnie.',
			'visual.pickPrice' => 'Wybierz cenę',
			'visual.trackVisual' => 'Śledź wizualnie',
			'visual.badge' => 'Wizualne',
			'visual.visualWatch' => 'Obserwacja wizualna',
			'visual.fullView' => 'Pełny widok',
			'visual.cropRegion' => 'Przytnij obszar',
			'visual.cropHint' => 'Przeciągnij ramkę lub rogi, aby wskazać obserwowany obszar.',
			'visual.scrollHint' => 'Przewiń do wybranego fragmentu strony i zrób zrzut.',
			'visual.capturing' => 'Przechwytywanie...',
			'visual.captureAndTrack' => 'Przechwyć i śledź',
			'visual.captureFailed' => 'Nie udało się wykonać zrzutu ekranu. Spróbuj ponownie.',
			'visual.confirmTitle' => 'Śledź zmiany wizualne',
			'visual.watchName' => 'Nazwa',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Próg alertu: ${percent}% zmiany wizualnej',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Powiadom, gdy zmieni się co najmniej ${percent}% obszaru.',
			'visual.thresholdLabel' => 'Próg zmiany wizualnej',
			'visual.updateBaseline' => 'Aktualizuj obraz bazowy',
			'visual.saveVisualWatch' => 'Zapisz obserwację',
			'visual.recaptureArea' => 'Ponów zrzut strony / obszaru',
			'visual.recaptureShort' => 'Ponów zrzut',
			'visual.baseline' => 'Bazowy',
			'visual.changedStatus' => ({required Object percent}) => 'Zmiana · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Bez zmian · ${percent}%',
			'visual.modeLabel' => 'Tryb',
			'visual.lastDiffLabel' => 'Ostatnia różn.',
			'visual.thresholdMetric' => 'Próg',
			'visual.statusLabel' => 'Status',
			'visual.statusChanged' => 'Zmieniono',
			'visual.statusUnchanged' => 'Bez zmian',
			'visual.diffTab' => 'Różnica wizualna',
			'visual.comparisonTitle' => 'Porównanie wizualne',
			'visual.viewOriginal' => 'Oryginał',
			'visual.viewLatest' => 'Najnowszy',
			'visual.viewBefore' => 'Wcześniej',
			'visual.viewDiff' => 'Różnica',
			'visual.noScreenshotYet' => 'Brak zrzutu ekranu.',
			'visual.noVisualChangeYet' => 'Nie wykryto jeszcze zmian wizualnych.',
			'visual.setAsBaseline' => 'Ustaw jako bazowy',
			'visual.baselineUpdated' => 'Zaktualizowano obraz bazowy.',
			'visual.logChanged' => 'Wykryto zmianę wizualną',
			'visual.logNoChangeSingle' => 'Brak zmian wizualnych',
			'visual.logNoChangeMany' => ({required Object count}) => 'Brak zmian wizualnych · ${count} sprawdz.',
			'visual.notifBadge' => 'WIZUALNE',
			'visual.notifDetail' => ({required Object percent}) => 'Zmiana wizualna (+${percent}%)',
			_ => null,
		};
	}
}
