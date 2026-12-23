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
class TranslationsEs extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsEs _root = this; // ignore: unused_field

	@override 
	TranslationsEs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$es common = _Translations$common$es._(_root);
	@override late final _Translations$languagePicker$es languagePicker = _Translations$languagePicker$es._(_root);
	@override late final _Translations$onboarding$es onboarding = _Translations$onboarding$es._(_root);
	@override late final _Translations$home$es home = _Translations$home$es._(_root);
	@override late final _Translations$trackSheet$es trackSheet = _Translations$trackSheet$es._(_root);
	@override late final _Translations$settings$es settings = _Translations$settings$es._(_root);
	@override late final _Translations$permissions$es permissions = _Translations$permissions$es._(_root);
	@override late final _Translations$about$es about = _Translations$about$es._(_root);
	@override late final _Translations$productDetails$es productDetails = _Translations$productDetails$es._(_root);
	@override late final _Translations$update$es update = _Translations$update$es._(_root);
	@override late final _Translations$alarm$es alarm = _Translations$alarm$es._(_root);
	@override late final _Translations$visual$es visual = _Translations$visual$es._(_root);
}

// Path: common
class _Translations$common$es extends Translations$common$en {
	_Translations$common$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Cancelar';
	@override String get save => 'Guardar';
	@override String get continueLabel => 'Continuar';
	@override String get close => 'Cerrar';
	@override String get search => 'Buscar';
	@override String get clear => 'Limpiar';
	@override String get done => 'Listo';
	@override String get reset => 'Restablecer';
	@override String get paste => 'Pegar';
}

// Path: languagePicker
class _Translations$languagePicker$es extends Translations$languagePicker$en {
	_Translations$languagePicker$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seleccionar idioma';
	@override String get searchHint => 'Buscar idioma o región...';
	@override String get defaultBadge => 'Predeterminado';
}

// Path: onboarding
class _Translations$onboarding$es extends Translations$onboarding$en {
	_Translations$onboarding$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Omitir';
	@override String get next => 'Siguiente';
	@override String get getStarted => 'Comenzar';
	@override String get languageTitle => 'Elige tu idioma';
	@override String get languageBody => 'Selecciona tu idioma preferido para TrackUp. El inglés está configurado por defecto y puedes cambiarlo en Ajustes cuando quieras.';
	@override String get chooseLanguage => 'Cambiar idioma';
	@override String get privateTitle => 'Privado por diseño';
	@override String get privateBody => 'La extracción de precios, detección de anomalías y el historial se quedan en tu dispositivo — sin cuentas ni servidores externos.';
	@override String get pickerTitle => 'Toca cualquier precio en cualquier tienda';
	@override String get pickerBody => 'Navega dentro de TrackUp, cierra avisos de cookies automáticamente y toca el precio para empezar a seguirlo.';
	@override String get chartsTitle => 'Gráficos inteligentes y protección';
	@override String get chartsBody => 'Explora tendencias de 365 días y metas de precio mientras las bajadas sospechosas se verifican automáticamente.';
	@override String get alertsTitle => 'Alertas al instante y horas de silencio';
	@override String get alertsBody => 'Recibe avisos cuando bajen los precios, alcancen tu objetivo o vuelvan a tener stock — con horas de silencio.';
	@override String get openSourceTitle => '100% Open Source e Ilimitado';
	@override String get openSourceBody => 'Sin suscripciones, sin muros de pago, sin anuncios y sin límites. Todas las funciones de TrackUp son gratuitas.';
	@override String get notificationsTitle => 'Permitir alertas de bajada';
	@override String get notificationsBody => 'Activa las notificaciones para que TrackUp te avise al instante cuando baje un precio o alcance tu objetivo.';
	@override String get allowNotifications => 'Permitir notificaciones';
	@override String get notificationsEnabled => 'Notificaciones activadas';
	@override String get batteryTitle => 'Comprobaciones en segundo plano sin restricciones';
	@override String get batteryBody => 'Configura TrackUp en «Sin restricciones» dentro de la optimización de batería de Android para asegurar el seguimiento.';
	@override String get openBatterySettings => 'Abrir ajustes de batería';
	@override String get batteryUnrestricted => 'Batería sin restricciones';
}

