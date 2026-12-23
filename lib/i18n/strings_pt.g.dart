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
class TranslationsPt extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pt,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pt>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsPt _root = this; // ignore: unused_field

	@override 
	TranslationsPt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPt(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$pt common = _Translations$common$pt._(_root);
	@override late final _Translations$languagePicker$pt languagePicker = _Translations$languagePicker$pt._(_root);
	@override late final _Translations$onboarding$pt onboarding = _Translations$onboarding$pt._(_root);
	@override late final _Translations$home$pt home = _Translations$home$pt._(_root);
	@override late final _Translations$trackSheet$pt trackSheet = _Translations$trackSheet$pt._(_root);
	@override late final _Translations$settings$pt settings = _Translations$settings$pt._(_root);
	@override late final _Translations$permissions$pt permissions = _Translations$permissions$pt._(_root);
	@override late final _Translations$about$pt about = _Translations$about$pt._(_root);
	@override late final _Translations$productDetails$pt productDetails = _Translations$productDetails$pt._(_root);
	@override late final _Translations$update$pt update = _Translations$update$pt._(_root);
	@override late final _Translations$alarm$pt alarm = _Translations$alarm$pt._(_root);
	@override late final _Translations$visual$pt visual = _Translations$visual$pt._(_root);
}

// Path: common
class _Translations$common$pt extends Translations$common$en {
	_Translations$common$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Cancelar';
	@override String get save => 'Salvar';
	@override String get continueLabel => 'Continuar';
	@override String get close => 'Fechar';
	@override String get search => 'Buscar';
	@override String get clear => 'Limpar';
	@override String get done => 'Concluído';
	@override String get reset => 'Redefinir';
	@override String get paste => 'Colar';
}

// Path: languagePicker
class _Translations$languagePicker$pt extends Translations$languagePicker$en {
	_Translations$languagePicker$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Selecionar idioma';
	@override String get searchHint => 'Buscar idioma ou região...';
	@override String get defaultBadge => 'Padrão';
}

// Path: onboarding
class _Translations$onboarding$pt extends Translations$onboarding$en {
	_Translations$onboarding$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Pular';
	@override String get next => 'Próximo';
	@override String get getStarted => 'Começar';
	@override String get languageTitle => 'Escolha seu idioma';
	@override String get languageBody => 'Selecione o idioma de sua preferência para o TrackUp. O inglês vem por padrão e você pode alterar quando quiser nas Configurações.';
	@override String get chooseLanguage => 'Alterar idioma';
	@override String get privateTitle => 'Privado por natureza';
	@override String get privateBody => 'Extração de preços, detecção de anomalias e histórico ficam estritamente no seu dispositivo — sem contas ou servidores externos.';
	@override String get pickerTitle => 'Toque em qualquer preço da loja';
	@override String get pickerBody => 'Navegue direto no TrackUp, dispense avisos de cookies automaticamente e toque no preço para monitorar.';
	@override String get chartsTitle => 'Gráficos inteligentes e proteção';
	@override String get chartsBody => 'Explore tendências de 365 dias e metas de preço enquanto quedas suspeitas são verificadas automaticamente.';
	@override String get alertsTitle => 'Alertas instantâneos e modo silêncio';
	@override String get alertsBody => 'Receba alertas quando o preço cair, atingir sua meta ou voltar ao estoque — com horários silenciosos.';
	@override String get openSourceTitle => '100% Open Source e Ilimitado';
	@override String get openSourceBody => 'Sem assinaturas, sem paywalls, sem anúncios e sem limites de itens. Todos os recursos do TrackUp são gratuitos.';
	@override String get notificationsTitle => 'Permitir alertas de queda de preço';
	@override String get notificationsBody => 'Ative as notificações para o TrackUp avisar na hora em que o preço cair, atingir sua meta ou voltar ao estoque.';
	@override String get allowNotifications => 'Permitir notificações';
	@override String get notificationsEnabled => 'Notificações ativadas';
	@override String get batteryTitle => 'Verificações em segundo plano sem restrições';
	@override String get batteryBody => 'Defina o TrackUp como Sem restrições na otimização de bateria do Android para manter as verificações confiáveis.';
	@override String get openBatterySettings => 'Abrir configurações de bateria';
	@override String get batteryUnrestricted => 'Bateria sem restrições';
}

