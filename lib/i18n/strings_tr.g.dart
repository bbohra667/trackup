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
class TranslationsTr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.tr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <tr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsTr _root = this; // ignore: unused_field

	@override 
	TranslationsTr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$tr common = _Translations$common$tr._(_root);
	@override late final _Translations$languagePicker$tr languagePicker = _Translations$languagePicker$tr._(_root);
	@override late final _Translations$onboarding$tr onboarding = _Translations$onboarding$tr._(_root);
	@override late final _Translations$home$tr home = _Translations$home$tr._(_root);
	@override late final _Translations$trackSheet$tr trackSheet = _Translations$trackSheet$tr._(_root);
	@override late final _Translations$settings$tr settings = _Translations$settings$tr._(_root);
	@override late final _Translations$permissions$tr permissions = _Translations$permissions$tr._(_root);
	@override late final _Translations$about$tr about = _Translations$about$tr._(_root);
	@override late final _Translations$productDetails$tr productDetails = _Translations$productDetails$tr._(_root);
	@override late final _Translations$update$tr update = _Translations$update$tr._(_root);
	@override late final _Translations$alarm$tr alarm = _Translations$alarm$tr._(_root);
	@override late final _Translations$visual$tr visual = _Translations$visual$tr._(_root);
}

// Path: common
class _Translations$common$tr extends Translations$common$en {
	_Translations$common$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'İptal';
	@override String get save => 'Kaydet';
	@override String get continueLabel => 'Devam Et';
	@override String get close => 'Kapat';
	@override String get search => 'Ara';
	@override String get clear => 'Temizle';
	@override String get done => 'Bitti';
	@override String get reset => 'Sıfırla';
	@override String get paste => 'Yapıştır';
}

// Path: languagePicker
class _Translations$languagePicker$tr extends Translations$languagePicker$en {
	_Translations$languagePicker$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dil Seçin';
	@override String get searchHint => 'Dil veya bölge ara...';
	@override String get defaultBadge => 'Varsayılan';
}

// Path: onboarding
class _Translations$onboarding$tr extends Translations$onboarding$en {
	_Translations$onboarding$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Atla';
	@override String get next => 'İleri';
	@override String get getStarted => 'Başla';
	@override String get languageTitle => 'Dilinizi Seçin';
	@override String get languageBody => 'TrackUp için tercih ettiğiniz dili seçin. İngilizce varsayılan olarak ayarlıdır ve Ayarlar\'dan istediğiniz zaman değiştirebilirsiniz.';
	@override String get chooseLanguage => 'Dili Değiştir';
	@override String get privateTitle => 'Gizlilik Odaklı Tasarım';
	@override String get privateBody => 'Tüm fiyat çıkarımı, anomali tespiti ve fiyat geçmişi yalnızca cihazınızda kalır — hesap veya harici sunucu yoktur.';
	@override String get pickerTitle => 'Mağazada Herhangi Bir Fiyata Dokunun';
	@override String get pickerBody => 'Doğrudan TrackUp içinde gezinin, çerez uyarılarını otomatik kapatın ve takip etmek için fiyata dokunun.';
	@override String get chartsTitle => 'Akıllı Grafikler ve Koruma';
	@override String get chartsBody => '365 günlük fiyat trendlerini ve hedefleri inceleyin; şüpheli düşüşler uyarı öncesi otomatik olarak doğrulanır.';
	@override String get alertsTitle => 'Anlık Uyarılar ve Sessiz Saatler';
	@override String get alertsBody => 'Fiyat düştüğünde, hedefinize ulaştığında veya stoğa girdiğinde sessiz saatlerle uyumlu bildirimler alın.';
	@override String get openSourceTitle => '%100 Açık Kaynak ve Sınırsız';
	@override String get openSourceBody => 'Abonelik yok, ödeme duvarı yok, reklam yok ve ürün sınırı yok. TrackUp\'taki her özellik herkes için ücretsizdir.';
	@override String get notificationsTitle => 'Fiyat Düşüşü Bildirimlerine İzin Ver';
	@override String get notificationsBody => 'Takip edilen bir fiyat düştüğünde, hedefinize ulaştığında veya stoğa girdiğinde anında bildirim alın.';
	@override String get allowNotifications => 'Bildirimlere İzin Ver';
	@override String get notificationsEnabled => 'Bildirimler Etkin';
	@override String get batteryTitle => 'Kısıtlamasız Arka Plan Kontrolleri';
	@override String get batteryBody => 'Zamanlanmış fiyat kontrollerinin güvenilir çalışması için Android Pil Optimizasyonunda TrackUp\'ı Kısıtlanmamış yapın.';
	@override String get openBatterySettings => 'Pil Ayarlarını Aç';
	@override String get batteryUnrestricted => 'Pil Kısıtlamasız';
}