// Path: home
class _Translations$home$es extends Translations$home$en {
	_Translations$home$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Vista carpetas';
	@override String get listView => 'Vista lista';
	@override String get sortWatchlist => 'Ordenar lista';
	@override String get notifications => 'Notificaciones';
	@override String get settings => 'Ajustes';
	@override String get search => 'Buscar';
	@override String get clearSelection => 'Limpiar selección';
	@override String get backToFolders => 'Volver a carpetas';
	@override String get selectAll => 'Seleccionar todo';
	@override String get pauseSelected => 'Pausar selección';
	@override String get resumeSelected => 'Reanudar selección';
	@override String get deleteSelected => 'Eliminar selección';
	@override String get totalSaved => 'Total ahorrado';
	@override String get checkAll => 'Comprobar todo';
	@override String get tracked => 'Seguidos';
	@override String get priceDrops => 'Bajadas';
	@override String get lastCheck => 'Última comp.';
	@override String get filterAll => 'Todos';
	@override String get filterActive => 'Activos';
	@override String get filterPriceDropped => 'Bajó de precio';
	@override String get filterTargetHit => 'Meta alcanzada';
	@override String get filterErrors => 'Errores';
	@override String get filterPaused => 'Pausados';
	@override String get trackProduct => 'Seguir producto';
	@override String get trackFirstProduct => 'Seguir primer producto';
	@override String get resetFilters => 'Restablecer filtros';
	@override String get emptyTitle => 'Tu lista está lista';
	@override String get emptyBody => 'Añade cualquier enlace de tienda y toca el precio en la página para iniciar el seguimiento privado en tu dispositivo.';
	@override String get noMatchTitle => 'Sin elementos coincidentes';
	@override String get noMatchBody => 'Prueba a cambiar los filtros o limpiar tu selección.';
	@override String get checking => 'Comprobando...';
}

// Path: trackSheet
class _Translations$trackSheet$es extends Translations$trackSheet$en {
	_Translations$trackSheet$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Seguir producto';
	@override String get subtitle => 'Escribe o pega el enlace de cualquier tienda para cargar la página y elegir el precio.';
	@override String get urlLabel => 'URL del producto';
	@override String get pasteFromClipboard => 'Pegar del portapapeles';
	@override String get continueLabel => 'Continuar';
	@override String get clearUrl => 'Limpiar URL';
	@override String get invalidUrl => 'Introduce una URL http:// o https:// válida';
	@override String get emptyClipboard => 'El portapapeles no contiene ningún enlace.';
}

// Path: settings
class _Translations$settings$es extends Translations$settings$en {
	_Translations$settings$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajustes';
	@override String get appearance => 'Apariencia';
	@override String get theme => 'Tema';
	@override String get themeSystem => 'Sistema';
	@override String get themeLight => 'Claro';
	@override String get themeDark => 'Oscuro';
	@override String get dynamicColors => 'Colores dinámicos';
	@override String get dynamicColorsSubtitle => 'Usar la paleta del fondo si es compatible';
	@override String get accentTone => 'Tono de acento';
	@override String get language => 'Idioma';
	@override String get displaySize => 'Tamaño de pantalla (DPI)';
	@override String get displaySizeSubtitle => 'Cambiar escala de toda la interfaz';
	@override String get trackingNotifications => 'Seguimiento y notificaciones';
	@override String get checkInterval => 'Intervalo de revisión';
	@override String get defaultCurrency => 'Moneda predeterminada';
	@override String get lastBackgroundSweep => 'Último barrido en segundo plano';
	@override String get noSweepYet => 'Sin barridos registrados aún';
	@override String get headsUpPriceRises => 'Avisos emergentes si sube el precio';
	@override String get headsUpSubtitle => 'Mostrar banners prioritarios';
	@override String get desktopWebView => 'Vista escritorio predeterminada';
	@override String get desktopWebViewSubtitle => 'Usar Chrome User-Agent de escritorio';
	@override String get adBlocker => 'Bloqueador de anuncios';
	@override String get quietHours => 'Horas silenciosas';
	@override String get organizationApp => 'Organización y aplicación';
	@override String get manageTags => 'Gestionar etiquetas';
	@override String get backupRestore => 'Copia y restauración';
	@override String get recentlyDeleted => 'Eliminados recientemente';
	@override String get permissions => 'Permisos';
	@override String get aboutTrackUp => 'Acerca de TrackUp';
	@override String get autoCheckUpdates => 'Buscar actualizaciones automáticamente';
	@override String get autoCheckUpdatesSubtitle => 'Comprobar GitHub Releases al abrir la app';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Silenciar todas las alertas de ${start} a ${end}';
	@override String get quietHoursSheetDesc => 'Silenciar todas las notificaciones y alarmas de alta prioridad durante este horario.';
	@override String get quietHoursStart => 'Hora de inicio';
	@override String get quietHoursEnd => 'Hora de fin';
	@override String get saveQuietHours => 'Guardar horas de silencio';
	@override String get quietHoursAllowAlarms => 'Permitir alarmas de alta prioridad';
	@override String get quietHoursAllowAlarmsSubtitle => 'Seguir activando alarmas a pantalla completa durante las horas de silencio';
}