// Path: home
class _Translations$home$pt extends Translations$home$en {
	_Translations$home$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Ver pastas';
	@override String get listView => 'Ver lista';
	@override String get sortWatchlist => 'Ordenar lista';
	@override String get notifications => 'Notificações';
	@override String get settings => 'Configurações';
	@override String get search => 'Buscar';
	@override String get clearSelection => 'Limpar seleção';
	@override String get backToFolders => 'Voltar às pastas';
	@override String get selectAll => 'Selecionar tudo';
	@override String get pauseSelected => 'Pausar selecionados';
	@override String get resumeSelected => 'Retomar selecionados';
	@override String get deleteSelected => 'Excluir selecionados';
	@override String get totalSaved => 'Total economizado';
	@override String get checkAll => 'Verificar tudo';
	@override String get tracked => 'Monitorados';
	@override String get priceDrops => 'Quedas';
	@override String get lastCheck => 'Última verif.';
	@override String get filterAll => 'Todos';
	@override String get filterActive => 'Ativos';
	@override String get filterPriceDropped => 'Em queda';
	@override String get filterTargetHit => 'Meta atingida';
	@override String get filterErrors => 'Erros';
	@override String get filterPaused => 'Pausados';
	@override String get trackProduct => 'Monitorar produto';
	@override String get trackFirstProduct => 'Monitorar primeiro produto';
	@override String get resetFilters => 'Redefinir filtros';
	@override String get emptyTitle => 'Sua lista está pronta';
	@override String get emptyBody => 'Adicione o link de qualquer loja e toque no preço na página para iniciar o monitoramento privado no dispositivo.';
	@override String get noMatchTitle => 'Nenhum item correspondente';
	@override String get noMatchBody => 'Tente trocar os filtros ou limpar a seleção atual.';
	@override String get checking => 'Verificando...';
}

// Path: trackSheet
class _Translations$trackSheet$pt extends Translations$trackSheet$en {
	_Translations$trackSheet$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Monitorar produto';
	@override String get subtitle => 'Digite ou cole o link de qualquer produto para carregar a página e selecionar o preço.';
	@override String get urlLabel => 'URL do produto';
	@override String get pasteFromClipboard => 'Colar da área de transferência';
	@override String get continueLabel => 'Continuar';
	@override String get clearUrl => 'Limpar URL';
	@override String get invalidUrl => 'Digite uma URL http:// ou https:// válida';
	@override String get emptyClipboard => 'A área de transferência não contém um link.';
}

// Path: settings
class _Translations$settings$pt extends Translations$settings$en {
	_Translations$settings$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configurações';
	@override String get appearance => 'Aparência';
	@override String get theme => 'Tema';
	@override String get themeSystem => 'Sistema';
	@override String get themeLight => 'Claro';
	@override String get themeDark => 'Escuro';
	@override String get dynamicColors => 'Cores dinâmicas';
	@override String get dynamicColorsSubtitle => 'Combinar com as cores do papel de parede';
	@override String get accentTone => 'Cor de destaque';
	@override String get language => 'Idioma';
	@override String get displaySize => 'Tamanho da tela (DPI)';
	@override String get displaySizeSubtitle => 'Redimensionar toda a interface do app';
	@override String get trackingNotifications => 'Monitoramento e notificações';
	@override String get checkInterval => 'Intervalo de verificação';
	@override String get defaultCurrency => 'Moeda padrão';
	@override String get lastBackgroundSweep => 'Última varredura em segundo plano';
	@override String get noSweepYet => 'Nenhuma varredura registrada ainda';
	@override String get headsUpPriceRises => 'Alertas flutuantes para altas';
	@override String get headsUpSubtitle => 'Mostrar banners prioritários';
	@override String get desktopWebView => 'WebView desktop padrão';
	@override String get desktopWebViewSubtitle => 'Usar user-agent do Chrome desktop';
	@override String get adBlocker => 'Bloqueador de anúncios';
	@override String get quietHours => 'Horário silencioso';
	@override String get organizationApp => 'Organização e app';
	@override String get manageTags => 'Gerenciar etiquetas';
	@override String get backupRestore => 'Backup e restauração';
	@override String get recentlyDeleted => 'Excluídos recentemente';
	@override String get permissions => 'Permissões';
	@override String get aboutTrackUp => 'Sobre o TrackUp';
	@override String get autoCheckUpdates => 'Verificar atualizações automaticamente';
	@override String get autoCheckUpdatesSubtitle => 'Verificar GitHub Releases ao abrir o app';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Silenciar todos os alertas de ${start} às ${end}';
	@override String get quietHoursSheetDesc => 'Silenciar todas as notificações e alarmes de alta prioridade durante este período.';
	@override String get quietHoursStart => 'Hora de início';
	@override String get quietHoursEnd => 'Hora de término';
	@override String get saveQuietHours => 'Salvar horas silenciosas';
	@override String get quietHoursAllowAlarms => 'Permitir alarmes de alta prioridade';
	@override String get quietHoursAllowAlarmsSubtitle => 'Continuar tocando alarmes em tela cheia durante as horas silenciosas';
}

