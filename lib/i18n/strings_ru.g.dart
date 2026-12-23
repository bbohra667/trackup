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
class TranslationsRu extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsRu({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ru,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ru>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsRu _root = this; // ignore: unused_field

	@override 
	TranslationsRu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRu(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ru common = _Translations$common$ru._(_root);
	@override late final _Translations$languagePicker$ru languagePicker = _Translations$languagePicker$ru._(_root);
	@override late final _Translations$onboarding$ru onboarding = _Translations$onboarding$ru._(_root);
	@override late final _Translations$home$ru home = _Translations$home$ru._(_root);
	@override late final _Translations$trackSheet$ru trackSheet = _Translations$trackSheet$ru._(_root);
	@override late final _Translations$settings$ru settings = _Translations$settings$ru._(_root);
	@override late final _Translations$permissions$ru permissions = _Translations$permissions$ru._(_root);
	@override late final _Translations$about$ru about = _Translations$about$ru._(_root);
	@override late final _Translations$productDetails$ru productDetails = _Translations$productDetails$ru._(_root);
	@override late final _Translations$update$ru update = _Translations$update$ru._(_root);
	@override late final _Translations$alarm$ru alarm = _Translations$alarm$ru._(_root);
	@override late final _Translations$visual$ru visual = _Translations$visual$ru._(_root);
}

// Path: common
class _Translations$common$ru extends Translations$common$en {
	_Translations$common$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Отмена';
	@override String get save => 'Сохранить';
	@override String get continueLabel => 'Продолжить';
	@override String get close => 'Закрыть';
	@override String get search => 'Поиск';
	@override String get clear => 'Очистить';
	@override String get done => 'Готово';
	@override String get reset => 'Сбросить';
	@override String get paste => 'Вставить';
}

// Path: languagePicker
class _Translations$languagePicker$ru extends Translations$languagePicker$en {
	_Translations$languagePicker$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Выберите язык';
	@override String get searchHint => 'Поиск языка или региона...';
	@override String get defaultBadge => 'По умолчанию';
}

// Path: onboarding
class _Translations$onboarding$ru extends Translations$onboarding$en {
	_Translations$onboarding$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Пропустить';
	@override String get next => 'Далее';
	@override String get getStarted => 'Начать';
	@override String get languageTitle => 'Выберите язык';
	@override String get languageBody => 'Выберите предпочитаемый язык для TrackUp. По умолчанию используется английский — его можно сменить в Настройках.';
	@override String get chooseLanguage => 'Сменить язык';
	@override String get privateTitle => 'Приватность по умолчанию';
	@override String get privateBody => 'Сбор цен, выявление аномалий и история остаются строго на вашем устройстве — без аккаунтов и внешних серверов.';
	@override String get pickerTitle => 'Нажмите на любую цену в магазине';
	@override String get pickerBody => 'Открывайте магазины прямо в TrackUp, автоматически закрывайте окна cookie и нажимайте на цену для отслеживания.';
	@override String get chartsTitle => 'Умные графики и защита';
	@override String get chartsBody => 'Изучайте графики за 365 дней и целевые пороги, а подозрительные скачки проверяются автоматически до уведомления.';
	@override String get alertsTitle => 'Мгновенные оповещения и тихие часы';
	@override String get alertsBody => 'Узнавайте о снижении цены, достижении цели и появлении в наличии — с тихими часами и карточками скидок.';
	@override String get openSourceTitle => '100% Open Source и без лимитов';
	@override String get openSourceBody => 'Без подписок, платных ограничений, рекламы и лимитов товаров. Все функции TrackUp полностью бесплатны.';
	@override String get notificationsTitle => 'Разрешить уведомления о ценах';
	@override String get notificationsBody => 'Включите уведомления, чтобы TrackUp сразу сообщал о снижении цены, достижении цели или появлении товара.';
	@override String get allowNotifications => 'Разрешить уведомления';
	@override String get notificationsEnabled => 'Уведомления включены';
	@override String get batteryTitle => 'Фоновые проверки без ограничений';
	@override String get batteryBody => 'Установите режим «Без ограничений» в настройках батареи Android, чтобы плановые проверки цен работали надёжно.';
	@override String get openBatterySettings => 'Настройки батареи';
	@override String get batteryUnrestricted => 'Батарея без ограничений';
}

// Path: home
class _Translations$home$ru extends Translations$home$en {
	_Translations$home$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Папки';
	@override String get listView => 'Список';
	@override String get sortWatchlist => 'Сортировка';
	@override String get notifications => 'Уведомления';
	@override String get settings => 'Настройки';
	@override String get search => 'Поиск';
	@override String get clearSelection => 'Снять выделение';
	@override String get backToFolders => 'К папкам';
	@override String get selectAll => 'Выбрать все';
	@override String get pauseSelected => 'Приостановить';
	@override String get resumeSelected => 'Возобновить';
	@override String get deleteSelected => 'Удалить';
	@override String get totalSaved => 'Сэкономлено';
	@override String get checkAll => 'Проверить все';
	@override String get tracked => 'Отслеживается';
	@override String get priceDrops => 'Скидки';
	@override String get lastCheck => 'Посл. проверка';
	@override String get filterAll => 'Все';
	@override String get filterActive => 'Активные';
	@override String get filterPriceDropped => 'Подешевели';
	@override String get filterTargetHit => 'Цель достигнута';
	@override String get filterErrors => 'Ошибки';
	@override String get filterPaused => 'На паузе';
	@override String get trackProduct => 'Добавить товар';
	@override String get trackFirstProduct => 'Добавить первый товар';
	@override String get resetFilters => 'Сбросить фильтры';
	@override String get emptyTitle => 'Список отслеживания готов';
	@override String get emptyBody => 'Добавьте ссылку на магазин и нажмите на цену на странице для приватного отслеживания на устройстве.';
	@override String get noMatchTitle => 'Ничего не найдено';
	@override String get noMatchBody => 'Попробуйте сменить фильтры или сбросить выделение.';
	@override String get checking => 'Проверка...';
}

// Path: trackSheet
class _Translations$trackSheet$ru extends Translations$trackSheet$en {
	_Translations$trackSheet$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Добавить товар';
	@override String get subtitle => 'Введите или вставьте ссылку на товар, чтобы загрузить страницу и выбрать цену.';
	@override String get urlLabel => 'URL товара';
	@override String get pasteFromClipboard => 'Вставить из буфера';
	@override String get continueLabel => 'Продолжить';
	@override String get clearUrl => 'Очистить URL';
	@override String get invalidUrl => 'Введите корректный http:// или https:// URL';
	@override String get emptyClipboard => 'Буфер обмена не содержит ссылки.';
}

// Path: settings
class _Translations$settings$ru extends Translations$settings$en {
	_Translations$settings$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Настройки';
	@override String get appearance => 'Оформление';
	@override String get theme => 'Тема';
	@override String get themeSystem => 'Системная';
	@override String get themeLight => 'Светлая';
	@override String get themeDark => 'Тёмная';
	@override String get dynamicColors => 'Динамические цвета';
	@override String get dynamicColorsSubtitle => 'Подбирать цвета под обои при поддержке';
	@override String get accentTone => 'Акцентный цвет';
	@override String get language => 'Язык';
	@override String get displaySize => 'Масштаб интерфейса (DPI)';
	@override String get displaySizeSubtitle => 'Изменить размер всего интерфейса';
	@override String get trackingNotifications => 'Отслеживание и уведомления';
	@override String get checkInterval => 'Интервал проверки';
	@override String get defaultCurrency => 'Валюта по умолчанию';
	@override String get lastBackgroundSweep => 'Последняя фоновая проверка';
	@override String get noSweepYet => 'Фоновых проверок ещё не было';
	@override String get headsUpPriceRises => 'Всплывающие уведомления о росте цены';
	@override String get headsUpSubtitle => 'Показывать приоритетные баннеры';
	@override String get desktopWebView => 'Режим ПК в браузере';
	@override String get desktopWebViewSubtitle => 'Использовать Chrome для ПК';
	@override String get adBlocker => 'Блокировщик рекламы';
	@override String get quietHours => 'Тихие часы';
	@override String get organizationApp => 'Организация и приложение';
	@override String get manageTags => 'Управление тегами';
	@override String get backupRestore => 'Резервная копия и восстановление';
	@override String get recentlyDeleted => 'Недавно удалённые';
	@override String get permissions => 'Разрешения';
	@override String get aboutTrackUp => 'О TrackUp';
	@override String get autoCheckUpdates => 'Автоматическая проверка обновлений';
	@override String get autoCheckUpdatesSubtitle => 'Проверять GitHub Releases при запуске приложения';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Отключать все оповещения с ${start} до ${end}';
	@override String get quietHoursSheetDesc => 'Отключать все уведомления и высокоприоритетные будильники в этот период.';
	@override String get quietHoursStart => 'Время начала';
	@override String get quietHoursEnd => 'Время окончания';
	@override String get saveQuietHours => 'Сохранить тихие часы';
	@override String get quietHoursAllowAlarms => 'Разрешить высокоприоритетные будильники';
	@override String get quietHoursAllowAlarmsSubtitle => 'Включать полноэкранные сигналы даже в тихие часы';
}

// Path: permissions
class _Translations$permissions$ru extends Translations$permissions$en {
	_Translations$permissions$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Разрешения';
	@override String get refreshStatus => 'Обновить статус';
	@override String get priceDropNotifications => 'Уведомления о снижении цены';
	@override String get priceDropNotificationsDesc => 'Позволяет TrackUp показывать баннеры при снижении цены или достижении цели.';
	@override String get enableNotifications => 'Включить уведомления';
	@override String get granted => 'Разрешено';
	@override String get unrestrictedBackgroundChecks => 'Фоновые проверки без ограничений';
	@override String get unrestrictedBackgroundChecksDesc => 'Открывает настройки батареи Android для выбора режима «Без ограничений».';
	@override String get openBatterySettings => 'Настройки батареи';
	@override String get unrestricted => 'Без ограничений';
	@override String get lastBackgroundSweep => 'Последняя фоновая проверка';
	@override String get openSystemSettings => 'Системные настройки';
	@override String get alarmsReminders => 'Будильники и напоминания';
	@override String get alarmsRemindersDesc => 'Позволяет важным товарам сразу запускать сигнал тревоги (с учётом тихих часов).';
	@override String get allowed => 'Разрешено';
	@override String get openAlarmSettings => 'Открыть настройки будильников';
	@override String get fullScreenAlarms => 'Полноэкранные будильники';
	@override String get fullScreenAlarmsDesc => 'Позволяет показывать важные оповещения на весь экран поверх экрана блокировки и других приложений.';
	@override String get openFullScreenAlarmSettings => 'Открыть настройки полного экрана';
}

// Path: about
class _Translations$about$ru extends Translations$about$en {
	_Translations$about$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'О TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Полностью открытый приватный трекер цен, работающий на 100% на вашем устройстве. Без аккаунтов, рекламы и сбора данных.';
	@override String get builtBy => 'Автор: Бурхануддин Бохра';
	@override String get version => 'Версия';
	@override String get diagnosticsDebug => 'Диагностика и отладка';
	@override String get sourceCode => 'Исходный код';
	@override String get releasesUpdates => 'Релизы и обновления';
	@override String get releasesSubtitle => 'Новые APK на GitHub Releases';
	@override String get reportBug => 'Сообщить об ошибке или идее';
	@override String get reportBugSubtitle => 'Создать issue на GitHub';
	@override String get license => 'Лицензия';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'Лицензии открытого ПО';
	@override String get openSourceLicensesSubtitle => 'Сведения о сторонних пакетах';
	@override String get openLinkError => 'Не удалось открыть ссылку в браузере.';
	@override String get checkForUpdates => 'Проверить обновления';
	@override String get checkingForUpdates => 'Проверка GitHub Releases...';
	@override String get upToDate => 'У вас уже установлена последняя версия.';
	@override String get updateCheckFailed => 'Не удалось проверить обновления прямо сейчас.';
}

// Path: productDetails
class _Translations$productDetails$ru extends Translations$productDetails$en {
	_Translations$productDetails$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get current => 'Текущая';
	@override String get target => 'Цель';
	@override String get notSet => 'Не задана';
	@override String lowest({required Object range}) => 'Мин. (${range})';
	@override String highest({required Object range}) => 'Макс. (${range})';
	@override String get priceHistory => 'История цен';
	@override String get watchLog => 'Журнал проверок';
	@override String get checkNow => 'Проверить';
	@override String get clearLog => 'Очистить журнал';
	@override String get watchLogCleared => 'Журнал проверок очищен.';
}

// Path: update
class _Translations$update$ru extends Translations$update$en {
	_Translations$update$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Доступно обновление';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Что нового';
	@override String get noReleaseNotes => 'Исправления ошибок и повышение производительности.';
	@override String get updateNow => 'Обновить сейчас';
	@override String get downloadApk => 'Скачать APK';
	@override String downloading({required Object percent}) => 'Загрузка APK... ${percent}%';
	@override String get verifyingSha256 => 'Проверка контрольной суммы SHA-256...';
	@override String get startingInstaller => 'Открытие установщика Android...';
	@override String savedToDownloads({required Object path}) => 'Сохранено в ${path}';
	@override String get installPermissionNeeded => 'Разрешите TrackUp установку обновлений в настройках Android, затем нажмите «Обновить сейчас» ещё раз.';
	@override String get openSettings => 'Открыть настройки';
	@override String get skipVersion => 'Пропустить эту версию';
	@override String get viewOnGithub => 'Открыть на GitHub';
	@override String get cancelDownload => 'Отмена';
	@override String downloadFailed({required Object error}) => 'Ошибка обновления: ${error}';
}

// Path: alarm
class _Translations$alarm$ru extends Translations$alarm$en {
	_Translations$alarm$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Будильник высокого приоритета';
	@override String get subtitleDefault => 'Запускать сигнал тревоги (с учётом тихих часов)';
	@override String get subtitlePrice => 'Сигнал при изменении цены (с учётом тихих часов)';
	@override String get subtitleVisual => 'Сигнал при заметном визуальном изменении (с учётом тихих часов)';
	@override String get badge => 'Будильник';
	@override String get permissionSnackBar => 'Разрешите «Будильники и напоминания» для TrackUp для надёжного срабатывания сигналов.';
}

// Path: visual
class _Translations$visual$ru extends Translations$visual$en {
	_Translations$visual$ru._(TranslationsRu root) : this._root = root, super.internal(root);

	final TranslationsRu _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Выбрать цену';
	@override String get trackVisual => 'Визуально';
	@override String get badge => 'Визуал';
	@override String get visualWatch => 'Визуальный контроль';
	@override String get fullView => 'Весь экран';
	@override String get cropRegion => 'Область';
	@override String get cropHint => 'Перетащите рамку или углы, чтобы выделить нужную область.';
	@override String get scrollHint => 'Прокрутите к нужному разделу и сделайте снимок.';
	@override String get capturing => 'Снимок...';
	@override String get captureAndTrack => 'Снять и отслеживать';
	@override String get captureFailed => 'Не удалось сделать снимок экрана. Попробуйте снова.';
	@override String get confirmTitle => 'Отслеживание визуальных изменений';
	@override String get watchName => 'Название';
	@override String alertThresholdTitle({required Object percent}) => 'Порог: ${percent}% визуального изменения';
	@override String alertThresholdSubtitle({required Object percent}) => 'Уведомлять при изменении не менее ${percent}% области.';
	@override String get thresholdLabel => 'Порог визуального изменения';
	@override String get updateBaseline => 'Обновить эталон';
	@override String get saveVisualWatch => 'Сохранить наблюдение';
	@override String get recaptureArea => 'Переснять страницу / область';
	@override String get recaptureShort => 'Переснять';
	@override String get baseline => 'Эталон';
	@override String changedStatus({required Object percent}) => 'Изменилось · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Без изменений · ${percent}%';
	@override String get modeLabel => 'Режим';
	@override String get lastDiffLabel => 'Разница';
	@override String get thresholdMetric => 'Порог';
	@override String get statusLabel => 'Статус';
	@override String get statusChanged => 'Изменилось';
	@override String get statusUnchanged => 'Без изменений';
	@override String get diffTab => 'Сравнение';
	@override String get comparisonTitle => 'Визуальное сравнение';
	@override String get viewOriginal => 'Исходник';
	@override String get viewLatest => 'Новое';
	@override String get viewBefore => 'До';
	@override String get viewDiff => 'Разница';
	@override String get noScreenshotYet => 'Снимков пока нет.';
	@override String get noVisualChangeYet => 'Визуальных изменений пока нет.';
	@override String get setAsBaseline => 'Сделать эталоном';
	@override String get baselineUpdated => 'Эталонный снимок обновлён.';
	@override String get logChanged => 'Обнаружено визуальное изменение';
	@override String get logNoChangeSingle => 'Без визуальных изменений';
	@override String logNoChangeMany({required Object count}) => 'Без визуальных изменений · ${count} проверок';
	@override String get notifBadge => 'ВИЗУАЛ';
	@override String notifDetail({required Object percent}) => 'Визуальное изменение (+${percent}%)';
}

/// The flat map containing all translations for locale <ru>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsRu {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Отмена',
			'common.save' => 'Сохранить',
			'common.continueLabel' => 'Продолжить',
			'common.close' => 'Закрыть',
			'common.search' => 'Поиск',
			'common.clear' => 'Очистить',
			'common.done' => 'Готово',
			'common.reset' => 'Сбросить',
			'common.paste' => 'Вставить',
			'languagePicker.title' => 'Выберите язык',
			'languagePicker.searchHint' => 'Поиск языка или региона...',
			'languagePicker.defaultBadge' => 'По умолчанию',
			'onboarding.skip' => 'Пропустить',
			'onboarding.next' => 'Далее',
			'onboarding.getStarted' => 'Начать',
			'onboarding.languageTitle' => 'Выберите язык',
			'onboarding.languageBody' => 'Выберите предпочитаемый язык для TrackUp. По умолчанию используется английский — его можно сменить в Настройках.',
			'onboarding.chooseLanguage' => 'Сменить язык',
			'onboarding.privateTitle' => 'Приватность по умолчанию',
			'onboarding.privateBody' => 'Сбор цен, выявление аномалий и история остаются строго на вашем устройстве — без аккаунтов и внешних серверов.',
			'onboarding.pickerTitle' => 'Нажмите на любую цену в магазине',
			'onboarding.pickerBody' => 'Открывайте магазины прямо в TrackUp, автоматически закрывайте окна cookie и нажимайте на цену для отслеживания.',
			'onboarding.chartsTitle' => 'Умные графики и защита',
			'onboarding.chartsBody' => 'Изучайте графики за 365 дней и целевые пороги, а подозрительные скачки проверяются автоматически до уведомления.',
			'onboarding.alertsTitle' => 'Мгновенные оповещения и тихие часы',
			'onboarding.alertsBody' => 'Узнавайте о снижении цены, достижении цели и появлении в наличии — с тихими часами и карточками скидок.',
			'onboarding.openSourceTitle' => '100% Open Source и без лимитов',
			'onboarding.openSourceBody' => 'Без подписок, платных ограничений, рекламы и лимитов товаров. Все функции TrackUp полностью бесплатны.',
			'onboarding.notificationsTitle' => 'Разрешить уведомления о ценах',
			'onboarding.notificationsBody' => 'Включите уведомления, чтобы TrackUp сразу сообщал о снижении цены, достижении цели или появлении товара.',
			'onboarding.allowNotifications' => 'Разрешить уведомления',
			'onboarding.notificationsEnabled' => 'Уведомления включены',
			'onboarding.batteryTitle' => 'Фоновые проверки без ограничений',
			'onboarding.batteryBody' => 'Установите режим «Без ограничений» в настройках батареи Android, чтобы плановые проверки цен работали надёжно.',
			'onboarding.openBatterySettings' => 'Настройки батареи',
			'onboarding.batteryUnrestricted' => 'Батарея без ограничений',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Папки',
			'home.listView' => 'Список',
			'home.sortWatchlist' => 'Сортировка',
			'home.notifications' => 'Уведомления',
			'home.settings' => 'Настройки',
			'home.search' => 'Поиск',
			'home.clearSelection' => 'Снять выделение',
			'home.backToFolders' => 'К папкам',
			'home.selectAll' => 'Выбрать все',
			'home.pauseSelected' => 'Приостановить',
			'home.resumeSelected' => 'Возобновить',
			'home.deleteSelected' => 'Удалить',
			'home.totalSaved' => 'Сэкономлено',
			'home.checkAll' => 'Проверить все',
			'home.tracked' => 'Отслеживается',
			'home.priceDrops' => 'Скидки',
			'home.lastCheck' => 'Посл. проверка',
			'home.filterAll' => 'Все',
			'home.filterActive' => 'Активные',
			'home.filterPriceDropped' => 'Подешевели',
			'home.filterTargetHit' => 'Цель достигнута',
			'home.filterErrors' => 'Ошибки',
			'home.filterPaused' => 'На паузе',
			'home.trackProduct' => 'Добавить товар',
			'home.trackFirstProduct' => 'Добавить первый товар',
			'home.resetFilters' => 'Сбросить фильтры',
			'home.emptyTitle' => 'Список отслеживания готов',
			'home.emptyBody' => 'Добавьте ссылку на магазин и нажмите на цену на странице для приватного отслеживания на устройстве.',
			'home.noMatchTitle' => 'Ничего не найдено',
			'home.noMatchBody' => 'Попробуйте сменить фильтры или сбросить выделение.',
			'home.checking' => 'Проверка...',
			'trackSheet.title' => 'Добавить товар',
			'trackSheet.subtitle' => 'Введите или вставьте ссылку на товар, чтобы загрузить страницу и выбрать цену.',
			'trackSheet.urlLabel' => 'URL товара',
			'trackSheet.pasteFromClipboard' => 'Вставить из буфера',
			'trackSheet.continueLabel' => 'Продолжить',
			'trackSheet.clearUrl' => 'Очистить URL',
			'trackSheet.invalidUrl' => 'Введите корректный http:// или https:// URL',
			'trackSheet.emptyClipboard' => 'Буфер обмена не содержит ссылки.',
			'settings.title' => 'Настройки',
			'settings.appearance' => 'Оформление',
			'settings.theme' => 'Тема',
			'settings.themeSystem' => 'Системная',
			'settings.themeLight' => 'Светлая',
			'settings.themeDark' => 'Тёмная',
			'settings.dynamicColors' => 'Динамические цвета',
			'settings.dynamicColorsSubtitle' => 'Подбирать цвета под обои при поддержке',
			'settings.accentTone' => 'Акцентный цвет',
			'settings.language' => 'Язык',
			'settings.displaySize' => 'Масштаб интерфейса (DPI)',
			'settings.displaySizeSubtitle' => 'Изменить размер всего интерфейса',
			'settings.trackingNotifications' => 'Отслеживание и уведомления',
			'settings.checkInterval' => 'Интервал проверки',
			'settings.defaultCurrency' => 'Валюта по умолчанию',
			'settings.lastBackgroundSweep' => 'Последняя фоновая проверка',
			'settings.noSweepYet' => 'Фоновых проверок ещё не было',
			'settings.headsUpPriceRises' => 'Всплывающие уведомления о росте цены',
			'settings.headsUpSubtitle' => 'Показывать приоритетные баннеры',
			'settings.desktopWebView' => 'Режим ПК в браузере',
			'settings.desktopWebViewSubtitle' => 'Использовать Chrome для ПК',
			'settings.adBlocker' => 'Блокировщик рекламы',
			'settings.quietHours' => 'Тихие часы',
			'settings.organizationApp' => 'Организация и приложение',
			'settings.manageTags' => 'Управление тегами',
			'settings.backupRestore' => 'Резервная копия и восстановление',
			'settings.recentlyDeleted' => 'Недавно удалённые',
			'settings.permissions' => 'Разрешения',
			'settings.aboutTrackUp' => 'О TrackUp',
			'settings.autoCheckUpdates' => 'Автоматическая проверка обновлений',
			'settings.autoCheckUpdatesSubtitle' => 'Проверять GitHub Releases при запуске приложения',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Отключать все оповещения с ${start} до ${end}',
			'settings.quietHoursSheetDesc' => 'Отключать все уведомления и высокоприоритетные будильники в этот период.',
			'settings.quietHoursStart' => 'Время начала',
			'settings.quietHoursEnd' => 'Время окончания',
			'settings.saveQuietHours' => 'Сохранить тихие часы',
			'settings.quietHoursAllowAlarms' => 'Разрешить высокоприоритетные будильники',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Включать полноэкранные сигналы даже в тихие часы',
			'permissions.title' => 'Разрешения',
			'permissions.refreshStatus' => 'Обновить статус',
			'permissions.priceDropNotifications' => 'Уведомления о снижении цены',
			'permissions.priceDropNotificationsDesc' => 'Позволяет TrackUp показывать баннеры при снижении цены или достижении цели.',
			'permissions.enableNotifications' => 'Включить уведомления',
			'permissions.granted' => 'Разрешено',
			'permissions.unrestrictedBackgroundChecks' => 'Фоновые проверки без ограничений',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Открывает настройки батареи Android для выбора режима «Без ограничений».',
			'permissions.openBatterySettings' => 'Настройки батареи',
			'permissions.unrestricted' => 'Без ограничений',
			'permissions.lastBackgroundSweep' => 'Последняя фоновая проверка',
			'permissions.openSystemSettings' => 'Системные настройки',
			'permissions.alarmsReminders' => 'Будильники и напоминания',
			'permissions.alarmsRemindersDesc' => 'Позволяет важным товарам сразу запускать сигнал тревоги (с учётом тихих часов).',
			'permissions.allowed' => 'Разрешено',
			'permissions.openAlarmSettings' => 'Открыть настройки будильников',
			'permissions.fullScreenAlarms' => 'Полноэкранные будильники',
			'permissions.fullScreenAlarmsDesc' => 'Позволяет показывать важные оповещения на весь экран поверх экрана блокировки и других приложений.',
			'permissions.openFullScreenAlarmSettings' => 'Открыть настройки полного экрана',
			'about.title' => 'О TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Полностью открытый приватный трекер цен, работающий на 100% на вашем устройстве. Без аккаунтов, рекламы и сбора данных.',
			'about.builtBy' => 'Автор: Бурхануддин Бохра',
			'about.version' => 'Версия',
			'about.diagnosticsDebug' => 'Диагностика и отладка',
			'about.sourceCode' => 'Исходный код',
			'about.releasesUpdates' => 'Релизы и обновления',
			'about.releasesSubtitle' => 'Новые APK на GitHub Releases',
			'about.reportBug' => 'Сообщить об ошибке или идее',
			'about.reportBugSubtitle' => 'Создать issue на GitHub',
			'about.license' => 'Лицензия',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'Лицензии открытого ПО',
			'about.openSourceLicensesSubtitle' => 'Сведения о сторонних пакетах',
			'about.openLinkError' => 'Не удалось открыть ссылку в браузере.',
			'about.checkForUpdates' => 'Проверить обновления',
			'about.checkingForUpdates' => 'Проверка GitHub Releases...',
			'about.upToDate' => 'У вас уже установлена последняя версия.',
			'about.updateCheckFailed' => 'Не удалось проверить обновления прямо сейчас.',
			'productDetails.current' => 'Текущая',
			'productDetails.target' => 'Цель',
			'productDetails.notSet' => 'Не задана',
			'productDetails.lowest' => ({required Object range}) => 'Мин. (${range})',
			'productDetails.highest' => ({required Object range}) => 'Макс. (${range})',
			'productDetails.priceHistory' => 'История цен',
			'productDetails.watchLog' => 'Журнал проверок',
			'productDetails.checkNow' => 'Проверить',
			'productDetails.clearLog' => 'Очистить журнал',
			'productDetails.watchLogCleared' => 'Журнал проверок очищен.',
			'update.title' => 'Доступно обновление',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Что нового',
			'update.noReleaseNotes' => 'Исправления ошибок и повышение производительности.',
			'update.updateNow' => 'Обновить сейчас',
			'update.downloadApk' => 'Скачать APK',
			'update.downloading' => ({required Object percent}) => 'Загрузка APK... ${percent}%',
			'update.verifyingSha256' => 'Проверка контрольной суммы SHA-256...',
			'update.startingInstaller' => 'Открытие установщика Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Сохранено в ${path}',
			'update.installPermissionNeeded' => 'Разрешите TrackUp установку обновлений в настройках Android, затем нажмите «Обновить сейчас» ещё раз.',
			'update.openSettings' => 'Открыть настройки',
			'update.skipVersion' => 'Пропустить эту версию',
			'update.viewOnGithub' => 'Открыть на GitHub',
			'update.cancelDownload' => 'Отмена',
			'update.downloadFailed' => ({required Object error}) => 'Ошибка обновления: ${error}',
			'alarm.title' => 'Будильник высокого приоритета',
			'alarm.subtitleDefault' => 'Запускать сигнал тревоги (с учётом тихих часов)',
			'alarm.subtitlePrice' => 'Сигнал при изменении цены (с учётом тихих часов)',
			'alarm.subtitleVisual' => 'Сигнал при заметном визуальном изменении (с учётом тихих часов)',
			'alarm.badge' => 'Будильник',
			'alarm.permissionSnackBar' => 'Разрешите «Будильники и напоминания» для TrackUp для надёжного срабатывания сигналов.',
			'visual.pickPrice' => 'Выбрать цену',
			'visual.trackVisual' => 'Визуально',
			'visual.badge' => 'Визуал',
			'visual.visualWatch' => 'Визуальный контроль',
			'visual.fullView' => 'Весь экран',
			'visual.cropRegion' => 'Область',
			'visual.cropHint' => 'Перетащите рамку или углы, чтобы выделить нужную область.',
			'visual.scrollHint' => 'Прокрутите к нужному разделу и сделайте снимок.',
			'visual.capturing' => 'Снимок...',
			'visual.captureAndTrack' => 'Снять и отслеживать',
			'visual.captureFailed' => 'Не удалось сделать снимок экрана. Попробуйте снова.',
			'visual.confirmTitle' => 'Отслеживание визуальных изменений',
			'visual.watchName' => 'Название',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Порог: ${percent}% визуального изменения',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Уведомлять при изменении не менее ${percent}% области.',
			'visual.thresholdLabel' => 'Порог визуального изменения',
			'visual.updateBaseline' => 'Обновить эталон',
			'visual.saveVisualWatch' => 'Сохранить наблюдение',
			'visual.recaptureArea' => 'Переснять страницу / область',
			'visual.recaptureShort' => 'Переснять',
			'visual.baseline' => 'Эталон',
			'visual.changedStatus' => ({required Object percent}) => 'Изменилось · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Без изменений · ${percent}%',
			'visual.modeLabel' => 'Режим',
			'visual.lastDiffLabel' => 'Разница',
			'visual.thresholdMetric' => 'Порог',
			'visual.statusLabel' => 'Статус',
			'visual.statusChanged' => 'Изменилось',
			'visual.statusUnchanged' => 'Без изменений',
			'visual.diffTab' => 'Сравнение',
			'visual.comparisonTitle' => 'Визуальное сравнение',
			'visual.viewOriginal' => 'Исходник',
			'visual.viewLatest' => 'Новое',
			'visual.viewBefore' => 'До',
			'visual.viewDiff' => 'Разница',
			'visual.noScreenshotYet' => 'Снимков пока нет.',
			'visual.noVisualChangeYet' => 'Визуальных изменений пока нет.',
			'visual.setAsBaseline' => 'Сделать эталоном',
			'visual.baselineUpdated' => 'Эталонный снимок обновлён.',
			'visual.logChanged' => 'Обнаружено визуальное изменение',
			'visual.logNoChangeSingle' => 'Без визуальных изменений',
			'visual.logNoChangeMany' => ({required Object count}) => 'Без визуальных изменений · ${count} проверок',
			'visual.notifBadge' => 'ВИЗУАЛ',
			'visual.notifDetail' => ({required Object percent}) => 'Визуальное изменение (+${percent}%)',
			_ => null,
		};
	}
}
