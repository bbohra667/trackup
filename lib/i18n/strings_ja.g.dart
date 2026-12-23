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
class TranslationsJa extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsJa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ja,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ja>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsJa _root = this; // ignore: unused_field

	@override 
	TranslationsJa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsJa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ja common = _Translations$common$ja._(_root);
	@override late final _Translations$languagePicker$ja languagePicker = _Translations$languagePicker$ja._(_root);
	@override late final _Translations$onboarding$ja onboarding = _Translations$onboarding$ja._(_root);
	@override late final _Translations$home$ja home = _Translations$home$ja._(_root);
	@override late final _Translations$trackSheet$ja trackSheet = _Translations$trackSheet$ja._(_root);
	@override late final _Translations$settings$ja settings = _Translations$settings$ja._(_root);
	@override late final _Translations$permissions$ja permissions = _Translations$permissions$ja._(_root);
	@override late final _Translations$about$ja about = _Translations$about$ja._(_root);
	@override late final _Translations$productDetails$ja productDetails = _Translations$productDetails$ja._(_root);
	@override late final _Translations$update$ja update = _Translations$update$ja._(_root);
	@override late final _Translations$alarm$ja alarm = _Translations$alarm$ja._(_root);
	@override late final _Translations$visual$ja visual = _Translations$visual$ja._(_root);
}

// Path: common
class _Translations$common$ja extends Translations$common$en {
	_Translations$common$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'キャンセル';
	@override String get save => '保存';
	@override String get continueLabel => '続行';
	@override String get close => '閉じる';
	@override String get search => '検索';
	@override String get clear => 'クリア';
	@override String get done => '完了';
	@override String get reset => 'リセット';
	@override String get paste => '貼り付け';
}

// Path: languagePicker
class _Translations$languagePicker$ja extends Translations$languagePicker$en {
	_Translations$languagePicker$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '言語を選択';
	@override String get searchHint => '言語または地域を検索...';
	@override String get defaultBadge => 'デフォルト';
}

// Path: onboarding
class _Translations$onboarding$ja extends Translations$onboarding$en {
	_Translations$onboarding$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get skip => 'スキップ';
	@override String get next => '次へ';
	@override String get getStarted => 'はじめる';
	@override String get languageTitle => '言語を選択';
	@override String get languageBody => 'TrackUp で使用する言語を選択してください。デフォルトは英語で、設定からいつでも変更できます。';
	@override String get chooseLanguage => '言語を変更';
	@override String get privateTitle => 'プライバシー重視の設計';
	@override String get privateBody => '価格取得、異常値検知、価格履歴はすべて端末内のみで処理され、アカウントや外部サーバーは不要です。';
	@override String get pickerTitle => 'どのショップでも価格をタップ';
	@override String get pickerBody => 'TrackUp 内で商品ページを開き、Cookie バナーを自動で閉じて価格をタップするだけで追跡できます。';
	@override String get chartsTitle => 'スマートグラフと異常値保護';
	@override String get chartsBody => '365日間の価格推移や目標価格を確認でき、不審な値下げは通知前に自動で再検証されます。';
	@override String get alertsTitle => '即時通知とおやすみ時間';
	@override String get alertsBody => '値下げ・目標達成・再入荷をすぐに通知。おやすみ時間の設定やお得カードの画像共有にも対応。';
	@override String get openSourceTitle => '100% オープンソース＆無制限';
	@override String get openSourceBody => 'サブスクなし、課金壁なし、広告なし、登録数制限なし。TrackUp の全機能を無料で利用できます。';
	@override String get notificationsTitle => '値下げ通知を許可';
	@override String get notificationsBody => '通知を有効にすると、値下げ・目標価格到達・在庫復活の瞬間に TrackUp がお知らせします。';
	@override String get allowNotifications => '通知を許可';
	@override String get notificationsEnabled => '通知が有効です';
	@override String get batteryTitle => 'バックグラウンド確認を制限なしに';
	@override String get batteryBody => 'Android のバッテリー最適化で TrackUp を「制限なし」に設定すると、定期的な価格チェックが安定動作します。';
	@override String get openBatterySettings => 'バッテリー設定を開く';
	@override String get batteryUnrestricted => '制限なしに設定済み';
}