// Path: permissions
class _Translations$permissions$pt extends Translations$permissions$en {
	_Translations$permissions$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Permissões';
	@override String get refreshStatus => 'Atualizar status';
	@override String get priceDropNotifications => 'Notificações de queda de preço';
	@override String get priceDropNotificationsDesc => 'Permite que o TrackUp mostre alertas quando os preços caírem ou atingirem sua meta.';
	@override String get enableNotifications => 'Ativar notificações';
	@override String get granted => 'Concedida';
	@override String get unrestrictedBackgroundChecks => 'Verificações em segundo plano sem restrições';
	@override String get unrestrictedBackgroundChecksDesc => 'Abre as configurações de bateria do Android para definir o TrackUp como Sem restrições.';
	@override String get openBatterySettings => 'Abrir configurações de bateria';
	@override String get unrestricted => 'Sem restrições';
	@override String get lastBackgroundSweep => 'Última varredura em segundo plano';
	@override String get openSystemSettings => 'Abrir configurações do sistema';
	@override String get alarmsReminders => 'Alarmes e lembretes';
	@override String get alarmsRemindersDesc => 'Permite que itens de alta prioridade disparem alarmes imediatamente (respeita as horas silenciosas).';
	@override String get allowed => 'Permitido';
	@override String get openAlarmSettings => 'Abrir ajustes de alarme';
	@override String get fullScreenAlarms => 'Alarmes em tela cheia';
	@override String get fullScreenAlarmsDesc => 'Permite que alarmes de alta prioridade apareçam em tela cheia na tela de bloqueio e sobre outros apps.';
	@override String get openFullScreenAlarmSettings => 'Abrir configurações de tela cheia';
}

// Path: about
class _Translations$about$pt extends Translations$about$en {
	_Translations$about$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sobre o TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Um monitor de preços privado e open source que roda 100% no seu dispositivo. Sem contas, anúncios ou coleta de dados.';
	@override String get builtBy => 'Criado por Burhanuddin Bohra';
	@override String get version => 'Versão';
	@override String get diagnosticsDebug => 'Diagnósticos e depuração';
	@override String get sourceCode => 'Código-fonte';
	@override String get releasesUpdates => 'Versões e atualizações';
	@override String get releasesSubtitle => 'Confira novos APKs no GitHub Releases';
	@override String get reportBug => 'Relatar bug ou sugerir recurso';
	@override String get reportBugSubtitle => 'Abrir uma issue no GitHub';
	@override String get license => 'Licença';
	@override String get licenseSubtitle => 'Licença Apache 2.0';
	@override String get openSourceLicenses => 'Licenças open-source';
	@override String get openSourceLicensesSubtitle => 'Ver avisos de pacotes de terceiros';
	@override String get openLinkError => 'Não foi possível abrir o link no navegador.';
	@override String get checkForUpdates => 'Verificar atualizações';
	@override String get checkingForUpdates => 'Verificando GitHub Releases...';
	@override String get upToDate => 'Você já está usando a versão mais recente.';
	@override String get updateCheckFailed => 'Não foi possível verificar atualizações agora.';
}