// Path: home
class _Translations$home$tr extends Translations$home$en {
	_Translations$home$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Klasör Görünümü';
	@override String get listView => 'Liste Görünümü';
	@override String get sortWatchlist => 'Listeyi Sırala';
	@override String get notifications => 'Bildirimler';
	@override String get settings => 'Ayarlar';
	@override String get search => 'Ara';
	@override String get clearSelection => 'Seçimi Temizle';
	@override String get backToFolders => 'Klasörlere Dön';
	@override String get selectAll => 'Tümünü Seç';
	@override String get pauseSelected => 'Seçilenleri Duraklat';
	@override String get resumeSelected => 'Seçilenleri Sürdür';
	@override String get deleteSelected => 'Seçilenleri Sil';
	@override String get totalSaved => 'Toplam Tasarruf';
	@override String get checkAll => 'Tümünü Kontrol Et';
	@override String get tracked => 'Takip Edilen';
	@override String get priceDrops => 'İndirimler';
	@override String get lastCheck => 'Son Kontrol';
	@override String get filterAll => 'Tümü';
	@override String get filterActive => 'Aktif';
	@override String get filterPriceDropped => 'Fiyat Düştü';
	@override String get filterTargetHit => 'Hedefe Ulaştı';
	@override String get filterErrors => 'Hatalar';
	@override String get filterPaused => 'Duraklatıldı';
	@override String get trackProduct => 'Ürün Takip Et';
	@override String get trackFirstProduct => 'İlk Ürünü Takip Et';
	@override String get resetFilters => 'Filtreleri Sıfırla';
	@override String get emptyTitle => 'İzleme listeniz hazır';
	@override String get emptyBody => 'Cihazınızda gizli fiyat takibini başlatmak için bir mağaza bağlantısı ekleyin ve sayfadaki fiyata dokunun.';
	@override String get noMatchTitle => 'Eşleşen öğe yok';
	@override String get noMatchBody => 'Filtreleri değiştirmeyi veya mevcut seçimi temizlemeyi deneyin.';
	@override String get checking => 'Kontrol ediliyor...';
}

// Path: trackSheet
class _Translations$trackSheet$tr extends Translations$trackSheet$en {
	_Translations$trackSheet$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ürün Takip Et';
	@override String get subtitle => 'Sayfayı yüklemek ve fiyatı seçmek için herhangi bir mağaza ürün bağlantısı girin veya yapıştırın.';
	@override String get urlLabel => 'Ürün URL\'si';
	@override String get pasteFromClipboard => 'Panodan Yapıştır';
	@override String get continueLabel => 'Devam Et';
	@override String get clearUrl => 'URL\'yi Temizle';
	@override String get invalidUrl => 'Geçerli bir http:// veya https:// ürün URL\'si girin';
	@override String get emptyClipboard => 'Panoda bağlantı bulunamadı.';
}

// Path: settings
class _Translations$settings$tr extends Translations$settings$en {
	_Translations$settings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ayarlar';
	@override String get appearance => 'Görünüm';
	@override String get theme => 'Tema';
	@override String get themeSystem => 'Sistem';
	@override String get themeLight => 'Açık';
	@override String get themeDark => 'Koyu';
	@override String get dynamicColors => 'Dinamik Renkler';
	@override String get dynamicColorsSubtitle => 'Desteklendiğinde duvar kağıdı paletine uyarla';
	@override String get accentTone => 'Vurgu Rengi';
	@override String get language => 'Dil';
	@override String get displaySize => 'Ekran Boyutu (DPI)';
	@override String get displaySizeSubtitle => 'Tüm uygulama arayüzünü yeniden boyutlandır';
	@override String get trackingNotifications => 'Takip ve Bildirimler';
	@override String get checkInterval => 'Kontrol Aralığı';
	@override String get defaultCurrency => 'Varsayılan Para Birimi';
	@override String get lastBackgroundSweep => 'Son Arka Plan Taraması';
	@override String get noSweepYet => 'Henüz arka plan taraması kaydedilmedi';
	@override String get headsUpPriceRises => 'Fiyat Artışları İçin Anlık Uyarı';
	@override String get headsUpSubtitle => 'Öncelikli açılır banner\'lar göster';
	@override String get desktopWebView => 'Varsayılan Masaüstü WebView';
	@override String get desktopWebViewSubtitle => 'Masaüstü Chrome user-agent kullan';
	@override String get adBlocker => 'Reklam Engelleyici';
	@override String get quietHours => 'Sessiz Saatler';
	@override String get organizationApp => 'Düzenleme ve Uygulama';
	@override String get manageTags => 'Etiketleri Yönet';
	@override String get backupRestore => 'Yedekle ve Geri Yükle';
	@override String get recentlyDeleted => 'Son Silinenler';
	@override String get permissions => 'İzinler';
	@override String get aboutTrackUp => 'TrackUp Hakkında';
	@override String get autoCheckUpdates => 'Güncellemeleri Otomatik Denetle';
	@override String get autoCheckUpdatesSubtitle => 'Uygulama açılırken GitHub Releases\'ı denetle';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start} - ${end} arası tüm uyarıları sessize al';
	@override String get quietHoursSheetDesc => 'Bu zaman aralığında tüm bildirimleri ve yüksek öncelikli alarmları sessize al.';
	@override String get quietHoursStart => 'Başlangıç Saati';
	@override String get quietHoursEnd => 'Bitiş Saati';
	@override String get saveQuietHours => 'Sessiz Saatleri Kaydet';
	@override String get quietHoursAllowAlarms => 'Yüksek Öncelikli Alarmlara İzin Ver';
	@override String get quietHoursAllowAlarmsSubtitle => 'Sessiz Saatlerde tam ekran alarmları çalmaya devam et';
}