// Path: home
class _Translations$home$ja extends Translations$home$en {
	_Translations$home$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'フォルダ表示';
	@override String get listView => 'リスト表示';
	@override String get sortWatchlist => '並び替え';
	@override String get notifications => '通知';
	@override String get settings => '設定';
	@override String get search => '検索';
	@override String get clearSelection => '選択を解除';
	@override String get backToFolders => 'フォルダに戻る';
	@override String get selectAll => 'すべて選択';
	@override String get pauseSelected => '選択を一時停止';
	@override String get resumeSelected => '選択を再開';
	@override String get deleteSelected => '選択を削除';
	@override String get totalSaved => '合計節約額';
	@override String get checkAll => 'すべて確認';
	@override String get tracked => '追跡中';
	@override String get priceDrops => '値下げ';
	@override String get lastCheck => '最終確認';
	@override String get filterAll => 'すべて';
	@override String get filterActive => '有効';
	@override String get filterPriceDropped => '値下げ';
	@override String get filterTargetHit => '目標達成';
	@override String get filterErrors => 'エラー';
	@override String get filterPaused => '一時停止';
	@override String get trackProduct => '商品を追跡';
	@override String get trackFirstProduct => '最初の商品を追跡';
	@override String get resetFilters => 'フィルターをリセット';
	@override String get emptyTitle => 'ウォッチリストの準備完了';
	@override String get emptyBody => 'ショップのリンクを追加し、ページ上の価格をタップして端末内でのプライベートな価格監視を始めましょう。';
	@override String get noMatchTitle => '一致する項目がありません';
	@override String get noMatchBody => 'フィルターを切り替えるか、選択を解除してみてください。';
	@override String get checking => '確認中...';
}

// Path: trackSheet
class _Translations$trackSheet$ja extends Translations$trackSheet$en {
	_Translations$trackSheet$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '商品を追跡';
	@override String get subtitle => '商品ページのリンクを入力または貼り付けてページを開き、価格を選択してください。';
	@override String get urlLabel => '商品 URL';
	@override String get pasteFromClipboard => 'クリップボードから貼り付け';
	@override String get continueLabel => '続行';
	@override String get clearUrl => 'URL をクリア';
	@override String get invalidUrl => '有効な http:// または https:// の商品 URL を入力してください';
	@override String get emptyClipboard => 'クリップボードにリンクがありません。';
}

// Path: settings
class _Translations$settings$ja extends Translations$settings$en {
	_Translations$settings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '設定';
	@override String get appearance => '外観';
	@override String get theme => 'テーマ';
	@override String get themeSystem => 'システム';
	@override String get themeLight => 'ライト';
	@override String get themeDark => 'ダーク';
	@override String get dynamicColors => 'ダイナミックカラー';
	@override String get dynamicColorsSubtitle => '対応端末では壁紙の色に合わせる';
	@override String get accentTone => 'アクセントカラー';
	@override String get language => '言語';
	@override String get displaySize => '表示サイズ (DPI)';
	@override String get displaySizeSubtitle => 'アプリ全体の UI サイズを調整';
	@override String get trackingNotifications => '追跡と通知';
	@override String get checkInterval => '確認間隔';
	@override String get defaultCurrency => 'デフォルト通貨';
	@override String get lastBackgroundSweep => '前回のバックグラウンド確認';
	@override String get noSweepYet => 'バックグラウンド確認履歴はまだありません';
	@override String get headsUpPriceRises => '値上げ時のポップアップ通知';
	@override String get headsUpSubtitle => '優先バナー通知を表示';
	@override String get desktopWebView => 'デスクトップ表示をデフォルトにする';
	@override String get desktopWebViewSubtitle => 'デスクトップ版 Chrome の UA を使用';
	@override String get adBlocker => '広告ブロッカー';
	@override String get quietHours => 'おやすみ時間';
	@override String get organizationApp => '管理とアプリ';
	@override String get manageTags => 'タグ管理';
	@override String get backupRestore => 'バックアップと復元';
	@override String get recentlyDeleted => '最近削除した項目';
	@override String get permissions => '権限';
	@override String get aboutTrackUp => 'TrackUp について';
	@override String get autoCheckUpdates => 'アップデートを自動確認';
	@override String get autoCheckUpdatesSubtitle => 'アプリ起動時に GitHub Releases を確認します';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start}〜${end}の間、すべての通知を消音';
	@override String get quietHoursSheetDesc => 'この時間帯はすべての通知と高優先度アラームをミュートします。';
	@override String get quietHoursStart => '開始時刻';
	@override String get quietHoursEnd => '終了時刻';
	@override String get saveQuietHours => 'おやすみ時間を保存';
	@override String get quietHoursAllowAlarms => '高優先度アラームを許可';
	@override String get quietHoursAllowAlarmsSubtitle => 'おやすみ時間中もフルスクリーンアラームを鳴らす';
}