// Path: permissions
class _Translations$permissions$es extends Translations$permissions$en {
	_Translations$permissions$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Permisos';
	@override String get refreshStatus => 'Actualizar estado';
	@override String get priceDropNotifications => 'Notificaciones de bajada';
	@override String get priceDropNotificationsDesc => 'Permite a TrackUp mostrar alertas cuando bajen los precios o alcancen tu meta.';
	@override String get enableNotifications => 'Activar notificaciones';
	@override String get granted => 'Concedido';
	@override String get unrestrictedBackgroundChecks => 'Comprobaciones sin restricciones';
	@override String get unrestrictedBackgroundChecksDesc => 'Abre los ajustes de batería de Android para poner TrackUp en Sin restricciones.';
	@override String get openBatterySettings => 'Abrir ajustes de batería';
	@override String get unrestricted => 'Sin restricciones';
	@override String get lastBackgroundSweep => 'Último barrido en segundo plano';
	@override String get openSystemSettings => 'Abrir ajustes del sistema';
	@override String get alarmsReminders => 'Alarmas y recordatorios';
	@override String get alarmsRemindersDesc => 'Permite que los artículos de alta prioridad activen alarmas al instante (respeta las horas de silencio).';
	@override String get allowed => 'Permitido';
	@override String get openAlarmSettings => 'Abrir ajustes de alarma';
	@override String get fullScreenAlarms => 'Alarmas a pantalla completa';
	@override String get fullScreenAlarmsDesc => 'Permite que las alarmas de alta prioridad aparezcan a pantalla completa en la pantalla de bloqueo y sobre otras apps.';
	@override String get openFullScreenAlarmSettings => 'Abrir ajustes de pantalla completa';
}

// Path: about
class _Translations$about$es extends Translations$about$en {
	_Translations$about$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Acerca de TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Un rastreador de precios privado y de código abierto que funciona 100% en tu dispositivo. Sin cuentas, anuncios ni recolección de datos.';
	@override String get builtBy => 'Creado por Burhanuddin Bohra';
	@override String get version => 'Versión';
	@override String get diagnosticsDebug => 'Diagnósticos y depuración';
	@override String get sourceCode => 'Código fuente';
	@override String get releasesUpdates => 'Versiones y actualizaciones';
	@override String get releasesSubtitle => 'Ver nuevos APK en GitHub Releases';
	@override String get reportBug => 'Reportar un error o sugerir';
	@override String get reportBugSubtitle => 'Abrir una issue en GitHub';
	@override String get license => 'Licencia';
	@override String get licenseSubtitle => 'Licencia Apache 2.0';
	@override String get openSourceLicenses => 'Licencias de código abierto';
	@override String get openSourceLicensesSubtitle => 'Ver avisos de paquetes de terceros';
	@override String get openLinkError => 'No se pudo abrir el enlace en el navegador.';
	@override String get checkForUpdates => 'Buscar actualizaciones';
	@override String get checkingForUpdates => 'Consultando GitHub Releases...';
	@override String get upToDate => 'Ya tienes la última versión instalada.';
	@override String get updateCheckFailed => 'No se pudieron comprobar las actualizaciones ahora.';
}