// Path: permissions
class _Translations$permissions$tr extends Translations$permissions$en {
	_Translations$permissions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'İzinler';
	@override String get refreshStatus => 'Durumu Yenile';
	@override String get priceDropNotifications => 'Fiyat Düşüşü Bildirimleri';
	@override String get priceDropNotificationsDesc => 'Fiyatlar düştüğünde veya hedefinize ulaştığında TrackUp\'ın bildirim göstermesine izin verir.';
	@override String get enableNotifications => 'Bildirimleri Etkinleştir';
	@override String get granted => 'İzin Verildi';
	@override String get unrestrictedBackgroundChecks => 'Kısıtlamasız Arka Plan Kontrolleri';
	@override String get unrestrictedBackgroundChecksDesc => 'TrackUp\'ı Kısıtlanmamış yapabilmeniz için Android Pil Optimizasyonunu açar.';
	@override String get openBatterySettings => 'Pil Ayarlarını Aç';
	@override String get unrestricted => 'Kısıtlamasız';
	@override String get lastBackgroundSweep => 'Son Arka Plan Taraması';
	@override String get openSystemSettings => 'Sistem Ayarlarını Aç';
	@override String get alarmsReminders => 'Alarmlar ve Hatırlatıcılar';
	@override String get alarmsRemindersDesc => 'Yüksek öncelikli öğelerin hemen alarm vermesini sağlar (Sessiz Saatlere uyar).';
	@override String get allowed => 'İzin verildi';
	@override String get openAlarmSettings => 'Alarm Ayarlarını Aç';
	@override String get fullScreenAlarms => 'Tam Ekran Alarmlar';
	@override String get fullScreenAlarmsDesc => 'Yüksek öncelikli alarmların kilit ekranında ve diğer uygulamaların üzerinde tam ekran görünmesini sağlar.';
	@override String get openFullScreenAlarmSettings => 'Tam Ekran Ayarlarını Aç';
}

// Path: about
class _Translations$about$tr extends Translations$about$en {
	_Translations$about$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp Hakkında';
	@override String get appName => 'TrackUp';
	@override String get description => 'Cihazınızda %100 yerel çalışan, tamamen açık kaynaklı ve gizli bir fiyat takipçisi. Hesap yok, reklam yok, veri toplama yok.';
	@override String get builtBy => 'Geliştirici: Burhanuddin Bohra';
	@override String get version => 'Sürüm';
	@override String get diagnosticsDebug => 'Tanılama ve Hata Ayıklama';
	@override String get sourceCode => 'Kaynak Kodu';
	@override String get releasesUpdates => 'Sürümler ve Güncellemeler';
	@override String get releasesSubtitle => 'Yeni APK\'lar için GitHub Releases\'a bakın';
	@override String get reportBug => 'Hata Bildir veya Özellik İste';
	@override String get reportBugSubtitle => 'GitHub\'da issue aç';
	@override String get license => 'Lisans';
	@override String get licenseSubtitle => 'Apache Lisansı 2.0';
	@override String get openSourceLicenses => 'Açık Kaynak Lisansları';
	@override String get openSourceLicensesSubtitle => 'Üçüncü taraf paket bildirimlerini görüntüle';
	@override String get openLinkError => 'Bağlantı tarayıcıda açılamadı.';
	@override String get checkForUpdates => 'Güncellemeleri Denetle';
	@override String get checkingForUpdates => 'GitHub Releases denetleniyor...';
	@override String get upToDate => 'Zaten en güncel sürümü kullanıyorsunuz.';
	@override String get updateCheckFailed => 'Şu anda güncellemeler denetlenemedi.';
}