// Path: permissions
class _Translations$permissions$ja extends Translations$permissions$en {
	_Translations$permissions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '権限';
	@override String get refreshStatus => '状態を更新';
	@override String get priceDropNotifications => '値下げ通知';
	@override String get priceDropNotificationsDesc => '値下げや目標達成時にバナー通知を表示できるようにします。';
	@override String get enableNotifications => '通知を有効にする';
	@override String get granted => '許可済み';
	@override String get unrestrictedBackgroundChecks => 'バックグラウンド確認の制限解除';
	@override String get unrestrictedBackgroundChecksDesc => 'Android のバッテリー最適化を開き、TrackUp を「制限なし」に設定します。';
	@override String get openBatterySettings => 'バッテリー設定を開く';
	@override String get unrestricted => '制限なし';
	@override String get lastBackgroundSweep => '前回のバックグラウンド確認';
	@override String get openSystemSettings => 'システム設定を開く';
	@override String get alarmsReminders => 'アラームとリマインダー';
	@override String get alarmsRemindersDesc => '高優先度アイテムで即座にアラームを鳴らせます（おやすみ時間を尊重します）。';
	@override String get allowed => '許可済み';
	@override String get openAlarmSettings => 'アラーム設定を開く';
	@override String get fullScreenAlarms => '全画面アラーム';
	@override String get fullScreenAlarmsDesc => 'ロック画面や他のアプリ上に高優先度アラームを全画面表示できるようにします。';
	@override String get openFullScreenAlarmSettings => '全画面設定を開く';
}

// Path: about
class _Translations$about$ja extends Translations$about$en {
	_Translations$about$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp について';
	@override String get appName => 'TrackUp';
	@override String get description => '100% 端末内で動作する完全オープンソースのプライベート価格トラッカー。アカウント・広告・データ収集はありません。';
	@override String get builtBy => '開発: Burhanuddin Bohra';
	@override String get version => 'バージョン';
	@override String get diagnosticsDebug => '診断・デバッグツール';
	@override String get sourceCode => 'ソースコード';
	@override String get releasesUpdates => 'リリースとアップデート';
	@override String get releasesSubtitle => 'GitHub Releases で最新 APK を確認';
	@override String get reportBug => 'バグ報告・機能リクエスト';
	@override String get reportBugSubtitle => 'GitHub で Issue を開く';
	@override String get license => 'ライセンス';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'オープンソースライセンス';
	@override String get openSourceLicensesSubtitle => 'サードパーティパッケージの表記を見る';
	@override String get openLinkError => 'ブラウザでリンクを開けませんでした。';
	@override String get checkForUpdates => 'アップデートを確認';
	@override String get checkingForUpdates => 'GitHub Releases を確認中...';
	@override String get upToDate => 'すでに最新バージョンをご利用です。';
	@override String get updateCheckFailed => '現在アップデートを確認できませんでした。';
}