// Path: productDetails
class _Translations$productDetails$pt extends Translations$productDetails$en {
	_Translations$productDetails$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get current => 'Atual';
	@override String get target => 'Meta';
	@override String get notSet => 'Não definida';
	@override String lowest({required Object range}) => 'Menor (${range})';
	@override String highest({required Object range}) => 'Maior (${range})';
	@override String get priceHistory => 'Histórico de preços';
	@override String get watchLog => 'Registro de verificações';
	@override String get checkNow => 'Verificar agora';
	@override String get clearLog => 'Limpar registro';
	@override String get watchLogCleared => 'Registro de verificações limpo.';
}

// Path: update
class _Translations$update$pt extends Translations$update$en {
	_Translations$update$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Atualização disponível';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Novidades';
	@override String get noReleaseNotes => 'Correções de bugs e melhorias de desempenho.';
	@override String get updateNow => 'Atualizar agora';
	@override String get downloadApk => 'Baixar APK';
	@override String downloading({required Object percent}) => 'Baixando APK... ${percent}%';
	@override String get verifyingSha256 => 'Verificando soma SHA-256...';
	@override String get startingInstaller => 'Abrindo instalador do Android...';
	@override String savedToDownloads({required Object path}) => 'Salvo em ${path}';
	@override String get installPermissionNeeded => 'Permita que o TrackUp instale atualizações nas configurações do Android e toque em Atualizar agora novamente.';
	@override String get openSettings => 'Abrir configurações';
	@override String get skipVersion => 'Pular esta versão';
	@override String get viewOnGithub => 'Ver no GitHub';
	@override String get cancelDownload => 'Cancelar';
	@override String downloadFailed({required Object error}) => 'Falha na atualização: ${error}';
}

// Path: alarm
class _Translations$alarm$pt extends Translations$alarm$en {
	_Translations$alarm$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alarme de alta prioridade';
	@override String get subtitleDefault => 'Disparar alerta de alarme (respeita as horas silenciosas)';
	@override String get subtitlePrice => 'Alarme ao alterar o preço (respeita as horas silenciosas)';
	@override String get subtitleVisual => 'Alarme em grande mudança visual (respeita as horas silenciosas)';
	@override String get badge => 'Alarme';
	@override String get permissionSnackBar => 'Permita "Alarmes e lembretes" para o TrackUp para que os alarmes toquem com segurança.';
}