// Path: productDetails
class _Translations$productDetails$tr extends Translations$productDetails$en {
	_Translations$productDetails$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get current => 'Güncel';
	@override String get target => 'Hedef';
	@override String get notSet => 'Ayarlanmadı';
	@override String lowest({required Object range}) => 'En Düşük (${range})';
	@override String highest({required Object range}) => 'En Yüksek (${range})';
	@override String get priceHistory => 'Fiyat Geçmişi';
	@override String get watchLog => 'Takip Günlüğü';
	@override String get checkNow => 'Şimdi Kontrol Et';
	@override String get clearLog => 'Günlüğü Temizle';
	@override String get watchLogCleared => 'Takip günlüğü temizlendi.';
}

// Path: update
class _Translations$update$tr extends Translations$update$en {
	_Translations$update$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Güncelleme Mevcut';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Yenilikler';
	@override String get noReleaseNotes => 'Hata düzeltmeleri ve performans iyileştirmeleri.';
	@override String get updateNow => 'Şimdi Güncelle';
	@override String get downloadApk => 'APK İndir';
	@override String downloading({required Object percent}) => 'APK indiriliyor... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 sağlama toplamı doğrulanıyor...';
	@override String get startingInstaller => 'Android yükleyicisi açılıyor...';
	@override String savedToDownloads({required Object path}) => '${path} konumuna kaydedildi';
	@override String get installPermissionNeeded => 'Android ayarlarından TrackUp\'ın güncelleme yüklemesine izin verin, ardından Şimdi Güncelle\'ye tekrar dokunun.';
	@override String get openSettings => 'Ayarları Aç';
	@override String get skipVersion => 'Bu sürümü atla';
	@override String get viewOnGithub => 'GitHub\'da Görüntüle';
	@override String get cancelDownload => 'İptal';
	@override String downloadFailed({required Object error}) => 'Güncelleme başarısız oldu: ${error}';
}

// Path: alarm
class _Translations$alarm$tr extends Translations$alarm$en {
	_Translations$alarm$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Yüksek Öncelikli Alarm';
	@override String get subtitleDefault => 'Alarm tarzı uyarı ver (Sessiz Saatlere uyar)';
	@override String get subtitlePrice => 'Fiyat değişiminde alarm (Sessiz Saatlere uyar)';
	@override String get subtitleVisual => 'Önemli görsel değişimde alarm (Sessiz Saatlere uyar)';
	@override String get badge => 'Alarm';
	@override String get permissionSnackBar => 'Yüksek öncelikli alarmların güvenilir çalışması için TrackUp\'a "Alarmlar ve hatırlatıcılar" izni verin.';
}

// Path: visual
class _Translations$visual$tr extends Translations$visual$en {
	_Translations$visual$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Fiyat Seç';
	@override String get trackVisual => 'Görsel İzle';
	@override String get badge => 'Görsel';
	@override String get visualWatch => 'Görsel izleme';
	@override String get fullView => 'Tam Görünüm';
	@override String get cropRegion => 'Alan Kırp';
	@override String get cropHint => 'İzlenecek alanı çerçevelemek için kutuyu veya köşeleri sürükleyin.';
	@override String get scrollHint => 'İzlemek istediğiniz bölüme kaydırın ve yakalayın.';
	@override String get capturing => 'Yakalanıyor...';
	@override String get captureAndTrack => 'Yakala ve İzle';
	@override String get captureFailed => 'Ekran görüntüsü alınamadı. Tekrar deneyin.';
	@override String get confirmTitle => 'Görsel Değişiklikleri İzle';
	@override String get watchName => 'İzleme Adı';
	@override String alertThresholdTitle({required Object percent}) => 'Uyarı Eşiği: ${percent}% görsel değişim';
	@override String alertThresholdSubtitle({required Object percent}) => 'Yakalanan alanın en az ${percent}% kadarı değiştiğinde bildir.';
	@override String get thresholdLabel => 'Görsel Değişim Eşiği';
	@override String get updateBaseline => 'Temeli Güncelle';
	@override String get saveVisualWatch => 'Görsel İzlemeyi Kaydet';
	@override String get recaptureArea => 'Sayfayı / Alanı Yeniden Yakala';
	@override String get recaptureShort => 'Yeniden Yakala';
	@override String get baseline => 'Temel';
	@override String changedStatus({required Object percent}) => 'Değişti · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Değişim yok · ${percent}%';
	@override String get modeLabel => 'Mod';
	@override String get lastDiffLabel => 'Son Fark';
	@override String get thresholdMetric => 'Eşik';
	@override String get statusLabel => 'Durum';
	@override String get statusChanged => 'Değişti';
	@override String get statusUnchanged => 'Değişmedi';
	@override String get diffTab => 'Görsel Fark';
	@override String get comparisonTitle => 'Görsel Karşılaştırma';
	@override String get viewOriginal => 'Orijinal';
	@override String get viewLatest => 'Son';
	@override String get viewBefore => 'Önce';
	@override String get viewDiff => 'Fark';
	@override String get noScreenshotYet => 'Henüz ekran görüntüsü alınmadı.';
	@override String get noVisualChangeYet => 'Henüz görsel değişiklik kaydedilmedi.';
	@override String get setAsBaseline => 'Temel Olarak Ayarla';
	@override String get baselineUpdated => 'Temel ekran görüntüsü güncellendi.';
	@override String get logChanged => 'Görsel değişiklik algılandı';
	@override String get logNoChangeSingle => 'Görsel değişiklik yok';
	@override String logNoChangeMany({required Object count}) => 'Görsel değişiklik yok · ${count} kontrol';
	@override String get notifBadge => 'GÖRSEL';
	@override String notifDetail({required Object percent}) => 'Görsel değişiklik (+${percent}%)';
}