// Path: productDetails
class _Translations$productDetails$es extends Translations$productDetails$en {
	_Translations$productDetails$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get current => 'Actual';
	@override String get target => 'Objetivo';
	@override String get notSet => 'Sin definir';
	@override String lowest({required Object range}) => 'Mínimo (${range})';
	@override String highest({required Object range}) => 'Máximo (${range})';
	@override String get priceHistory => 'Historial de precios';
	@override String get watchLog => 'Registro de vigilancia';
	@override String get checkNow => 'Comprobar';
	@override String get clearLog => 'Limpiar registro';
	@override String get watchLogCleared => 'Registro de vigilancia limpiado.';
}

// Path: update
class _Translations$update$es extends Translations$update$en {
	_Translations$update$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Actualización disponible';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Novedades';
	@override String get noReleaseNotes => 'Correcciones de errores y mejoras de rendimiento.';
	@override String get updateNow => 'Actualizar ahora';
	@override String get downloadApk => 'Descargar APK';
	@override String downloading({required Object percent}) => 'Descargando APK... ${percent}%';
	@override String get verifyingSha256 => 'Verificando suma SHA-256...';
	@override String get startingInstaller => 'Abriendo el instalador de Android...';
	@override String savedToDownloads({required Object path}) => 'Guardado en ${path}';
	@override String get installPermissionNeeded => 'Permite que TrackUp instale actualizaciones en los ajustes de Android y vuelve a tocar Actualizar ahora.';
	@override String get openSettings => 'Abrir ajustes';
	@override String get skipVersion => 'Omitir esta versión';
	@override String get viewOnGithub => 'Ver en GitHub';
	@override String get cancelDownload => 'Cancelar';
	@override String downloadFailed({required Object error}) => 'Error al actualizar: ${error}';
}

// Path: alarm
class _Translations$alarm$es extends Translations$alarm$en {
	_Translations$alarm$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alarma de alta prioridad';
	@override String get subtitleDefault => 'Activar alerta tipo alarma (respeta las horas de silencio)';
	@override String get subtitlePrice => 'Alarma ante cambios de precio (respeta las horas de silencio)';
	@override String get subtitleVisual => 'Alarma ante cambio visual importante (respeta las horas de silencio)';
	@override String get badge => 'Alarma';
	@override String get permissionSnackBar => 'Permite «Alarmas y recordatorios» para TrackUp para que las alarmas prioritarias suenen siempre.';
}

// Path: visual
class _Translations$visual$es extends Translations$visual$en {
	_Translations$visual$es._(TranslationsEs root) : this._root = root, super.internal(root);

	final TranslationsEs _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Elegir precio';
	@override String get trackVisual => 'Seguimiento visual';
	@override String get badge => 'Visual';
	@override String get visualWatch => 'Seguimiento visual';
	@override String get fullView => 'Vista completa';
	@override String get cropRegion => 'Recortar región';
	@override String get cropHint => 'Arrastra el recuadro o las esquinas para elegir el área.';
	@override String get scrollHint => 'Desplázate a la sección que quieras vigilar y captura.';
	@override String get capturing => 'Capturando...';
	@override String get captureAndTrack => 'Capturar y seguir';
	@override String get captureFailed => 'No se pudo capturar la pantalla. Inténtalo de nuevo.';
	@override String get confirmTitle => 'Seguir cambios visuales';
	@override String get watchName => 'Nombre';
	@override String alertThresholdTitle({required Object percent}) => 'Umbral de alerta: ${percent}% de cambio visual';
	@override String alertThresholdSubtitle({required Object percent}) => 'Avisar cuando cambie al menos el ${percent}% del área capturada.';
	@override String get thresholdLabel => 'Umbral de cambio visual';
	@override String get updateBaseline => 'Actualizar referencia';
	@override String get saveVisualWatch => 'Guardar seguimiento visual';
	@override String get recaptureArea => 'Volver a capturar página / región';
	@override String get recaptureShort => 'Recapturar';
	@override String get baseline => 'Referencia';
	@override String changedStatus({required Object percent}) => 'Cambió · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Sin cambios · ${percent}%';
	@override String get modeLabel => 'Modo';
	@override String get lastDiffLabel => 'Última dif.';
	@override String get thresholdMetric => 'Umbral';
	@override String get statusLabel => 'Estado';
	@override String get statusChanged => 'Cambió';
	@override String get statusUnchanged => 'Sin cambios';
	@override String get diffTab => 'Dif. visual';
	@override String get comparisonTitle => 'Comparación visual';
	@override String get viewOriginal => 'Original';
	@override String get viewLatest => 'Última';
	@override String get viewBefore => 'Antes';
	@override String get viewDiff => 'Diferencia';
	@override String get noScreenshotYet => 'Aún no hay captura de pantalla.';
	@override String get noVisualChangeYet => 'Aún no se registran cambios visuales.';
	@override String get setAsBaseline => 'Usar como referencia';
	@override String get baselineUpdated => 'Captura de referencia actualizada.';
	@override String get logChanged => 'Cambio visual detectado';
	@override String get logNoChangeSingle => 'Sin cambios visuales';
	@override String logNoChangeMany({required Object count}) => 'Sin cambios visuales · ${count} revisiones';
	@override String get notifBadge => 'VISUAL';
	@override String notifDetail({required Object percent}) => 'Cambio visual (+${percent}%)';
}