// Path: productDetails
class _Translations$productDetails$ja extends Translations$productDetails$en {
	_Translations$productDetails$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get current => '現在';
	@override String get target => '目標';
	@override String get notSet => '未設定';
	@override String lowest({required Object range}) => '最安値 (${range})';
	@override String highest({required Object range}) => '最高値 (${range})';
	@override String get priceHistory => '価格履歴';
	@override String get watchLog => '監視ログ';
	@override String get checkNow => '今すぐ確認';
	@override String get clearLog => 'ログを削除';
	@override String get watchLogCleared => '監視ログを削除しました。';
}

// Path: update
class _Translations$update$ja extends Translations$update$en {
	_Translations$update$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アップデートが利用可能';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => '更新内容';
	@override String get noReleaseNotes => 'バグ修正およびパフォーマンス改善。';
	@override String get updateNow => '今すぐ更新';
	@override String get downloadApk => 'APK をダウンロード';
	@override String downloading({required Object percent}) => 'APK をダウンロード中... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 チェックサムを確認中...';
	@override String get startingInstaller => 'Android インストーラーを起動中...';
	@override String savedToDownloads({required Object path}) => '${path} に保存しました';
	@override String get installPermissionNeeded => 'Android の設定で TrackUp にアプリのインストールを許可してから、もう一度「今すぐ更新」をタップしてください。';
	@override String get openSettings => '設定を開く';
	@override String get skipVersion => 'このバージョンをスキップ';
	@override String get viewOnGithub => 'GitHub で見る';
	@override String get cancelDownload => 'キャンセル';
	@override String downloadFailed({required Object error}) => 'アップデート失敗: ${error}';
}

// Path: alarm
class _Translations$alarm$ja extends Translations$alarm$en {
	_Translations$alarm$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '高優先度アラーム';
	@override String get subtitleDefault => 'アラーム通知を発行（おやすみ時間を尊重）';
	@override String get subtitlePrice => '価格変動時にアラーム通知（おやすみ時間を尊重）';
	@override String get subtitleVisual => '大きな画面変化時にアラーム通知（おやすみ時間を尊重）';
	@override String get badge => 'アラーム';
	@override String get permissionSnackBar => '高優先度アラームを確実に鳴らすため、TrackUp の「アラームとリマインダー」を許可してください。';
}

// Path: visual
class _Translations$visual$ja extends Translations$visual$en {
	_Translations$visual$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => '価格を選択';
	@override String get trackVisual => 'ビジュアル追跡';
	@override String get badge => 'ビジュアル';
	@override String get visualWatch => 'ビジュアル監視';
	@override String get fullView => '全体表示';
	@override String get cropRegion => '範囲を選択';
	@override String get cropHint => '枠や角をドラッグして監視する範囲を指定してください。';
	@override String get scrollHint => '監視したい箇所までスクロールしてから撮影してください。';
	@override String get capturing => '撮影中...';
	@override String get captureAndTrack => '撮影して追跡';
	@override String get captureFailed => 'スクリーンショットを取得できませんでした。再試行してください。';
	@override String get confirmTitle => 'ビジュアル変化を追跡';
	@override String get watchName => '監視名';
	@override String alertThresholdTitle({required Object percent}) => '通知しきい値: ${percent}% の変化';
	@override String alertThresholdSubtitle({required Object percent}) => '選択範囲の ${percent}% 以上が変化したら通知します。';
	@override String get thresholdLabel => 'ビジュアル変化のしきい値';
	@override String get updateBaseline => '基準画像を更新';
	@override String get saveVisualWatch => 'ビジュアル監視を保存';
	@override String get recaptureArea => 'ページ / 範囲を再撮影';
	@override String get recaptureShort => '再撮影';
	@override String get baseline => '基準';
	@override String changedStatus({required Object percent}) => '変化あり · ${percent}%';
	@override String noChangeStatus({required Object percent}) => '変化なし · ${percent}%';
	@override String get modeLabel => 'モード';
	@override String get lastDiffLabel => '前回差分';
	@override String get thresholdMetric => 'しきい値';
	@override String get statusLabel => '状態';
	@override String get statusChanged => '変化あり';
	@override String get statusUnchanged => '変化なし';
	@override String get diffTab => '差分表示';
	@override String get comparisonTitle => '画像比較';
	@override String get viewOriginal => '元画像';
	@override String get viewLatest => '最新';
	@override String get viewBefore => '変化前';
	@override String get viewDiff => '差分';
	@override String get noScreenshotYet => 'まだスクリーンショットがありません。';
	@override String get noVisualChangeYet => 'まだビジュアル変化は記録されていません。';
	@override String get setAsBaseline => '基準画像に設定';
	@override String get baselineUpdated => '基準画像を更新しました。';
	@override String get logChanged => 'ビジュアル変化を検出';
	@override String get logNoChangeSingle => 'ビジュアル変化なし';
	@override String logNoChangeMany({required Object count}) => 'ビジュアル変化なし · ${count}回';
	@override String get notifBadge => 'ビジュアル';
	@override String notifDetail({required Object percent}) => 'ビジュアル変化 (+${percent}%)';
}