/// The flat map containing all translations for locale <tr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'İptal',
			'common.save' => 'Kaydet',
			'common.continueLabel' => 'Devam Et',
			'common.close' => 'Kapat',
			'common.search' => 'Ara',
			'common.clear' => 'Temizle',
			'common.done' => 'Bitti',
			'common.reset' => 'Sıfırla',
			'common.paste' => 'Yapıştır',
			'languagePicker.title' => 'Dil Seçin',
			'languagePicker.searchHint' => 'Dil veya bölge ara...',
			'languagePicker.defaultBadge' => 'Varsayılan',
			'onboarding.skip' => 'Atla',
			'onboarding.next' => 'İleri',
			'onboarding.getStarted' => 'Başla',
			'onboarding.languageTitle' => 'Dilinizi Seçin',
			'onboarding.languageBody' => 'TrackUp için tercih ettiğiniz dili seçin. İngilizce varsayılan olarak ayarlıdır ve Ayarlar\'dan istediğiniz zaman değiştirebilirsiniz.',
			'onboarding.chooseLanguage' => 'Dili Değiştir',
			'onboarding.privateTitle' => 'Gizlilik Odaklı Tasarım',
			'onboarding.privateBody' => 'Tüm fiyat çıkarımı, anomali tespiti ve fiyat geçmişi yalnızca cihazınızda kalır — hesap veya harici sunucu yoktur.',
			'onboarding.pickerTitle' => 'Mağazada Herhangi Bir Fiyata Dokunun',
			'onboarding.pickerBody' => 'Doğrudan TrackUp içinde gezinin, çerez uyarılarını otomatik kapatın ve takip etmek için fiyata dokunun.',
			'onboarding.chartsTitle' => 'Akıllı Grafikler ve Koruma',
			'onboarding.chartsBody' => '365 günlük fiyat trendlerini ve hedefleri inceleyin; şüpheli düşüşler uyarı öncesi otomatik olarak doğrulanır.',
			'onboarding.alertsTitle' => 'Anlık Uyarılar ve Sessiz Saatler',
			'onboarding.alertsBody' => 'Fiyat düştüğünde, hedefinize ulaştığında veya stoğa girdiğinde sessiz saatlerle uyumlu bildirimler alın.',
			'onboarding.openSourceTitle' => '%100 Açık Kaynak ve Sınırsız',
			'onboarding.openSourceBody' => 'Abonelik yok, ödeme duvarı yok, reklam yok ve ürün sınırı yok. TrackUp\'taki her özellik herkes için ücretsizdir.',
			'onboarding.notificationsTitle' => 'Fiyat Düşüşü Bildirimlerine İzin Ver',
			'onboarding.notificationsBody' => 'Takip edilen bir fiyat düştüğünde, hedefinize ulaştığında veya stoğa girdiğinde anında bildirim alın.',
			'onboarding.allowNotifications' => 'Bildirimlere İzin Ver',
			'onboarding.notificationsEnabled' => 'Bildirimler Etkin',
			'onboarding.batteryTitle' => 'Kısıtlamasız Arka Plan Kontrolleri',
			'onboarding.batteryBody' => 'Zamanlanmış fiyat kontrollerinin güvenilir çalışması için Android Pil Optimizasyonunda TrackUp\'ı Kısıtlanmamış yapın.',
			'onboarding.openBatterySettings' => 'Pil Ayarlarını Aç',
			'onboarding.batteryUnrestricted' => 'Pil Kısıtlamasız',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Klasör Görünümü',
			'home.listView' => 'Liste Görünümü',
			'home.sortWatchlist' => 'Listeyi Sırala',
			'home.notifications' => 'Bildirimler',
			'home.settings' => 'Ayarlar',
			'home.search' => 'Ara',
			'home.clearSelection' => 'Seçimi Temizle',
			'home.backToFolders' => 'Klasörlere Dön',
			'home.selectAll' => 'Tümünü Seç',
			'home.pauseSelected' => 'Seçilenleri Duraklat',
			'home.resumeSelected' => 'Seçilenleri Sürdür',
			'home.deleteSelected' => 'Seçilenleri Sil',
			'home.totalSaved' => 'Toplam Tasarruf',
			'home.checkAll' => 'Tümünü Kontrol Et',
			'home.tracked' => 'Takip Edilen',
			'home.priceDrops' => 'İndirimler',
			'home.lastCheck' => 'Son Kontrol',
			'home.filterAll' => 'Tümü',
			'home.filterActive' => 'Aktif',
			'home.filterPriceDropped' => 'Fiyat Düştü',
			'home.filterTargetHit' => 'Hedefe Ulaştı',
			'home.filterErrors' => 'Hatalar',
			'home.filterPaused' => 'Duraklatıldı',
			'home.trackProduct' => 'Ürün Takip Et',
			'home.trackFirstProduct' => 'İlk Ürünü Takip Et',
			'home.resetFilters' => 'Filtreleri Sıfırla',
			'home.emptyTitle' => 'İzleme listeniz hazır',
			'home.emptyBody' => 'Cihazınızda gizli fiyat takibini başlatmak için bir mağaza bağlantısı ekleyin ve sayfadaki fiyata dokunun.',
			'home.noMatchTitle' => 'Eşleşen öğe yok',
			'home.noMatchBody' => 'Filtreleri değiştirmeyi veya mevcut seçimi temizlemeyi deneyin.',
			'home.checking' => 'Kontrol ediliyor...',
			'trackSheet.title' => 'Ürün Takip Et',
			'trackSheet.subtitle' => 'Sayfayı yüklemek ve fiyatı seçmek için herhangi bir mağaza ürün bağlantısı girin veya yapıştırın.',
			'trackSheet.urlLabel' => 'Ürün URL\'si',
			'trackSheet.pasteFromClipboard' => 'Panodan Yapıştır',
			'trackSheet.continueLabel' => 'Devam Et',
			'trackSheet.clearUrl' => 'URL\'yi Temizle',
			'trackSheet.invalidUrl' => 'Geçerli bir http:// veya https:// ürün URL\'si girin',
			'trackSheet.emptyClipboard' => 'Panoda bağlantı bulunamadı.',
			'settings.title' => 'Ayarlar',
			'settings.appearance' => 'Görünüm',
			'settings.theme' => 'Tema',
			'settings.themeSystem' => 'Sistem',
			'settings.themeLight' => 'Açık',
			'settings.themeDark' => 'Koyu',
			'settings.dynamicColors' => 'Dinamik Renkler',
			'settings.dynamicColorsSubtitle' => 'Desteklendiğinde duvar kağıdı paletine uyarla',
			'settings.accentTone' => 'Vurgu Rengi',
			'settings.language' => 'Dil',
			'settings.displaySize' => 'Ekran Boyutu (DPI)',
			'settings.displaySizeSubtitle' => 'Tüm uygulama arayüzünü yeniden boyutlandır',
			'settings.trackingNotifications' => 'Takip ve Bildirimler',
			'settings.checkInterval' => 'Kontrol Aralığı',
			'settings.defaultCurrency' => 'Varsayılan Para Birimi',
			'settings.lastBackgroundSweep' => 'Son Arka Plan Taraması',
			'settings.noSweepYet' => 'Henüz arka plan taraması kaydedilmedi',
			'settings.headsUpPriceRises' => 'Fiyat Artışları İçin Anlık Uyarı',
			'settings.headsUpSubtitle' => 'Öncelikli açılır banner\'lar göster',
			'settings.desktopWebView' => 'Varsayılan Masaüstü WebView',
			'settings.desktopWebViewSubtitle' => 'Masaüstü Chrome user-agent kullan',
			'settings.adBlocker' => 'Reklam Engelleyici',
			'settings.quietHours' => 'Sessiz Saatler',
			'settings.organizationApp' => 'Düzenleme ve Uygulama',
			'settings.manageTags' => 'Etiketleri Yönet',
			'settings.backupRestore' => 'Yedekle ve Geri Yükle',
			'settings.recentlyDeleted' => 'Son Silinenler',
			'settings.permissions' => 'İzinler',
			'settings.aboutTrackUp' => 'TrackUp Hakkında',
			'settings.autoCheckUpdates' => 'Güncellemeleri Otomatik Denetle',
			'settings.autoCheckUpdatesSubtitle' => 'Uygulama açılırken GitHub Releases\'ı denetle',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start} - ${end} arası tüm uyarıları sessize al',
			'settings.quietHoursSheetDesc' => 'Bu zaman aralığında tüm bildirimleri ve yüksek öncelikli alarmları sessize al.',
			'settings.quietHoursStart' => 'Başlangıç Saati',
			'settings.quietHoursEnd' => 'Bitiş Saati',
			'settings.saveQuietHours' => 'Sessiz Saatleri Kaydet',
			'settings.quietHoursAllowAlarms' => 'Yüksek Öncelikli Alarmlara İzin Ver',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Sessiz Saatlerde tam ekran alarmları çalmaya devam et',
			'permissions.title' => 'İzinler',
			'permissions.refreshStatus' => 'Durumu Yenile',
			'permissions.priceDropNotifications' => 'Fiyat Düşüşü Bildirimleri',
			'permissions.priceDropNotificationsDesc' => 'Fiyatlar düştüğünde veya hedefinize ulaştığında TrackUp\'ın bildirim göstermesine izin verir.',
			'permissions.enableNotifications' => 'Bildirimleri Etkinleştir',
			'permissions.granted' => 'İzin Verildi',
			'permissions.unrestrictedBackgroundChecks' => 'Kısıtlamasız Arka Plan Kontrolleri',
			'permissions.unrestrictedBackgroundChecksDesc' => 'TrackUp\'ı Kısıtlanmamış yapabilmeniz için Android Pil Optimizasyonunu açar.',
			'permissions.openBatterySettings' => 'Pil Ayarlarını Aç',
			'permissions.unrestricted' => 'Kısıtlamasız',
			'permissions.lastBackgroundSweep' => 'Son Arka Plan Taraması',
			'permissions.openSystemSettings' => 'Sistem Ayarlarını Aç',
			'permissions.alarmsReminders' => 'Alarmlar ve Hatırlatıcılar',
			'permissions.alarmsRemindersDesc' => 'Yüksek öncelikli öğelerin hemen alarm vermesini sağlar (Sessiz Saatlere uyar).',
			'permissions.allowed' => 'İzin verildi',
			'permissions.openAlarmSettings' => 'Alarm Ayarlarını Aç',
			'permissions.fullScreenAlarms' => 'Tam Ekran Alarmlar',
			'permissions.fullScreenAlarmsDesc' => 'Yüksek öncelikli alarmların kilit ekranında ve diğer uygulamaların üzerinde tam ekran görünmesini sağlar.',
			'permissions.openFullScreenAlarmSettings' => 'Tam Ekran Ayarlarını Aç',
			'about.title' => 'TrackUp Hakkında',
			'about.appName' => 'TrackUp',
			'about.description' => 'Cihazınızda %100 yerel çalışan, tamamen açık kaynaklı ve gizli bir fiyat takipçisi. Hesap yok, reklam yok, veri toplama yok.',
			'about.builtBy' => 'Geliştirici: Burhanuddin Bohra',
			'about.version' => 'Sürüm',
			'about.diagnosticsDebug' => 'Tanılama ve Hata Ayıklama',
			'about.sourceCode' => 'Kaynak Kodu',
			'about.releasesUpdates' => 'Sürümler ve Güncellemeler',
			'about.releasesSubtitle' => 'Yeni APK\'lar için GitHub Releases\'a bakın',
			'about.reportBug' => 'Hata Bildir veya Özellik İste',
			'about.reportBugSubtitle' => 'GitHub\'da issue aç',
			'about.license' => 'Lisans',
			'about.licenseSubtitle' => 'Apache Lisansı 2.0',
			'about.openSourceLicenses' => 'Açık Kaynak Lisansları',
			'about.openSourceLicensesSubtitle' => 'Üçüncü taraf paket bildirimlerini görüntüle',
			'about.openLinkError' => 'Bağlantı tarayıcıda açılamadı.',
			'about.checkForUpdates' => 'Güncellemeleri Denetle',
			'about.checkingForUpdates' => 'GitHub Releases denetleniyor...',
			'about.upToDate' => 'Zaten en güncel sürümü kullanıyorsunuz.',
			'about.updateCheckFailed' => 'Şu anda güncellemeler denetlenemedi.',
			'productDetails.current' => 'Güncel',
			'productDetails.target' => 'Hedef',
			'productDetails.notSet' => 'Ayarlanmadı',
			'productDetails.lowest' => ({required Object range}) => 'En Düşük (${range})',
			'productDetails.highest' => ({required Object range}) => 'En Yüksek (${range})',
			'productDetails.priceHistory' => 'Fiyat Geçmişi',
			'productDetails.watchLog' => 'Takip Günlüğü',
			'productDetails.checkNow' => 'Şimdi Kontrol Et',
			'productDetails.clearLog' => 'Günlüğü Temizle',
			'productDetails.watchLogCleared' => 'Takip günlüğü temizlendi.',
			'update.title' => 'Güncelleme Mevcut',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Yenilikler',
			'update.noReleaseNotes' => 'Hata düzeltmeleri ve performans iyileştirmeleri.',
			'update.updateNow' => 'Şimdi Güncelle',
			'update.downloadApk' => 'APK İndir',
			'update.downloading' => ({required Object percent}) => 'APK indiriliyor... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 sağlama toplamı doğrulanıyor...',
			'update.startingInstaller' => 'Android yükleyicisi açılıyor...',
			'update.savedToDownloads' => ({required Object path}) => '${path} konumuna kaydedildi',
			'update.installPermissionNeeded' => 'Android ayarlarından TrackUp\'ın güncelleme yüklemesine izin verin, ardından Şimdi Güncelle\'ye tekrar dokunun.',
			'update.openSettings' => 'Ayarları Aç',
			'update.skipVersion' => 'Bu sürümü atla',
			'update.viewOnGithub' => 'GitHub\'da Görüntüle',
			'update.cancelDownload' => 'İptal',
			'update.downloadFailed' => ({required Object error}) => 'Güncelleme başarısız oldu: ${error}',
			'alarm.title' => 'Yüksek Öncelikli Alarm',
			'alarm.subtitleDefault' => 'Alarm tarzı uyarı ver (Sessiz Saatlere uyar)',
			'alarm.subtitlePrice' => 'Fiyat değişiminde alarm (Sessiz Saatlere uyar)',
			'alarm.subtitleVisual' => 'Önemli görsel değişimde alarm (Sessiz Saatlere uyar)',
			'alarm.badge' => 'Alarm',
			'alarm.permissionSnackBar' => 'Yüksek öncelikli alarmların güvenilir çalışması için TrackUp\'a "Alarmlar ve hatırlatıcılar" izni verin.',
			'visual.pickPrice' => 'Fiyat Seç',
			'visual.trackVisual' => 'Görsel İzle',
			'visual.badge' => 'Görsel',
			'visual.visualWatch' => 'Görsel izleme',
			'visual.fullView' => 'Tam Görünüm',
			'visual.cropRegion' => 'Alan Kırp',
			'visual.cropHint' => 'İzlenecek alanı çerçevelemek için kutuyu veya köşeleri sürükleyin.',
			'visual.scrollHint' => 'İzlemek istediğiniz bölüme kaydırın ve yakalayın.',
			'visual.capturing' => 'Yakalanıyor...',
			'visual.captureAndTrack' => 'Yakala ve İzle',
			'visual.captureFailed' => 'Ekran görüntüsü alınamadı. Tekrar deneyin.',
			'visual.confirmTitle' => 'Görsel Değişiklikleri İzle',
			'visual.watchName' => 'İzleme Adı',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Uyarı Eşiği: ${percent}% görsel değişim',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Yakalanan alanın en az ${percent}% kadarı değiştiğinde bildir.',
			'visual.thresholdLabel' => 'Görsel Değişim Eşiği',
			'visual.updateBaseline' => 'Temeli Güncelle',
			'visual.saveVisualWatch' => 'Görsel İzlemeyi Kaydet',
			'visual.recaptureArea' => 'Sayfayı / Alanı Yeniden Yakala',
			'visual.recaptureShort' => 'Yeniden Yakala',
			'visual.baseline' => 'Temel',
			'visual.changedStatus' => ({required Object percent}) => 'Değişti · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Değişim yok · ${percent}%',
			'visual.modeLabel' => 'Mod',
			'visual.lastDiffLabel' => 'Son Fark',
			'visual.thresholdMetric' => 'Eşik',
			'visual.statusLabel' => 'Durum',
			'visual.statusChanged' => 'Değişti',
			'visual.statusUnchanged' => 'Değişmedi',
			'visual.diffTab' => 'Görsel Fark',
			'visual.comparisonTitle' => 'Görsel Karşılaştırma',
			'visual.viewOriginal' => 'Orijinal',
			'visual.viewLatest' => 'Son',
			'visual.viewBefore' => 'Önce',
			'visual.viewDiff' => 'Fark',
			'visual.noScreenshotYet' => 'Henüz ekran görüntüsü alınmadı.',
			'visual.noVisualChangeYet' => 'Henüz görsel değişiklik kaydedilmedi.',
			'visual.setAsBaseline' => 'Temel Olarak Ayarla',
			'visual.baselineUpdated' => 'Temel ekran görüntüsü güncellendi.',
			'visual.logChanged' => 'Görsel değişiklik algılandı',
			'visual.logNoChangeSingle' => 'Görsel değişiklik yok',
			'visual.logNoChangeMany' => ({required Object count}) => 'Görsel değişiklik yok · ${count} kontrol',
			'visual.notifBadge' => 'GÖRSEL',
			'visual.notifDetail' => ({required Object percent}) => 'Görsel değişiklik (+${percent}%)',
			_ => null,
		};
	}
}