/// The flat map containing all translations for locale <es>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Cancelar',
			'common.save' => 'Guardar',
			'common.continueLabel' => 'Continuar',
			'common.close' => 'Cerrar',
			'common.search' => 'Buscar',
			'common.clear' => 'Limpiar',
			'common.done' => 'Listo',
			'common.reset' => 'Restablecer',
			'common.paste' => 'Pegar',
			'languagePicker.title' => 'Seleccionar idioma',
			'languagePicker.searchHint' => 'Buscar idioma o región...',
			'languagePicker.defaultBadge' => 'Predeterminado',
			'onboarding.skip' => 'Omitir',
			'onboarding.next' => 'Siguiente',
			'onboarding.getStarted' => 'Comenzar',
			'onboarding.languageTitle' => 'Elige tu idioma',
			'onboarding.languageBody' => 'Selecciona tu idioma preferido para TrackUp. El inglés está configurado por defecto y puedes cambiarlo en Ajustes cuando quieras.',
			'onboarding.chooseLanguage' => 'Cambiar idioma',
			'onboarding.privateTitle' => 'Privado por diseño',
			'onboarding.privateBody' => 'La extracción de precios, detección de anomalías y el historial se quedan en tu dispositivo — sin cuentas ni servidores externos.',
			'onboarding.pickerTitle' => 'Toca cualquier precio en cualquier tienda',
			'onboarding.pickerBody' => 'Navega dentro de TrackUp, cierra avisos de cookies automáticamente y toca el precio para empezar a seguirlo.',
			'onboarding.chartsTitle' => 'Gráficos inteligentes y protección',
			'onboarding.chartsBody' => 'Explora tendencias de 365 días y metas de precio mientras las bajadas sospechosas se verifican automáticamente.',
			'onboarding.alertsTitle' => 'Alertas al instante y horas de silencio',
			'onboarding.alertsBody' => 'Recibe avisos cuando bajen los precios, alcancen tu objetivo o vuelvan a tener stock — con horas de silencio.',
			'onboarding.openSourceTitle' => '100% Open Source e Ilimitado',
			'onboarding.openSourceBody' => 'Sin suscripciones, sin muros de pago, sin anuncios y sin límites. Todas las funciones de TrackUp son gratuitas.',
			'onboarding.notificationsTitle' => 'Permitir alertas de bajada',
			'onboarding.notificationsBody' => 'Activa las notificaciones para que TrackUp te avise al instante cuando baje un precio o alcance tu objetivo.',
			'onboarding.allowNotifications' => 'Permitir notificaciones',
			'onboarding.notificationsEnabled' => 'Notificaciones activadas',
			'onboarding.batteryTitle' => 'Comprobaciones en segundo plano sin restricciones',
			'onboarding.batteryBody' => 'Configura TrackUp en «Sin restricciones» dentro de la optimización de batería de Android para asegurar el seguimiento.',
			'onboarding.openBatterySettings' => 'Abrir ajustes de batería',
			'onboarding.batteryUnrestricted' => 'Batería sin restricciones',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Vista carpetas',
			'home.listView' => 'Vista lista',
			'home.sortWatchlist' => 'Ordenar lista',
			'home.notifications' => 'Notificaciones',
			'home.settings' => 'Ajustes',
			'home.search' => 'Buscar',
			'home.clearSelection' => 'Limpiar selección',
			'home.backToFolders' => 'Volver a carpetas',
			'home.selectAll' => 'Seleccionar todo',
			'home.pauseSelected' => 'Pausar selección',
			'home.resumeSelected' => 'Reanudar selección',
			'home.deleteSelected' => 'Eliminar selección',
			'home.totalSaved' => 'Total ahorrado',
			'home.checkAll' => 'Comprobar todo',
			'home.tracked' => 'Seguidos',
			'home.priceDrops' => 'Bajadas',
			'home.lastCheck' => 'Última comp.',
			'home.filterAll' => 'Todos',
			'home.filterActive' => 'Activos',
			'home.filterPriceDropped' => 'Bajó de precio',
			'home.filterTargetHit' => 'Meta alcanzada',
			'home.filterErrors' => 'Errores',
			'home.filterPaused' => 'Pausados',
			'home.trackProduct' => 'Seguir producto',
			'home.trackFirstProduct' => 'Seguir primer producto',
			'home.resetFilters' => 'Restablecer filtros',
			'home.emptyTitle' => 'Tu lista está lista',
			'home.emptyBody' => 'Añade cualquier enlace de tienda y toca el precio en la página para iniciar el seguimiento privado en tu dispositivo.',
			'home.noMatchTitle' => 'Sin elementos coincidentes',
			'home.noMatchBody' => 'Prueba a cambiar los filtros o limpiar tu selección.',
			'home.checking' => 'Comprobando...',
			'trackSheet.title' => 'Seguir producto',
			'trackSheet.subtitle' => 'Escribe o pega el enlace de cualquier tienda para cargar la página y elegir el precio.',
			'trackSheet.urlLabel' => 'URL del producto',
			'trackSheet.pasteFromClipboard' => 'Pegar del portapapeles',
			'trackSheet.continueLabel' => 'Continuar',
			'trackSheet.clearUrl' => 'Limpiar URL',
			'trackSheet.invalidUrl' => 'Introduce una URL http:// o https:// válida',
			'trackSheet.emptyClipboard' => 'El portapapeles no contiene ningún enlace.',
			'settings.title' => 'Ajustes',
			'settings.appearance' => 'Apariencia',
			'settings.theme' => 'Tema',
			'settings.themeSystem' => 'Sistema',
			'settings.themeLight' => 'Claro',
			'settings.themeDark' => 'Oscuro',
			'settings.dynamicColors' => 'Colores dinámicos',
			'settings.dynamicColorsSubtitle' => 'Usar la paleta del fondo si es compatible',
			'settings.accentTone' => 'Tono de acento',
			'settings.language' => 'Idioma',
			'settings.displaySize' => 'Tamaño de pantalla (DPI)',
			'settings.displaySizeSubtitle' => 'Cambiar escala de toda la interfaz',
			'settings.trackingNotifications' => 'Seguimiento y notificaciones',
			'settings.checkInterval' => 'Intervalo de revisión',
			'settings.defaultCurrency' => 'Moneda predeterminada',
			'settings.lastBackgroundSweep' => 'Último barrido en segundo plano',
			'settings.noSweepYet' => 'Sin barridos registrados aún',
			'settings.headsUpPriceRises' => 'Avisos emergentes si sube el precio',
			'settings.headsUpSubtitle' => 'Mostrar banners prioritarios',
			'settings.desktopWebView' => 'Vista escritorio predeterminada',
			'settings.desktopWebViewSubtitle' => 'Usar Chrome User-Agent de escritorio',
			'settings.adBlocker' => 'Bloqueador de anuncios',
			'settings.quietHours' => 'Horas silenciosas',
			'settings.organizationApp' => 'Organización y aplicación',
			'settings.manageTags' => 'Gestionar etiquetas',
			'settings.backupRestore' => 'Copia y restauración',
			'settings.recentlyDeleted' => 'Eliminados recientemente',
			'settings.permissions' => 'Permisos',
			'settings.aboutTrackUp' => 'Acerca de TrackUp',
			'settings.autoCheckUpdates' => 'Buscar actualizaciones automáticamente',
			'settings.autoCheckUpdatesSubtitle' => 'Comprobar GitHub Releases al abrir la app',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Silenciar todas las alertas de ${start} a ${end}',
			'settings.quietHoursSheetDesc' => 'Silenciar todas las notificaciones y alarmas de alta prioridad durante este horario.',
			'settings.quietHoursStart' => 'Hora de inicio',
			'settings.quietHoursEnd' => 'Hora de fin',
			'settings.saveQuietHours' => 'Guardar horas de silencio',
			'settings.quietHoursAllowAlarms' => 'Permitir alarmas de alta prioridad',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Seguir activando alarmas a pantalla completa durante las horas de silencio',
			'permissions.title' => 'Permisos',
			'permissions.refreshStatus' => 'Actualizar estado',
			'permissions.priceDropNotifications' => 'Notificaciones de bajada',
			'permissions.priceDropNotificationsDesc' => 'Permite a TrackUp mostrar alertas cuando bajen los precios o alcancen tu meta.',
			'permissions.enableNotifications' => 'Activar notificaciones',
			'permissions.granted' => 'Concedido',
			'permissions.unrestrictedBackgroundChecks' => 'Comprobaciones sin restricciones',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Abre los ajustes de batería de Android para poner TrackUp en Sin restricciones.',
			'permissions.openBatterySettings' => 'Abrir ajustes de batería',
			'permissions.unrestricted' => 'Sin restricciones',
			'permissions.lastBackgroundSweep' => 'Último barrido en segundo plano',
			'permissions.openSystemSettings' => 'Abrir ajustes del sistema',
			'permissions.alarmsReminders' => 'Alarmas y recordatorios',
			'permissions.alarmsRemindersDesc' => 'Permite que los artículos de alta prioridad activen alarmas al instante (respeta las horas de silencio).',
			'permissions.allowed' => 'Permitido',
			'permissions.openAlarmSettings' => 'Abrir ajustes de alarma',
			'permissions.fullScreenAlarms' => 'Alarmas a pantalla completa',
			'permissions.fullScreenAlarmsDesc' => 'Permite que las alarmas de alta prioridad aparezcan a pantalla completa en la pantalla de bloqueo y sobre otras apps.',
			'permissions.openFullScreenAlarmSettings' => 'Abrir ajustes de pantalla completa',
			'about.title' => 'Acerca de TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Un rastreador de precios privado y de código abierto que funciona 100% en tu dispositivo. Sin cuentas, anuncios ni recolección de datos.',
			'about.builtBy' => 'Creado por Burhanuddin Bohra',
			'about.version' => 'Versión',
			'about.diagnosticsDebug' => 'Diagnósticos y depuración',
			'about.sourceCode' => 'Código fuente',
			'about.releasesUpdates' => 'Versiones y actualizaciones',
			'about.releasesSubtitle' => 'Ver nuevos APK en GitHub Releases',
			'about.reportBug' => 'Reportar un error o sugerir',
			'about.reportBugSubtitle' => 'Abrir una issue en GitHub',
			'about.license' => 'Licencia',
			'about.licenseSubtitle' => 'Licencia Apache 2.0',
			'about.openSourceLicenses' => 'Licencias de código abierto',
			'about.openSourceLicensesSubtitle' => 'Ver avisos de paquetes de terceros',
			'about.openLinkError' => 'No se pudo abrir el enlace en el navegador.',
			'about.checkForUpdates' => 'Buscar actualizaciones',
			'about.checkingForUpdates' => 'Consultando GitHub Releases...',
			'about.upToDate' => 'Ya tienes la última versión instalada.',
			'about.updateCheckFailed' => 'No se pudieron comprobar las actualizaciones ahora.',
			'productDetails.current' => 'Actual',
			'productDetails.target' => 'Objetivo',
			'productDetails.notSet' => 'Sin definir',
			'productDetails.lowest' => ({required Object range}) => 'Mínimo (${range})',
			'productDetails.highest' => ({required Object range}) => 'Máximo (${range})',
			'productDetails.priceHistory' => 'Historial de precios',
			'productDetails.watchLog' => 'Registro de vigilancia',
			'productDetails.checkNow' => 'Comprobar',
			'productDetails.clearLog' => 'Limpiar registro',
			'productDetails.watchLogCleared' => 'Registro de vigilancia limpiado.',
			'update.title' => 'Actualización disponible',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Novedades',
			'update.noReleaseNotes' => 'Correcciones de errores y mejoras de rendimiento.',
			'update.updateNow' => 'Actualizar ahora',
			'update.downloadApk' => 'Descargar APK',
			'update.downloading' => ({required Object percent}) => 'Descargando APK... ${percent}%',
			'update.verifyingSha256' => 'Verificando suma SHA-256...',
			'update.startingInstaller' => 'Abriendo el instalador de Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Guardado en ${path}',
			'update.installPermissionNeeded' => 'Permite que TrackUp instale actualizaciones en los ajustes de Android y vuelve a tocar Actualizar ahora.',
			'update.openSettings' => 'Abrir ajustes',
			'update.skipVersion' => 'Omitir esta versión',
			'update.viewOnGithub' => 'Ver en GitHub',
			'update.cancelDownload' => 'Cancelar',
			'update.downloadFailed' => ({required Object error}) => 'Error al actualizar: ${error}',
			'alarm.title' => 'Alarma de alta prioridad',
			'alarm.subtitleDefault' => 'Activar alerta tipo alarma (respeta las horas de silencio)',
			'alarm.subtitlePrice' => 'Alarma ante cambios de precio (respeta las horas de silencio)',
			'alarm.subtitleVisual' => 'Alarma ante cambio visual importante (respeta las horas de silencio)',
			'alarm.badge' => 'Alarma',
			'alarm.permissionSnackBar' => 'Permite «Alarmas y recordatorios» para TrackUp para que las alarmas prioritarias suenen siempre.',
			'visual.pickPrice' => 'Elegir precio',
			'visual.trackVisual' => 'Seguimiento visual',
			'visual.badge' => 'Visual',
			'visual.visualWatch' => 'Seguimiento visual',
			'visual.fullView' => 'Vista completa',
			'visual.cropRegion' => 'Recortar región',
			'visual.cropHint' => 'Arrastra el recuadro o las esquinas para elegir el área.',
			'visual.scrollHint' => 'Desplázate a la sección que quieras vigilar y captura.',
			'visual.capturing' => 'Capturando...',
			'visual.captureAndTrack' => 'Capturar y seguir',
			'visual.captureFailed' => 'No se pudo capturar la pantalla. Inténtalo de nuevo.',
			'visual.confirmTitle' => 'Seguir cambios visuales',
			'visual.watchName' => 'Nombre',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Umbral de alerta: ${percent}% de cambio visual',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Avisar cuando cambie al menos el ${percent}% del área capturada.',
			'visual.thresholdLabel' => 'Umbral de cambio visual',
			'visual.updateBaseline' => 'Actualizar referencia',
			'visual.saveVisualWatch' => 'Guardar seguimiento visual',
			'visual.recaptureArea' => 'Volver a capturar página / región',
			'visual.recaptureShort' => 'Recapturar',
			'visual.baseline' => 'Referencia',
			'visual.changedStatus' => ({required Object percent}) => 'Cambió · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Sin cambios · ${percent}%',
			'visual.modeLabel' => 'Modo',
			'visual.lastDiffLabel' => 'Última dif.',
			'visual.thresholdMetric' => 'Umbral',
			'visual.statusLabel' => 'Estado',
			'visual.statusChanged' => 'Cambió',
			'visual.statusUnchanged' => 'Sin cambios',
			'visual.diffTab' => 'Dif. visual',
			'visual.comparisonTitle' => 'Comparación visual',
			'visual.viewOriginal' => 'Original',
			'visual.viewLatest' => 'Última',
			'visual.viewBefore' => 'Antes',
			'visual.viewDiff' => 'Diferencia',
			'visual.noScreenshotYet' => 'Aún no hay captura de pantalla.',
			'visual.noVisualChangeYet' => 'Aún no se registran cambios visuales.',
			'visual.setAsBaseline' => 'Usar como referencia',
			'visual.baselineUpdated' => 'Captura de referencia actualizada.',
			'visual.logChanged' => 'Cambio visual detectado',
			'visual.logNoChangeSingle' => 'Sin cambios visuales',
			'visual.logNoChangeMany' => ({required Object count}) => 'Sin cambios visuales · ${count} revisiones',
			'visual.notifBadge' => 'VISUAL',
			'visual.notifDetail' => ({required Object percent}) => 'Cambio visual (+${percent}%)',
			_ => null,
		};
	}
}