// Path: visual
class _Translations$visual$pt extends Translations$visual$en {
	_Translations$visual$pt._(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Escolher preço';
	@override String get trackVisual => 'Rastrear visual';
	@override String get badge => 'Visual';
	@override String get visualWatch => 'Monitoramento visual';
	@override String get fullView => 'Tela cheia';
	@override String get cropRegion => 'Recortar área';
	@override String get cropHint => 'Arraste a caixa ou os cantos para enquadrar a área.';
	@override String get scrollHint => 'Role até a seção desejada e capture.';
	@override String get capturing => 'Capturando...';
	@override String get captureAndTrack => 'Capturar e rastrear';
	@override String get captureFailed => 'Não foi possível capturar a tela. Tente novamente.';
	@override String get confirmTitle => 'Rastrear mudanças visuais';
	@override String get watchName => 'Nome';
	@override String alertThresholdTitle({required Object percent}) => 'Limite de alerta: ${percent}% de mudança visual';
	@override String alertThresholdSubtitle({required Object percent}) => 'Avisar quando ao menos ${percent}% da área mudar.';
	@override String get thresholdLabel => 'Limite de mudança visual';
	@override String get updateBaseline => 'Atualizar referência';
	@override String get saveVisualWatch => 'Salvar monitoramento';
	@override String get recaptureArea => 'Recapturar página / área';
	@override String get recaptureShort => 'Recapturar';
	@override String get baseline => 'Referência';
	@override String changedStatus({required Object percent}) => 'Mudou · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Sem mudança · ${percent}%';
	@override String get modeLabel => 'Modo';
	@override String get lastDiffLabel => 'Última dif.';
	@override String get thresholdMetric => 'Limite';
	@override String get statusLabel => 'Status';
	@override String get statusChanged => 'Mudou';
	@override String get statusUnchanged => 'Sem mudança';
	@override String get diffTab => 'Dif. visual';
	@override String get comparisonTitle => 'Comparação visual';
	@override String get viewOriginal => 'Original';
	@override String get viewLatest => 'Mais recente';
	@override String get viewBefore => 'Antes';
	@override String get viewDiff => 'Dif.';
	@override String get noScreenshotYet => 'Nenhuma captura feita ainda.';
	@override String get noVisualChangeYet => 'Nenhuma mudança visual registrada.';
	@override String get setAsBaseline => 'Definir como referência';
	@override String get baselineUpdated => 'Captura de referência atualizada.';
	@override String get logChanged => 'Mudança visual detectada';
	@override String get logNoChangeSingle => 'Sem mudança visual';
	@override String logNoChangeMany({required Object count}) => 'Sem mudança visual · ${count} verificações';
	@override String get notifBadge => 'VISUAL';
	@override String notifDetail({required Object percent}) => 'Mudança visual (+${percent}%)';
}

/// The flat map containing all translations for locale <pt>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Cancelar',
			'common.save' => 'Salvar',
			'common.continueLabel' => 'Continuar',
			'common.close' => 'Fechar',
			'common.search' => 'Buscar',
			'common.clear' => 'Limpar',
			'common.done' => 'Concluído',
			'common.reset' => 'Redefinir',
			'common.paste' => 'Colar',
			'languagePicker.title' => 'Selecionar idioma',
			'languagePicker.searchHint' => 'Buscar idioma ou região...',
			'languagePicker.defaultBadge' => 'Padrão',
			'onboarding.skip' => 'Pular',
			'onboarding.next' => 'Próximo',
			'onboarding.getStarted' => 'Começar',
			'onboarding.languageTitle' => 'Escolha seu idioma',
			'onboarding.languageBody' => 'Selecione o idioma de sua preferência para o TrackUp. O inglês vem por padrão e você pode alterar quando quiser nas Configurações.',
			'onboarding.chooseLanguage' => 'Alterar idioma',
			'onboarding.privateTitle' => 'Privado por natureza',
			'onboarding.privateBody' => 'Extração de preços, detecção de anomalias e histórico ficam estritamente no seu dispositivo — sem contas ou servidores externos.',
			'onboarding.pickerTitle' => 'Toque em qualquer preço da loja',
			'onboarding.pickerBody' => 'Navegue direto no TrackUp, dispense avisos de cookies automaticamente e toque no preço para monitorar.',
			'onboarding.chartsTitle' => 'Gráficos inteligentes e proteção',
			'onboarding.chartsBody' => 'Explore tendências de 365 dias e metas de preço enquanto quedas suspeitas são verificadas automaticamente.',
			'onboarding.alertsTitle' => 'Alertas instantâneos e modo silêncio',
			'onboarding.alertsBody' => 'Receba alertas quando o preço cair, atingir sua meta ou voltar ao estoque — com horários silenciosos.',
			'onboarding.openSourceTitle' => '100% Open Source e Ilimitado',
			'onboarding.openSourceBody' => 'Sem assinaturas, sem paywalls, sem anúncios e sem limites de itens. Todos os recursos do TrackUp são gratuitos.',
			'onboarding.notificationsTitle' => 'Permitir alertas de queda de preço',
			'onboarding.notificationsBody' => 'Ative as notificações para o TrackUp avisar na hora em que o preço cair, atingir sua meta ou voltar ao estoque.',
			'onboarding.allowNotifications' => 'Permitir notificações',
			'onboarding.notificationsEnabled' => 'Notificações ativadas',
			'onboarding.batteryTitle' => 'Verificações em segundo plano sem restrições',
			'onboarding.batteryBody' => 'Defina o TrackUp como Sem restrições na otimização de bateria do Android para manter as verificações confiáveis.',
			'onboarding.openBatterySettings' => 'Abrir configurações de bateria',
			'onboarding.batteryUnrestricted' => 'Bateria sem restrições',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Ver pastas',
			'home.listView' => 'Ver lista',
			'home.sortWatchlist' => 'Ordenar lista',
			'home.notifications' => 'Notificações',
			'home.settings' => 'Configurações',
			'home.search' => 'Buscar',
			'home.clearSelection' => 'Limpar seleção',
			'home.backToFolders' => 'Voltar às pastas',
			'home.selectAll' => 'Selecionar tudo',
			'home.pauseSelected' => 'Pausar selecionados',
			'home.resumeSelected' => 'Retomar selecionados',
			'home.deleteSelected' => 'Excluir selecionados',
			'home.totalSaved' => 'Total economizado',
			'home.checkAll' => 'Verificar tudo',
			'home.tracked' => 'Monitorados',
			'home.priceDrops' => 'Quedas',
			'home.lastCheck' => 'Última verif.',
			'home.filterAll' => 'Todos',
			'home.filterActive' => 'Ativos',
			'home.filterPriceDropped' => 'Em queda',
			'home.filterTargetHit' => 'Meta atingida',
			'home.filterErrors' => 'Erros',
			'home.filterPaused' => 'Pausados',
			'home.trackProduct' => 'Monitorar produto',
			'home.trackFirstProduct' => 'Monitorar primeiro produto',
			'home.resetFilters' => 'Redefinir filtros',
			'home.emptyTitle' => 'Sua lista está pronta',
			'home.emptyBody' => 'Adicione o link de qualquer loja e toque no preço na página para iniciar o monitoramento privado no dispositivo.',
			'home.noMatchTitle' => 'Nenhum item correspondente',
			'home.noMatchBody' => 'Tente trocar os filtros ou limpar a seleção atual.',
			'home.checking' => 'Verificando...',
			'trackSheet.title' => 'Monitorar produto',
			'trackSheet.subtitle' => 'Digite ou cole o link de qualquer produto para carregar a página e selecionar o preço.',
			'trackSheet.urlLabel' => 'URL do produto',
			'trackSheet.pasteFromClipboard' => 'Colar da área de transferência',
			'trackSheet.continueLabel' => 'Continuar',
			'trackSheet.clearUrl' => 'Limpar URL',
			'trackSheet.invalidUrl' => 'Digite uma URL http:// ou https:// válida',
			'trackSheet.emptyClipboard' => 'A área de transferência não contém um link.',
			'settings.title' => 'Configurações',
			'settings.appearance' => 'Aparência',
			'settings.theme' => 'Tema',
			'settings.themeSystem' => 'Sistema',
			'settings.themeLight' => 'Claro',
			'settings.themeDark' => 'Escuro',
			'settings.dynamicColors' => 'Cores dinâmicas',
			'settings.dynamicColorsSubtitle' => 'Combinar com as cores do papel de parede',
			'settings.accentTone' => 'Cor de destaque',
			'settings.language' => 'Idioma',
			'settings.displaySize' => 'Tamanho da tela (DPI)',
			'settings.displaySizeSubtitle' => 'Redimensionar toda a interface do app',
			'settings.trackingNotifications' => 'Monitoramento e notificações',
			'settings.checkInterval' => 'Intervalo de verificação',
			'settings.defaultCurrency' => 'Moeda padrão',
			'settings.lastBackgroundSweep' => 'Última varredura em segundo plano',
			'settings.noSweepYet' => 'Nenhuma varredura registrada ainda',
			'settings.headsUpPriceRises' => 'Alertas flutuantes para altas',
			'settings.headsUpSubtitle' => 'Mostrar banners prioritários',
			'settings.desktopWebView' => 'WebView desktop padrão',
			'settings.desktopWebViewSubtitle' => 'Usar user-agent do Chrome desktop',
			'settings.adBlocker' => 'Bloqueador de anúncios',
			'settings.quietHours' => 'Horário silencioso',
			'settings.organizationApp' => 'Organização e app',
			'settings.manageTags' => 'Gerenciar etiquetas',
			'settings.backupRestore' => 'Backup e restauração',
			'settings.recentlyDeleted' => 'Excluídos recentemente',
			'settings.permissions' => 'Permissões',
			'settings.aboutTrackUp' => 'Sobre o TrackUp',
			'settings.autoCheckUpdates' => 'Verificar atualizações automaticamente',
			'settings.autoCheckUpdatesSubtitle' => 'Verificar GitHub Releases ao abrir o app',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Silenciar todos os alertas de ${start} às ${end}',
			'settings.quietHoursSheetDesc' => 'Silenciar todas as notificações e alarmes de alta prioridade durante este período.',
			'settings.quietHoursStart' => 'Hora de início',
			'settings.quietHoursEnd' => 'Hora de término',
			'settings.saveQuietHours' => 'Salvar horas silenciosas',
			'settings.quietHoursAllowAlarms' => 'Permitir alarmes de alta prioridade',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Continuar tocando alarmes em tela cheia durante as horas silenciosas',
			'permissions.title' => 'Permissões',
			'permissions.refreshStatus' => 'Atualizar status',
			'permissions.priceDropNotifications' => 'Notificações de queda de preço',
			'permissions.priceDropNotificationsDesc' => 'Permite que o TrackUp mostre alertas quando os preços caírem ou atingirem sua meta.',
			'permissions.enableNotifications' => 'Ativar notificações',
			'permissions.granted' => 'Concedida',
			'permissions.unrestrictedBackgroundChecks' => 'Verificações em segundo plano sem restrições',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Abre as configurações de bateria do Android para definir o TrackUp como Sem restrições.',
			'permissions.openBatterySettings' => 'Abrir configurações de bateria',
			'permissions.unrestricted' => 'Sem restrições',
			'permissions.lastBackgroundSweep' => 'Última varredura em segundo plano',
			'permissions.openSystemSettings' => 'Abrir configurações do sistema',
			'permissions.alarmsReminders' => 'Alarmes e lembretes',
			'permissions.alarmsRemindersDesc' => 'Permite que itens de alta prioridade disparem alarmes imediatamente (respeita as horas silenciosas).',
			'permissions.allowed' => 'Permitido',
			'permissions.openAlarmSettings' => 'Abrir ajustes de alarme',
			'permissions.fullScreenAlarms' => 'Alarmes em tela cheia',
			'permissions.fullScreenAlarmsDesc' => 'Permite que alarmes de alta prioridade apareçam em tela cheia na tela de bloqueio e sobre outros apps.',
			'permissions.openFullScreenAlarmSettings' => 'Abrir configurações de tela cheia',
			'about.title' => 'Sobre o TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Um monitor de preços privado e open source que roda 100% no seu dispositivo. Sem contas, anúncios ou coleta de dados.',
			'about.builtBy' => 'Criado por Burhanuddin Bohra',
			'about.version' => 'Versão',
			'about.diagnosticsDebug' => 'Diagnósticos e depuração',
			'about.sourceCode' => 'Código-fonte',
			'about.releasesUpdates' => 'Versões e atualizações',
			'about.releasesSubtitle' => 'Confira novos APKs no GitHub Releases',
			'about.reportBug' => 'Relatar bug ou sugerir recurso',
			'about.reportBugSubtitle' => 'Abrir uma issue no GitHub',
			'about.license' => 'Licença',
			'about.licenseSubtitle' => 'Licença Apache 2.0',
			'about.openSourceLicenses' => 'Licenças open-source',
			'about.openSourceLicensesSubtitle' => 'Ver avisos de pacotes de terceiros',
			'about.openLinkError' => 'Não foi possível abrir o link no navegador.',
			'about.checkForUpdates' => 'Verificar atualizações',
			'about.checkingForUpdates' => 'Verificando GitHub Releases...',
			'about.upToDate' => 'Você já está usando a versão mais recente.',
			'about.updateCheckFailed' => 'Não foi possível verificar atualizações agora.',
			'productDetails.current' => 'Atual',
			'productDetails.target' => 'Meta',
			'productDetails.notSet' => 'Não definida',
			'productDetails.lowest' => ({required Object range}) => 'Menor (${range})',
			'productDetails.highest' => ({required Object range}) => 'Maior (${range})',
			'productDetails.priceHistory' => 'Histórico de preços',
			'productDetails.watchLog' => 'Registro de verificações',
			'productDetails.checkNow' => 'Verificar agora',
			'productDetails.clearLog' => 'Limpar registro',
			'productDetails.watchLogCleared' => 'Registro de verificações limpo.',
			'update.title' => 'Atualização disponível',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Novidades',
			'update.noReleaseNotes' => 'Correções de bugs e melhorias de desempenho.',
			'update.updateNow' => 'Atualizar agora',
			'update.downloadApk' => 'Baixar APK',
			'update.downloading' => ({required Object percent}) => 'Baixando APK... ${percent}%',
			'update.verifyingSha256' => 'Verificando soma SHA-256...',
			'update.startingInstaller' => 'Abrindo instalador do Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Salvo em ${path}',
			'update.installPermissionNeeded' => 'Permita que o TrackUp instale atualizações nas configurações do Android e toque em Atualizar agora novamente.',
			'update.openSettings' => 'Abrir configurações',
			'update.skipVersion' => 'Pular esta versão',
			'update.viewOnGithub' => 'Ver no GitHub',
			'update.cancelDownload' => 'Cancelar',
			'update.downloadFailed' => ({required Object error}) => 'Falha na atualização: ${error}',
			'alarm.title' => 'Alarme de alta prioridade',
			'alarm.subtitleDefault' => 'Disparar alerta de alarme (respeita as horas silenciosas)',
			'alarm.subtitlePrice' => 'Alarme ao alterar o preço (respeita as horas silenciosas)',
			'alarm.subtitleVisual' => 'Alarme em grande mudança visual (respeita as horas silenciosas)',
			'alarm.badge' => 'Alarme',
			'alarm.permissionSnackBar' => 'Permita "Alarmes e lembretes" para o TrackUp para que os alarmes toquem com segurança.',
			'visual.pickPrice' => 'Escolher preço',
			'visual.trackVisual' => 'Rastrear visual',
			'visual.badge' => 'Visual',
			'visual.visualWatch' => 'Monitoramento visual',
			'visual.fullView' => 'Tela cheia',
			'visual.cropRegion' => 'Recortar área',
			'visual.cropHint' => 'Arraste a caixa ou os cantos para enquadrar a área.',
			'visual.scrollHint' => 'Role até a seção desejada e capture.',
			'visual.capturing' => 'Capturando...',
			'visual.captureAndTrack' => 'Capturar e rastrear',
			'visual.captureFailed' => 'Não foi possível capturar a tela. Tente novamente.',
			'visual.confirmTitle' => 'Rastrear mudanças visuais',
			'visual.watchName' => 'Nome',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Limite de alerta: ${percent}% de mudança visual',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Avisar quando ao menos ${percent}% da área mudar.',
			'visual.thresholdLabel' => 'Limite de mudança visual',
			'visual.updateBaseline' => 'Atualizar referência',
			'visual.saveVisualWatch' => 'Salvar monitoramento',
			'visual.recaptureArea' => 'Recapturar página / área',
			'visual.recaptureShort' => 'Recapturar',
			'visual.baseline' => 'Referência',
			'visual.changedStatus' => ({required Object percent}) => 'Mudou · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Sem mudança · ${percent}%',
			'visual.modeLabel' => 'Modo',
			'visual.lastDiffLabel' => 'Última dif.',
			'visual.thresholdMetric' => 'Limite',
			'visual.statusLabel' => 'Status',
			'visual.statusChanged' => 'Mudou',
			'visual.statusUnchanged' => 'Sem mudança',
			'visual.diffTab' => 'Dif. visual',
			'visual.comparisonTitle' => 'Comparação visual',
			'visual.viewOriginal' => 'Original',
			'visual.viewLatest' => 'Mais recente',
			'visual.viewBefore' => 'Antes',
			'visual.viewDiff' => 'Dif.',
			'visual.noScreenshotYet' => 'Nenhuma captura feita ainda.',
			'visual.noVisualChangeYet' => 'Nenhuma mudança visual registrada.',
			'visual.setAsBaseline' => 'Definir como referência',
			'visual.baselineUpdated' => 'Captura de referência atualizada.',
			'visual.logChanged' => 'Mudança visual detectada',
			'visual.logNoChangeSingle' => 'Sem mudança visual',
			'visual.logNoChangeMany' => ({required Object count}) => 'Sem mudança visual · ${count} verificações',
			'visual.notifBadge' => 'VISUAL',
			'visual.notifDetail' => ({required Object percent}) => 'Mudança visual (+${percent}%)',
			_ => null,
		};
	}
}