/// The flat map containing all translations for locale <ja>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsJa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'キャンセル',
			'common.save' => '保存',
			'common.continueLabel' => '続行',
			'common.close' => '閉じる',
			'common.search' => '検索',
			'common.clear' => 'クリア',
			'common.done' => '完了',
			'common.reset' => 'リセット',
			'common.paste' => '貼り付け',
			'languagePicker.title' => '言語を選択',
			'languagePicker.searchHint' => '言語または地域を検索...',
			'languagePicker.defaultBadge' => 'デフォルト',
			'onboarding.skip' => 'スキップ',
			'onboarding.next' => '次へ',
			'onboarding.getStarted' => 'はじめる',
			'onboarding.languageTitle' => '言語を選択',
			'onboarding.languageBody' => 'TrackUp で使用する言語を選択してください。デフォルトは英語で、設定からいつでも変更できます。',
			'onboarding.chooseLanguage' => '言語を変更',
			'onboarding.privateTitle' => 'プライバシー重視の設計',
			'onboarding.privateBody' => '価格取得、異常値検知、価格履歴はすべて端末内のみで処理され、アカウントや外部サーバーは不要です。',
			'onboarding.pickerTitle' => 'どのショップでも価格をタップ',
			'onboarding.pickerBody' => 'TrackUp 内で商品ページを開き、Cookie バナーを自動で閉じて価格をタップするだけで追跡できます。',
			'onboarding.chartsTitle' => 'スマートグラフと異常値保護',
			'onboarding.chartsBody' => '365日間の価格推移や目標価格を確認でき、不審な値下げは通知前に自動で再検証されます。',
			'onboarding.alertsTitle' => '即時通知とおやすみ時間',
			'onboarding.alertsBody' => '値下げ・目標達成・再入荷をすぐに通知。おやすみ時間の設定やお得カードの画像共有にも対応。',
			'onboarding.openSourceTitle' => '100% オープンソース＆無制限',
			'onboarding.openSourceBody' => 'サブスクなし、課金壁なし、広告なし、登録数制限なし。TrackUp の全機能を無料で利用できます。',
			'onboarding.notificationsTitle' => '値下げ通知を許可',
			'onboarding.notificationsBody' => '通知を有効にすると、値下げ・目標価格到達・在庫復活の瞬間に TrackUp がお知らせします。',
			'onboarding.allowNotifications' => '通知を許可',
			'onboarding.notificationsEnabled' => '通知が有効です',
			'onboarding.batteryTitle' => 'バックグラウンド確認を制限なしに',
			'onboarding.batteryBody' => 'Android のバッテリー最適化で TrackUp を「制限なし」に設定すると、定期的な価格チェックが安定動作します。',
			'onboarding.openBatterySettings' => 'バッテリー設定を開く',
			'onboarding.batteryUnrestricted' => '制限なしに設定済み',
			'home.title' => 'TrackUp',
			'home.folderView' => 'フォルダ表示',
			'home.listView' => 'リスト表示',
			'home.sortWatchlist' => '並び替え',
			'home.notifications' => '通知',
			'home.settings' => '設定',
			'home.search' => '検索',
			'home.clearSelection' => '選択を解除',
			'home.backToFolders' => 'フォルダに戻る',
			'home.selectAll' => 'すべて選択',
			'home.pauseSelected' => '選択を一時停止',
			'home.resumeSelected' => '選択を再開',
			'home.deleteSelected' => '選択を削除',
			'home.totalSaved' => '合計節約額',
			'home.checkAll' => 'すべて確認',
			'home.tracked' => '追跡中',
			'home.priceDrops' => '値下げ',
			'home.lastCheck' => '最終確認',
			'home.filterAll' => 'すべて',
			'home.filterActive' => '有効',
			'home.filterPriceDropped' => '値下げ',
			'home.filterTargetHit' => '目標達成',
			'home.filterErrors' => 'エラー',
			'home.filterPaused' => '一時停止',
			'home.trackProduct' => '商品を追跡',
			'home.trackFirstProduct' => '最初の商品を追跡',
			'home.resetFilters' => 'フィルターをリセット',
			'home.emptyTitle' => 'ウォッチリストの準備完了',
			'home.emptyBody' => 'ショップのリンクを追加し、ページ上の価格をタップして端末内でのプライベートな価格監視を始めましょう。',
			'home.noMatchTitle' => '一致する項目がありません',
			'home.noMatchBody' => 'フィルターを切り替えるか、選択を解除してみてください。',
			'home.checking' => '確認中...',
			'trackSheet.title' => '商品を追跡',
			'trackSheet.subtitle' => '商品ページのリンクを入力または貼り付けてページを開き、価格を選択してください。',
			'trackSheet.urlLabel' => '商品 URL',
			'trackSheet.pasteFromClipboard' => 'クリップボードから貼り付け',
			'trackSheet.continueLabel' => '続行',
			'trackSheet.clearUrl' => 'URL をクリア',
			'trackSheet.invalidUrl' => '有効な http:// または https:// の商品 URL を入力してください',
			'trackSheet.emptyClipboard' => 'クリップボードにリンクがありません。',
			'settings.title' => '設定',
			'settings.appearance' => '外観',
			'settings.theme' => 'テーマ',
			'settings.themeSystem' => 'システム',
			'settings.themeLight' => 'ライト',
			'settings.themeDark' => 'ダーク',
			'settings.dynamicColors' => 'ダイナミックカラー',
			'settings.dynamicColorsSubtitle' => '対応端末では壁紙の色に合わせる',
			'settings.accentTone' => 'アクセントカラー',
			'settings.language' => '言語',
			'settings.displaySize' => '表示サイズ (DPI)',
			'settings.displaySizeSubtitle' => 'アプリ全体の UI サイズを調整',
			'settings.trackingNotifications' => '追跡と通知',
			'settings.checkInterval' => '確認間隔',
			'settings.defaultCurrency' => 'デフォルト通貨',
			'settings.lastBackgroundSweep' => '前回のバックグラウンド確認',
			'settings.noSweepYet' => 'バックグラウンド確認履歴はまだありません',
			'settings.headsUpPriceRises' => '値上げ時のポップアップ通知',
			'settings.headsUpSubtitle' => '優先バナー通知を表示',
			'settings.desktopWebView' => 'デスクトップ表示をデフォルトにする',
			'settings.desktopWebViewSubtitle' => 'デスクトップ版 Chrome の UA を使用',
			'settings.adBlocker' => '広告ブロッカー',
			'settings.quietHours' => 'おやすみ時間',
			'settings.organizationApp' => '管理とアプリ',
			'settings.manageTags' => 'タグ管理',
			'settings.backupRestore' => 'バックアップと復元',
			'settings.recentlyDeleted' => '最近削除した項目',
			'settings.permissions' => '権限',
			'settings.aboutTrackUp' => 'TrackUp について',
			'settings.autoCheckUpdates' => 'アップデートを自動確認',
			'settings.autoCheckUpdatesSubtitle' => 'アプリ起動時に GitHub Releases を確認します',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start}〜${end}の間、すべての通知を消音',
			'settings.quietHoursSheetDesc' => 'この時間帯はすべての通知と高優先度アラームをミュートします。',
			'settings.quietHoursStart' => '開始時刻',
			'settings.quietHoursEnd' => '終了時刻',
			'settings.saveQuietHours' => 'おやすみ時間を保存',
			'settings.quietHoursAllowAlarms' => '高優先度アラームを許可',
			'settings.quietHoursAllowAlarmsSubtitle' => 'おやすみ時間中もフルスクリーンアラームを鳴らす',
			'permissions.title' => '権限',
			'permissions.refreshStatus' => '状態を更新',
			'permissions.priceDropNotifications' => '値下げ通知',
			'permissions.priceDropNotificationsDesc' => '値下げや目標達成時にバナー通知を表示できるようにします。',
			'permissions.enableNotifications' => '通知を有効にする',
			'permissions.granted' => '許可済み',
			'permissions.unrestrictedBackgroundChecks' => 'バックグラウンド確認の制限解除',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Android のバッテリー最適化を開き、TrackUp を「制限なし」に設定します。',
			'permissions.openBatterySettings' => 'バッテリー設定を開く',
			'permissions.unrestricted' => '制限なし',
			'permissions.lastBackgroundSweep' => '前回のバックグラウンド確認',
			'permissions.openSystemSettings' => 'システム設定を開く',
			'permissions.alarmsReminders' => 'アラームとリマインダー',
			'permissions.alarmsRemindersDesc' => '高優先度アイテムで即座にアラームを鳴らせます（おやすみ時間を尊重します）。',
			'permissions.allowed' => '許可済み',
			'permissions.openAlarmSettings' => 'アラーム設定を開く',
			'permissions.fullScreenAlarms' => '全画面アラーム',
			'permissions.fullScreenAlarmsDesc' => 'ロック画面や他のアプリ上に高優先度アラームを全画面表示できるようにします。',
			'permissions.openFullScreenAlarmSettings' => '全画面設定を開く',
			'about.title' => 'TrackUp について',
			'about.appName' => 'TrackUp',
			'about.description' => '100% 端末内で動作する完全オープンソースのプライベート価格トラッカー。アカウント・広告・データ収集はありません。',
			'about.builtBy' => '開発: Burhanuddin Bohra',
			'about.version' => 'バージョン',
			'about.diagnosticsDebug' => '診断・デバッグツール',
			'about.sourceCode' => 'ソースコード',
			'about.releasesUpdates' => 'リリースとアップデート',
			'about.releasesSubtitle' => 'GitHub Releases で最新 APK を確認',
			'about.reportBug' => 'バグ報告・機能リクエスト',
			'about.reportBugSubtitle' => 'GitHub で Issue を開く',
			'about.license' => 'ライセンス',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'オープンソースライセンス',
			'about.openSourceLicensesSubtitle' => 'サードパーティパッケージの表記を見る',
			'about.openLinkError' => 'ブラウザでリンクを開けませんでした。',
			'about.checkForUpdates' => 'アップデートを確認',
			'about.checkingForUpdates' => 'GitHub Releases を確認中...',
			'about.upToDate' => 'すでに最新バージョンをご利用です。',
			'about.updateCheckFailed' => '現在アップデートを確認できませんでした。',
			'productDetails.current' => '現在',
			'productDetails.target' => '目標',
			'productDetails.notSet' => '未設定',
			'productDetails.lowest' => ({required Object range}) => '最安値 (${range})',
			'productDetails.highest' => ({required Object range}) => '最高値 (${range})',
			'productDetails.priceHistory' => '価格履歴',
			'productDetails.watchLog' => '監視ログ',
			'productDetails.checkNow' => '今すぐ確認',
			'productDetails.clearLog' => 'ログを削除',
			'productDetails.watchLogCleared' => '監視ログを削除しました。',
			'update.title' => 'アップデートが利用可能',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => '更新内容',
			'update.noReleaseNotes' => 'バグ修正およびパフォーマンス改善。',
			'update.updateNow' => '今すぐ更新',
			'update.downloadApk' => 'APK をダウンロード',
			'update.downloading' => ({required Object percent}) => 'APK をダウンロード中... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 チェックサムを確認中...',
			'update.startingInstaller' => 'Android インストーラーを起動中...',
			'update.savedToDownloads' => ({required Object path}) => '${path} に保存しました',
			'update.installPermissionNeeded' => 'Android の設定で TrackUp にアプリのインストールを許可してから、もう一度「今すぐ更新」をタップしてください。',
			'update.openSettings' => '設定を開く',
			'update.skipVersion' => 'このバージョンをスキップ',
			'update.viewOnGithub' => 'GitHub で見る',
			'update.cancelDownload' => 'キャンセル',
			'update.downloadFailed' => ({required Object error}) => 'アップデート失敗: ${error}',
			'alarm.title' => '高優先度アラーム',
			'alarm.subtitleDefault' => 'アラーム通知を発行（おやすみ時間を尊重）',
			'alarm.subtitlePrice' => '価格変動時にアラーム通知（おやすみ時間を尊重）',
			'alarm.subtitleVisual' => '大きな画面変化時にアラーム通知（おやすみ時間を尊重）',
			'alarm.badge' => 'アラーム',
			'alarm.permissionSnackBar' => '高優先度アラームを確実に鳴らすため、TrackUp の「アラームとリマインダー」を許可してください。',
			'visual.pickPrice' => '価格を選択',
			'visual.trackVisual' => 'ビジュアル追跡',
			'visual.badge' => 'ビジュアル',
			'visual.visualWatch' => 'ビジュアル監視',
			'visual.fullView' => '全体表示',
			'visual.cropRegion' => '範囲を選択',
			'visual.cropHint' => '枠や角をドラッグして監視する範囲を指定してください。',
			'visual.scrollHint' => '監視したい箇所までスクロールしてから撮影してください。',
			'visual.capturing' => '撮影中...',
			'visual.captureAndTrack' => '撮影して追跡',
			'visual.captureFailed' => 'スクリーンショットを取得できませんでした。再試行してください。',
			'visual.confirmTitle' => 'ビジュアル変化を追跡',
			'visual.watchName' => '監視名',
			'visual.alertThresholdTitle' => ({required Object percent}) => '通知しきい値: ${percent}% の変化',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => '選択範囲の ${percent}% 以上が変化したら通知します。',
			'visual.thresholdLabel' => 'ビジュアル変化のしきい値',
			'visual.updateBaseline' => '基準画像を更新',
			'visual.saveVisualWatch' => 'ビジュアル監視を保存',
			'visual.recaptureArea' => 'ページ / 範囲を再撮影',
			'visual.recaptureShort' => '再撮影',
			'visual.baseline' => '基準',
			'visual.changedStatus' => ({required Object percent}) => '変化あり · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => '変化なし · ${percent}%',
			'visual.modeLabel' => 'モード',
			'visual.lastDiffLabel' => '前回差分',
			'visual.thresholdMetric' => 'しきい値',
			'visual.statusLabel' => '状態',
			'visual.statusChanged' => '変化あり',
			'visual.statusUnchanged' => '変化なし',
			'visual.diffTab' => '差分表示',
			'visual.comparisonTitle' => '画像比較',
			'visual.viewOriginal' => '元画像',
			'visual.viewLatest' => '最新',
			'visual.viewBefore' => '変化前',
			'visual.viewDiff' => '差分',
			'visual.noScreenshotYet' => 'まだスクリーンショットがありません。',
			'visual.noVisualChangeYet' => 'まだビジュアル変化は記録されていません。',
			'visual.setAsBaseline' => '基準画像に設定',
			'visual.baselineUpdated' => '基準画像を更新しました。',
			'visual.logChanged' => 'ビジュアル変化を検出',
			'visual.logNoChangeSingle' => 'ビジュアル変化なし',
			'visual.logNoChangeMany' => ({required Object count}) => 'ビジュアル変化なし · ${count}回',
			'visual.notifBadge' => 'ビジュアル',
			'visual.notifDetail' => ({required Object percent}) => 'ビジュアル変化 (+${percent}%)',
			_ => null,
		};
	}
}
