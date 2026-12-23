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
class TranslationsUk extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsUk({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.uk,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <uk>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsUk _root = this; // ignore: unused_field

	@override 
	TranslationsUk $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsUk(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$uk common = _Translations$common$uk._(_root);
	@override late final _Translations$languagePicker$uk languagePicker = _Translations$languagePicker$uk._(_root);
	@override late final _Translations$onboarding$uk onboarding = _Translations$onboarding$uk._(_root);
	@override late final _Translations$home$uk home = _Translations$home$uk._(_root);
	@override late final _Translations$trackSheet$uk trackSheet = _Translations$trackSheet$uk._(_root);
	@override late final _Translations$settings$uk settings = _Translations$settings$uk._(_root);
	@override late final _Translations$permissions$uk permissions = _Translations$permissions$uk._(_root);
	@override late final _Translations$about$uk about = _Translations$about$uk._(_root);
	@override late final _Translations$productDetails$uk productDetails = _Translations$productDetails$uk._(_root);
	@override late final _Translations$update$uk update = _Translations$update$uk._(_root);
	@override late final _Translations$alarm$uk alarm = _Translations$alarm$uk._(_root);
	@override late final _Translations$visual$uk visual = _Translations$visual$uk._(_root);
}

// Path: common
class _Translations$common$uk extends Translations$common$en {
	_Translations$common$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Скасувати';
	@override String get save => 'Зберегти';
	@override String get continueLabel => 'Продовжити';
	@override String get close => 'Закрити';
	@override String get search => 'Пошук';
	@override String get clear => 'Очистити';
	@override String get done => 'Готово';
	@override String get reset => 'Скинути';
	@override String get paste => 'Вставити';
}

// Path: languagePicker
class _Translations$languagePicker$uk extends Translations$languagePicker$en {
	_Translations$languagePicker$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Оберіть мову';
	@override String get searchHint => 'Пошук мови або регіону...';
	@override String get defaultBadge => 'Типова';
}

// Path: onboarding
class _Translations$onboarding$uk extends Translations$onboarding$en {
	_Translations$onboarding$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Пропустити';
	@override String get next => 'Далі';
	@override String get getStarted => 'Почати';
	@override String get languageTitle => 'Оберіть свою мову';
	@override String get languageBody => 'Виберіть бажану мову для TrackUp. Типово встановлено англійську — її можна будь-коли змінити в Налаштуваннях.';
	@override String get chooseLanguage => 'Змінити мову';
	@override String get privateTitle => 'Приватність за замовчуванням';
	@override String get privateBody => 'Отримання цін, виявлення аномалій та історія залишаються виключно на вашому пристрої — без акаунтів чи сторонніх серверів.';
	@override String get pickerTitle => 'Натисніть на будь-яку ціну';
	@override String get pickerBody => 'Відкривайте магазини просто в TrackUp, автоматично закривайте вікна cookie й натискайте на ціну для відстеження.';
	@override String get chartsTitle => 'Розумні графіки та захист';
	@override String get chartsBody => 'Переглядайте тренди за 365 днів і цільові пороги, а підозрілі знижки автоматично перевіряються перед сповіщенням.';
	@override String get alertsTitle => 'Миттєві сповіщення й тихі години';
	@override String get alertsBody => 'Дізнавайтеся про зниження ціни, досягнення цілі чи появу в наявності — з тихими годинами та картками знижок.';
	@override String get openSourceTitle => '100% Open Source та без лімітів';
	@override String get openSourceBody => 'Жодних підписок, платних обмежень, реклами чи лімітів товарів. Усі функції TrackUp безкоштовні.';
	@override String get notificationsTitle => 'Дозволити сповіщення про ціни';
	@override String get notificationsBody => 'Увімкніть сповіщення, щоб TrackUp миттєво повідомляв про зниження ціни чи досягнення мети.';
	@override String get allowNotifications => 'Дозволити сповіщення';
	@override String get notificationsEnabled => 'Сповіщення увімкнено';
	@override String get batteryTitle => 'Фонові перевірки без обмежень';
	@override String get batteryBody => 'Увімкніть режим «Без обмежень» у налаштуваннях батареї Android, щоб заплановані перевірки працювали надійно.';
	@override String get openBatterySettings => 'Налаштування батареї';
	@override String get batteryUnrestricted => 'Батарея без обмежень';
}

// Path: home
class _Translations$home$uk extends Translations$home$en {
	_Translations$home$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Теки';
	@override String get listView => 'Список';
	@override String get sortWatchlist => 'Сортувати';
	@override String get notifications => 'Сповіщення';
	@override String get settings => 'Налаштування';
	@override String get search => 'Пошук';
	@override String get clearSelection => 'Скасувати вибір';
	@override String get backToFolders => 'Назад до тек';
	@override String get selectAll => 'Вибрати все';
	@override String get pauseSelected => 'Призупинити';
	@override String get resumeSelected => 'Відновити';
	@override String get deleteSelected => 'Видалити';
	@override String get totalSaved => 'Заощаджено';
	@override String get checkAll => 'Перевірити все';
	@override String get tracked => 'Відстежується';
	@override String get priceDrops => 'Знижки';
	@override String get lastCheck => 'Ост. перевірка';
	@override String get filterAll => 'Усі';
	@override String get filterActive => 'Активні';
	@override String get filterPriceDropped => 'Дешевше';
	@override String get filterTargetHit => 'Ціль досягнута';
	@override String get filterErrors => 'Помилки';
	@override String get filterPaused => 'На паузі';
	@override String get trackProduct => 'Додати товар';
	@override String get trackFirstProduct => 'Додати перший товар';
	@override String get resetFilters => 'Скинути фільтри';
	@override String get emptyTitle => 'Ваш список готовий';
	@override String get emptyBody => 'Додайте посилання на магазин і натисніть на ціну на сторінці для приватного відстеження на пристрої.';
	@override String get noMatchTitle => 'Нічого не знайдено';
	@override String get noMatchBody => 'Спробуйте змінити фільтри або скинути вибір.';
	@override String get checking => 'Перевірка...';
}

// Path: trackSheet
class _Translations$trackSheet$uk extends Translations$trackSheet$en {
	_Translations$trackSheet$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Додати товар';
	@override String get subtitle => 'Введіть або вставте посилання на товар, щоб відкрити сторінку й вибрати ціну.';
	@override String get urlLabel => 'URL товару';
	@override String get pasteFromClipboard => 'Вставити з буфера';
	@override String get continueLabel => 'Продовжити';
	@override String get clearUrl => 'Очистити URL';
	@override String get invalidUrl => 'Введіть коректний http:// або https:// URL';
	@override String get emptyClipboard => 'Буфер обміну не містить посилання.';
}

// Path: settings
class _Translations$settings$uk extends Translations$settings$en {
	_Translations$settings$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Налаштування';
	@override String get appearance => 'Вигляд';
	@override String get theme => 'Тема';
	@override String get themeSystem => 'Системна';
	@override String get themeLight => 'Світла';
	@override String get themeDark => 'Темна';
	@override String get dynamicColors => 'Динамічні кольори';
	@override String get dynamicColorsSubtitle => 'Адаптувати до палітри шпалер за підтримки';
	@override String get accentTone => 'Акцентний колір';
	@override String get language => 'Мова';
	@override String get displaySize => 'Масштаб інтерфейсу (DPI)';
	@override String get displaySizeSubtitle => 'Змінити розмір усього інтерфейсу';
	@override String get trackingNotifications => 'Відстеження та сповіщення';
	@override String get checkInterval => 'Інтервал перевірки';
	@override String get defaultCurrency => 'Типова валюта';
	@override String get lastBackgroundSweep => 'Остання фонова перевірка';
	@override String get noSweepYet => 'Фонових перевірок ще не було';
	@override String get headsUpPriceRises => 'Спливні сповіщення про подорожчання';
	@override String get headsUpSubtitle => 'Показувати пріоритетні банери';
	@override String get desktopWebView => 'Типовий режим ПК';
	@override String get desktopWebViewSubtitle => 'Використовувати Chrome для ПК';
	@override String get adBlocker => 'Блокувальник реклами';
	@override String get quietHours => 'Тихі години';
	@override String get organizationApp => 'Організація та застосунок';
	@override String get manageTags => 'Керувати тегами';
	@override String get backupRestore => 'Резервна копія й відновлення';
	@override String get recentlyDeleted => 'Нещодавно видалені';
	@override String get permissions => 'Дозволи';
	@override String get aboutTrackUp => 'Про TrackUp';
	@override String get autoCheckUpdates => 'Автоперевірка оновлень';
	@override String get autoCheckUpdatesSubtitle => 'Перевіряти GitHub Releases під час відкриття застосунку';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Вимикати всі сповіщення з ${start} до ${end}';
	@override String get quietHoursSheetDesc => 'Вимикати всі сповіщення та високопріоритетні сигнали у цей час.';
	@override String get quietHoursStart => 'Час початку';
	@override String get quietHoursEnd => 'Час завершення';
	@override String get saveQuietHours => 'Зберегти тихі години';
	@override String get quietHoursAllowAlarms => 'Дозволити високопріоритетні сигнали';
	@override String get quietHoursAllowAlarmsSubtitle => 'Відтворювати повноекранні сигнали навіть у тихі години';
}

// Path: permissions
class _Translations$permissions$uk extends Translations$permissions$en {
	_Translations$permissions$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Дозволи';
	@override String get refreshStatus => 'Оновити статус';
	@override String get priceDropNotifications => 'Сповіщення про зниження ціни';
	@override String get priceDropNotificationsDesc => 'Дозволяє TrackUp показувати банери при зниженні ціни або досягненні цілі.';
	@override String get enableNotifications => 'Увімкнути сповіщення';
	@override String get granted => 'Надано';
	@override String get unrestrictedBackgroundChecks => 'Фонові перевірки без обмежень';
	@override String get unrestrictedBackgroundChecksDesc => 'Відкриває оптимізацію батареї Android для вибору режиму «Без обмежень».';
	@override String get openBatterySettings => 'Налаштування батареї';
	@override String get unrestricted => 'Без обмежень';
	@override String get lastBackgroundSweep => 'Остання фонова перевірка';
	@override String get openSystemSettings => 'Системні налаштування';
	@override String get alarmsReminders => 'Будильники та нагадування';
	@override String get alarmsRemindersDesc => 'Дозволяє важливим товарам миттєво запускати сигнал (з урахуванням тихих годин).';
	@override String get allowed => 'Дозволено';
	@override String get openAlarmSettings => 'Відкрити налаштування будильників';
	@override String get fullScreenAlarms => 'Повноекранні сповіщення';
	@override String get fullScreenAlarmsDesc => 'Дозволяє важливим сигналам з\'являтися на весь екран поверх екрана блокування та інших додатків.';
	@override String get openFullScreenAlarmSettings => 'Відкрити налаштування повного екрана';
}

// Path: about
class _Translations$about$uk extends Translations$about$en {
	_Translations$about$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Про TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Повністю відкритий приватний трекер цін, що працює на 100% на вашому пристрої. Без акаунтів, реклами та збору даних.';
	@override String get builtBy => 'Створив Бурхануддін Бохра';
	@override String get version => 'Версія';
	@override String get diagnosticsDebug => 'Діагностика та налагодження';
	@override String get sourceCode => 'Вихідний код';
	@override String get releasesUpdates => 'Випуски та оновлення';
	@override String get releasesSubtitle => 'Нові APK на GitHub Releases';
	@override String get reportBug => 'Повідомити про помилку чи ідею';
	@override String get reportBugSubtitle => 'Відкрити issue на GitHub';
	@override String get license => 'Ліцензія';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'Ліцензії відкритого ПЗ';
	@override String get openSourceLicensesSubtitle => 'Переглянути відомості сторонніх пакетів';
	@override String get openLinkError => 'Не вдалося відкрити посилання в браузері.';
	@override String get checkForUpdates => 'Перевірити оновлення';
	@override String get checkingForUpdates => 'Перевірка GitHub Releases...';
	@override String get upToDate => 'У вас уже встановлена остання версія.';
	@override String get updateCheckFailed => 'Не вдалося перевірити оновлення зараз.';
}

// Path: productDetails
class _Translations$productDetails$uk extends Translations$productDetails$en {
	_Translations$productDetails$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get current => 'Поточна';
	@override String get target => 'Ціль';
	@override String get notSet => 'Не задано';
	@override String lowest({required Object range}) => 'Мін. (${range})';
	@override String highest({required Object range}) => 'Макс. (${range})';
	@override String get priceHistory => 'Історія цін';
	@override String get watchLog => 'Журнал перевірок';
	@override String get checkNow => 'Перевірити';
	@override String get clearLog => 'Очистити журнал';
	@override String get watchLogCleared => 'Журнал перевірок очищено.';
}

// Path: update
class _Translations$update$uk extends Translations$update$en {
	_Translations$update$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Доступне оновлення';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Що нового';
	@override String get noReleaseNotes => 'Виправлення помилок та покращення продуктивності.';
	@override String get updateNow => 'Оновити зараз';
	@override String get downloadApk => 'Завантажити APK';
	@override String downloading({required Object percent}) => 'Завантаження APK... ${percent}%';
	@override String get verifyingSha256 => 'Перевірка контрольної суми SHA-256...';
	@override String get startingInstaller => 'Відкриття інсталятора Android...';
	@override String savedToDownloads({required Object path}) => 'Збережено в ${path}';
	@override String get installPermissionNeeded => 'Дозвольте TrackUp встановлювати оновлення в налаштуваннях Android, а потім знову натисніть «Оновити зараз».';
	@override String get openSettings => 'Відкрити налаштування';
	@override String get skipVersion => 'Пропустити цю версію';
	@override String get viewOnGithub => 'Переглянути на GitHub';
	@override String get cancelDownload => 'Скасувати';
	@override String downloadFailed({required Object error}) => 'Помилка оновлення: ${error}';
}

// Path: alarm
class _Translations$alarm$uk extends Translations$alarm$en {
	_Translations$alarm$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get title => 'Будильник високого пріоритету';
	@override String get subtitleDefault => 'Запускати сигнал тривоги (з урахуванням тихих годин)';
	@override String get subtitlePrice => 'Сигнал при зміні ціни (з урахуванням тихих годин)';
	@override String get subtitleVisual => 'Сигнал при помітній візуальній зміні (з урахуванням тихих годин)';
	@override String get badge => 'Будильник';
	@override String get permissionSnackBar => 'Дозвольте «Будильники та нагадування» для TrackUp, щоб сповіщення гарантовано спрацьовували.';
}

// Path: visual
class _Translations$visual$uk extends Translations$visual$en {
	_Translations$visual$uk._(TranslationsUk root) : this._root = root, super.internal(root);

	final TranslationsUk _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Обрати ціну';
	@override String get trackVisual => 'Візуально';
	@override String get badge => 'Візуал';
	@override String get visualWatch => 'Візуальне відстеження';
	@override String get fullView => 'Увесь екран';
	@override String get cropRegion => 'Область';
	@override String get cropHint => 'Перетягніть рамку або кути, щоб виділити область.';
	@override String get scrollHint => 'Прокрутіть до потрібного фрагмента та зробіть знімок.';
	@override String get capturing => 'Збереження...';
	@override String get captureAndTrack => 'Зняти й відстежувати';
	@override String get captureFailed => 'Не вдалося зробити знімок. Спробуйте ще раз.';
	@override String get confirmTitle => 'Відстежувати візуальні зміни';
	@override String get watchName => 'Назва';
	@override String alertThresholdTitle({required Object percent}) => 'Поріг сповіщення: ${percent}% зміни';
	@override String alertThresholdSubtitle({required Object percent}) => 'Сповіщати, якщо зміниться щонайменше ${percent}% області.';
	@override String get thresholdLabel => 'Поріг візуальної зміни';
	@override String get updateBaseline => 'Оновити еталон';
	@override String get saveVisualWatch => 'Зберегти спостереження';
	@override String get recaptureArea => 'Перезняти сторінку / область';
	@override String get recaptureShort => 'Перезняти';
	@override String get baseline => 'Еталон';
	@override String changedStatus({required Object percent}) => 'Змінено · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Без змін · ${percent}%';
	@override String get modeLabel => 'Режим';
	@override String get lastDiffLabel => 'Остання різн.';
	@override String get thresholdMetric => 'Поріг';
	@override String get statusLabel => 'Статус';
	@override String get statusChanged => 'Змінено';
	@override String get statusUnchanged => 'Без змін';
	@override String get diffTab => 'Візуальна різн.';
	@override String get comparisonTitle => 'Візуальне порівняння';
	@override String get viewOriginal => 'Оригінал';
	@override String get viewLatest => 'Останнє';
	@override String get viewBefore => 'Раніше';
	@override String get viewDiff => 'Різниця';
	@override String get noScreenshotYet => 'Знімків ще немає.';
	@override String get noVisualChangeYet => 'Візуальних змін ще не зафіксовано.';
	@override String get setAsBaseline => 'Зробити еталоном';
	@override String get baselineUpdated => 'Еталонний знімок оновлено.';
	@override String get logChanged => 'Виявлено візуальну зміну';
	@override String get logNoChangeSingle => 'Без візуальних змін';
	@override String logNoChangeMany({required Object count}) => 'Без візуальних змін · ${count} перевірок';
	@override String get notifBadge => 'ВІЗУАЛ';
	@override String notifDetail({required Object percent}) => 'Візуальна зміна (+${percent}%)';
}

/// The flat map containing all translations for locale <uk>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsUk {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Скасувати',
			'common.save' => 'Зберегти',
			'common.continueLabel' => 'Продовжити',
			'common.close' => 'Закрити',
			'common.search' => 'Пошук',
			'common.clear' => 'Очистити',
			'common.done' => 'Готово',
			'common.reset' => 'Скинути',
			'common.paste' => 'Вставити',
			'languagePicker.title' => 'Оберіть мову',
			'languagePicker.searchHint' => 'Пошук мови або регіону...',
			'languagePicker.defaultBadge' => 'Типова',
			'onboarding.skip' => 'Пропустити',
			'onboarding.next' => 'Далі',
			'onboarding.getStarted' => 'Почати',
			'onboarding.languageTitle' => 'Оберіть свою мову',
			'onboarding.languageBody' => 'Виберіть бажану мову для TrackUp. Типово встановлено англійську — її можна будь-коли змінити в Налаштуваннях.',
			'onboarding.chooseLanguage' => 'Змінити мову',
			'onboarding.privateTitle' => 'Приватність за замовчуванням',
			'onboarding.privateBody' => 'Отримання цін, виявлення аномалій та історія залишаються виключно на вашому пристрої — без акаунтів чи сторонніх серверів.',
			'onboarding.pickerTitle' => 'Натисніть на будь-яку ціну',
			'onboarding.pickerBody' => 'Відкривайте магазини просто в TrackUp, автоматично закривайте вікна cookie й натискайте на ціну для відстеження.',
			'onboarding.chartsTitle' => 'Розумні графіки та захист',
			'onboarding.chartsBody' => 'Переглядайте тренди за 365 днів і цільові пороги, а підозрілі знижки автоматично перевіряються перед сповіщенням.',
			'onboarding.alertsTitle' => 'Миттєві сповіщення й тихі години',
			'onboarding.alertsBody' => 'Дізнавайтеся про зниження ціни, досягнення цілі чи появу в наявності — з тихими годинами та картками знижок.',
			'onboarding.openSourceTitle' => '100% Open Source та без лімітів',
			'onboarding.openSourceBody' => 'Жодних підписок, платних обмежень, реклами чи лімітів товарів. Усі функції TrackUp безкоштовні.',
			'onboarding.notificationsTitle' => 'Дозволити сповіщення про ціни',
			'onboarding.notificationsBody' => 'Увімкніть сповіщення, щоб TrackUp миттєво повідомляв про зниження ціни чи досягнення мети.',
			'onboarding.allowNotifications' => 'Дозволити сповіщення',
			'onboarding.notificationsEnabled' => 'Сповіщення увімкнено',
			'onboarding.batteryTitle' => 'Фонові перевірки без обмежень',
			'onboarding.batteryBody' => 'Увімкніть режим «Без обмежень» у налаштуваннях батареї Android, щоб заплановані перевірки працювали надійно.',
			'onboarding.openBatterySettings' => 'Налаштування батареї',
			'onboarding.batteryUnrestricted' => 'Батарея без обмежень',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Теки',
			'home.listView' => 'Список',
			'home.sortWatchlist' => 'Сортувати',
			'home.notifications' => 'Сповіщення',
			'home.settings' => 'Налаштування',
			'home.search' => 'Пошук',
			'home.clearSelection' => 'Скасувати вибір',
			'home.backToFolders' => 'Назад до тек',
			'home.selectAll' => 'Вибрати все',
			'home.pauseSelected' => 'Призупинити',
			'home.resumeSelected' => 'Відновити',
			'home.deleteSelected' => 'Видалити',
			'home.totalSaved' => 'Заощаджено',
			'home.checkAll' => 'Перевірити все',
			'home.tracked' => 'Відстежується',
			'home.priceDrops' => 'Знижки',
			'home.lastCheck' => 'Ост. перевірка',
			'home.filterAll' => 'Усі',
			'home.filterActive' => 'Активні',
			'home.filterPriceDropped' => 'Дешевше',
			'home.filterTargetHit' => 'Ціль досягнута',
			'home.filterErrors' => 'Помилки',
			'home.filterPaused' => 'На паузі',
			'home.trackProduct' => 'Додати товар',
			'home.trackFirstProduct' => 'Додати перший товар',
			'home.resetFilters' => 'Скинути фільтри',
			'home.emptyTitle' => 'Ваш список готовий',
			'home.emptyBody' => 'Додайте посилання на магазин і натисніть на ціну на сторінці для приватного відстеження на пристрої.',
			'home.noMatchTitle' => 'Нічого не знайдено',
			'home.noMatchBody' => 'Спробуйте змінити фільтри або скинути вибір.',
			'home.checking' => 'Перевірка...',
			'trackSheet.title' => 'Додати товар',
			'trackSheet.subtitle' => 'Введіть або вставте посилання на товар, щоб відкрити сторінку й вибрати ціну.',
			'trackSheet.urlLabel' => 'URL товару',
			'trackSheet.pasteFromClipboard' => 'Вставити з буфера',
			'trackSheet.continueLabel' => 'Продовжити',
			'trackSheet.clearUrl' => 'Очистити URL',
			'trackSheet.invalidUrl' => 'Введіть коректний http:// або https:// URL',
			'trackSheet.emptyClipboard' => 'Буфер обміну не містить посилання.',
			'settings.title' => 'Налаштування',
			'settings.appearance' => 'Вигляд',
			'settings.theme' => 'Тема',
			'settings.themeSystem' => 'Системна',
			'settings.themeLight' => 'Світла',
			'settings.themeDark' => 'Темна',
			'settings.dynamicColors' => 'Динамічні кольори',
			'settings.dynamicColorsSubtitle' => 'Адаптувати до палітри шпалер за підтримки',
			'settings.accentTone' => 'Акцентний колір',
			'settings.language' => 'Мова',
			'settings.displaySize' => 'Масштаб інтерфейсу (DPI)',
			'settings.displaySizeSubtitle' => 'Змінити розмір усього інтерфейсу',
			'settings.trackingNotifications' => 'Відстеження та сповіщення',
			'settings.checkInterval' => 'Інтервал перевірки',
			'settings.defaultCurrency' => 'Типова валюта',
			'settings.lastBackgroundSweep' => 'Остання фонова перевірка',
			'settings.noSweepYet' => 'Фонових перевірок ще не було',
			'settings.headsUpPriceRises' => 'Спливні сповіщення про подорожчання',
			'settings.headsUpSubtitle' => 'Показувати пріоритетні банери',
			'settings.desktopWebView' => 'Типовий режим ПК',
			'settings.desktopWebViewSubtitle' => 'Використовувати Chrome для ПК',
			'settings.adBlocker' => 'Блокувальник реклами',
			'settings.quietHours' => 'Тихі години',
			'settings.organizationApp' => 'Організація та застосунок',
			'settings.manageTags' => 'Керувати тегами',
			'settings.backupRestore' => 'Резервна копія й відновлення',
			'settings.recentlyDeleted' => 'Нещодавно видалені',
			'settings.permissions' => 'Дозволи',
			'settings.aboutTrackUp' => 'Про TrackUp',
			'settings.autoCheckUpdates' => 'Автоперевірка оновлень',
			'settings.autoCheckUpdatesSubtitle' => 'Перевіряти GitHub Releases під час відкриття застосунку',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Вимикати всі сповіщення з ${start} до ${end}',
			'settings.quietHoursSheetDesc' => 'Вимикати всі сповіщення та високопріоритетні сигнали у цей час.',
			'settings.quietHoursStart' => 'Час початку',
			'settings.quietHoursEnd' => 'Час завершення',
			'settings.saveQuietHours' => 'Зберегти тихі години',
			'settings.quietHoursAllowAlarms' => 'Дозволити високопріоритетні сигнали',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Відтворювати повноекранні сигнали навіть у тихі години',
			'permissions.title' => 'Дозволи',
			'permissions.refreshStatus' => 'Оновити статус',
			'permissions.priceDropNotifications' => 'Сповіщення про зниження ціни',
			'permissions.priceDropNotificationsDesc' => 'Дозволяє TrackUp показувати банери при зниженні ціни або досягненні цілі.',
			'permissions.enableNotifications' => 'Увімкнути сповіщення',
			'permissions.granted' => 'Надано',
			'permissions.unrestrictedBackgroundChecks' => 'Фонові перевірки без обмежень',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Відкриває оптимізацію батареї Android для вибору режиму «Без обмежень».',
			'permissions.openBatterySettings' => 'Налаштування батареї',
			'permissions.unrestricted' => 'Без обмежень',
			'permissions.lastBackgroundSweep' => 'Остання фонова перевірка',
			'permissions.openSystemSettings' => 'Системні налаштування',
			'permissions.alarmsReminders' => 'Будильники та нагадування',
			'permissions.alarmsRemindersDesc' => 'Дозволяє важливим товарам миттєво запускати сигнал (з урахуванням тихих годин).',
			'permissions.allowed' => 'Дозволено',
			'permissions.openAlarmSettings' => 'Відкрити налаштування будильників',
			'permissions.fullScreenAlarms' => 'Повноекранні сповіщення',
			'permissions.fullScreenAlarmsDesc' => 'Дозволяє важливим сигналам з\'являтися на весь екран поверх екрана блокування та інших додатків.',
			'permissions.openFullScreenAlarmSettings' => 'Відкрити налаштування повного екрана',
			'about.title' => 'Про TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Повністю відкритий приватний трекер цін, що працює на 100% на вашому пристрої. Без акаунтів, реклами та збору даних.',
			'about.builtBy' => 'Створив Бурхануддін Бохра',
			'about.version' => 'Версія',
			'about.diagnosticsDebug' => 'Діагностика та налагодження',
			'about.sourceCode' => 'Вихідний код',
			'about.releasesUpdates' => 'Випуски та оновлення',
			'about.releasesSubtitle' => 'Нові APK на GitHub Releases',
			'about.reportBug' => 'Повідомити про помилку чи ідею',
			'about.reportBugSubtitle' => 'Відкрити issue на GitHub',
			'about.license' => 'Ліцензія',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'Ліцензії відкритого ПЗ',
			'about.openSourceLicensesSubtitle' => 'Переглянути відомості сторонніх пакетів',
			'about.openLinkError' => 'Не вдалося відкрити посилання в браузері.',
			'about.checkForUpdates' => 'Перевірити оновлення',
			'about.checkingForUpdates' => 'Перевірка GitHub Releases...',
			'about.upToDate' => 'У вас уже встановлена остання версія.',
			'about.updateCheckFailed' => 'Не вдалося перевірити оновлення зараз.',
			'productDetails.current' => 'Поточна',
			'productDetails.target' => 'Ціль',
			'productDetails.notSet' => 'Не задано',
			'productDetails.lowest' => ({required Object range}) => 'Мін. (${range})',
			'productDetails.highest' => ({required Object range}) => 'Макс. (${range})',
			'productDetails.priceHistory' => 'Історія цін',
			'productDetails.watchLog' => 'Журнал перевірок',
			'productDetails.checkNow' => 'Перевірити',
			'productDetails.clearLog' => 'Очистити журнал',
			'productDetails.watchLogCleared' => 'Журнал перевірок очищено.',
			'update.title' => 'Доступне оновлення',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Що нового',
			'update.noReleaseNotes' => 'Виправлення помилок та покращення продуктивності.',
			'update.updateNow' => 'Оновити зараз',
			'update.downloadApk' => 'Завантажити APK',
			'update.downloading' => ({required Object percent}) => 'Завантаження APK... ${percent}%',
			'update.verifyingSha256' => 'Перевірка контрольної суми SHA-256...',
			'update.startingInstaller' => 'Відкриття інсталятора Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Збережено в ${path}',
			'update.installPermissionNeeded' => 'Дозвольте TrackUp встановлювати оновлення в налаштуваннях Android, а потім знову натисніть «Оновити зараз».',
			'update.openSettings' => 'Відкрити налаштування',
			'update.skipVersion' => 'Пропустити цю версію',
			'update.viewOnGithub' => 'Переглянути на GitHub',
			'update.cancelDownload' => 'Скасувати',
			'update.downloadFailed' => ({required Object error}) => 'Помилка оновлення: ${error}',
			'alarm.title' => 'Будильник високого пріоритету',
			'alarm.subtitleDefault' => 'Запускати сигнал тривоги (з урахуванням тихих годин)',
			'alarm.subtitlePrice' => 'Сигнал при зміні ціни (з урахуванням тихих годин)',
			'alarm.subtitleVisual' => 'Сигнал при помітній візуальній зміні (з урахуванням тихих годин)',
			'alarm.badge' => 'Будильник',
			'alarm.permissionSnackBar' => 'Дозвольте «Будильники та нагадування» для TrackUp, щоб сповіщення гарантовано спрацьовували.',
			'visual.pickPrice' => 'Обрати ціну',
			'visual.trackVisual' => 'Візуально',
			'visual.badge' => 'Візуал',
			'visual.visualWatch' => 'Візуальне відстеження',
			'visual.fullView' => 'Увесь екран',
			'visual.cropRegion' => 'Область',
			'visual.cropHint' => 'Перетягніть рамку або кути, щоб виділити область.',
			'visual.scrollHint' => 'Прокрутіть до потрібного фрагмента та зробіть знімок.',
			'visual.capturing' => 'Збереження...',
			'visual.captureAndTrack' => 'Зняти й відстежувати',
			'visual.captureFailed' => 'Не вдалося зробити знімок. Спробуйте ще раз.',
			'visual.confirmTitle' => 'Відстежувати візуальні зміни',
			'visual.watchName' => 'Назва',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Поріг сповіщення: ${percent}% зміни',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Сповіщати, якщо зміниться щонайменше ${percent}% області.',
			'visual.thresholdLabel' => 'Поріг візуальної зміни',
			'visual.updateBaseline' => 'Оновити еталон',
			'visual.saveVisualWatch' => 'Зберегти спостереження',
			'visual.recaptureArea' => 'Перезняти сторінку / область',
			'visual.recaptureShort' => 'Перезняти',
			'visual.baseline' => 'Еталон',
			'visual.changedStatus' => ({required Object percent}) => 'Змінено · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Без змін · ${percent}%',
			'visual.modeLabel' => 'Режим',
			'visual.lastDiffLabel' => 'Остання різн.',
			'visual.thresholdMetric' => 'Поріг',
			'visual.statusLabel' => 'Статус',
			'visual.statusChanged' => 'Змінено',
			'visual.statusUnchanged' => 'Без змін',
			'visual.diffTab' => 'Візуальна різн.',
			'visual.comparisonTitle' => 'Візуальне порівняння',
			'visual.viewOriginal' => 'Оригінал',
			'visual.viewLatest' => 'Останнє',
			'visual.viewBefore' => 'Раніше',
			'visual.viewDiff' => 'Різниця',
			'visual.noScreenshotYet' => 'Знімків ще немає.',
			'visual.noVisualChangeYet' => 'Візуальних змін ще не зафіксовано.',
			'visual.setAsBaseline' => 'Зробити еталоном',
			'visual.baselineUpdated' => 'Еталонний знімок оновлено.',
			'visual.logChanged' => 'Виявлено візуальну зміну',
			'visual.logNoChangeSingle' => 'Без візуальних змін',
			'visual.logNoChangeMany' => ({required Object count}) => 'Без візуальних змін · ${count} перевірок',
			'visual.notifBadge' => 'ВІЗУАЛ',
			'visual.notifDetail' => ({required Object percent}) => 'Візуальна зміна (+${percent}%)',
			_ => null,
		};
	}
}
