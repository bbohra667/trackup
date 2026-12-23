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
class TranslationsId extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsId({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.id,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <id>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsId _root = this; // ignore: unused_field

	@override 
	TranslationsId $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsId(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$id common = _Translations$common$id._(_root);
	@override late final _Translations$languagePicker$id languagePicker = _Translations$languagePicker$id._(_root);
	@override late final _Translations$onboarding$id onboarding = _Translations$onboarding$id._(_root);
	@override late final _Translations$home$id home = _Translations$home$id._(_root);
	@override late final _Translations$trackSheet$id trackSheet = _Translations$trackSheet$id._(_root);
	@override late final _Translations$settings$id settings = _Translations$settings$id._(_root);
	@override late final _Translations$permissions$id permissions = _Translations$permissions$id._(_root);
	@override late final _Translations$about$id about = _Translations$about$id._(_root);
	@override late final _Translations$productDetails$id productDetails = _Translations$productDetails$id._(_root);
	@override late final _Translations$update$id update = _Translations$update$id._(_root);
	@override late final _Translations$alarm$id alarm = _Translations$alarm$id._(_root);
	@override late final _Translations$visual$id visual = _Translations$visual$id._(_root);
}

// Path: common
class _Translations$common$id extends Translations$common$en {
	_Translations$common$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Batal';
	@override String get save => 'Simpan';
	@override String get continueLabel => 'Lanjutkan';
	@override String get close => 'Tutup';
	@override String get search => 'Cari';
	@override String get clear => 'Hapus';
	@override String get done => 'Selesai';
	@override String get reset => 'Reset';
	@override String get paste => 'Tempel';
}

// Path: languagePicker
class _Translations$languagePicker$id extends Translations$languagePicker$en {
	_Translations$languagePicker$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pilih Bahasa';
	@override String get searchHint => 'Cari bahasa atau wilayah...';
	@override String get defaultBadge => 'Default';
}

// Path: onboarding
class _Translations$onboarding$id extends Translations$onboarding$en {
	_Translations$onboarding$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Lewati';
	@override String get next => 'Berikutnya';
	@override String get getStarted => 'Mulai';
	@override String get languageTitle => 'Pilih Bahasa Anda';
	@override String get languageBody => 'Pilih bahasa pilihan Anda untuk TrackUp. Bahasa Inggris diatur secara default dan dapat diubah kapan saja di Pengaturan.';
	@override String get chooseLanguage => 'Ubah Bahasa';
	@override String get privateTitle => 'Privasi Terjaga Sejak Awal';
	@override String get privateBody => 'Semua ekstraksi harga, deteksi anomali, dan riwayat harga tetap di perangkat Anda — tanpa akun atau server eksternal.';
	@override String get pickerTitle => 'Ketuk Harga di Toko Mana Saja';
	@override String get pickerBody => 'Jelajahi langsung di TrackUp, tutup popup cookie otomatis, dan ketuk label harga untuk mulai memantau.';
	@override String get chartsTitle => 'Grafik Cerdas & Perlindungan Karantina';
	@override String get chartsBody => 'Lihat tren harga 365 hari dan target harga sementara penurunan mencurigakan diverifikasi otomatis sebelum memberi tahu Anda.';
	@override String get alertsTitle => 'Peringatan Instan dengan Jam Tenang';
	@override String get alertsBody => 'Dapatkan notifikasi saat harga turun, mencapai target, atau tersedia lagi — lengkap dengan jam tenang & kartu promo.';
	@override String get openSourceTitle => '100% Open Source & Tanpa Batas';
	@override String get openSourceBody => 'Tanpa langganan, tanpa paywall, tanpa iklan, dan tanpa batas item. Semua fitur TrackUp gratis untuk semua orang.';
	@override String get notificationsTitle => 'Izinkan Notifikasi Penurunan Harga';
	@override String get notificationsBody => 'Aktifkan notifikasi agar TrackUp dapat segera memberi tahu Anda saat harga turun, mencapai target, atau stok tersedia kembali.';
	@override String get allowNotifications => 'Izinkan Notifikasi';
	@override String get notificationsEnabled => 'Notifikasi Diaktifkan';
	@override String get batteryTitle => 'Pemeriksaan Latar Belakang Tanpa Batas';
	@override String get batteryBody => 'Atur TrackUp ke Tidak Dibatasi di Pengoptimalan Baterai Android agar pemeriksaan terjadwal berjalan andal di latar belakang.';
	@override String get openBatterySettings => 'Buka Pengaturan Baterai';
	@override String get batteryUnrestricted => 'Baterai Tidak Dibatasi';
}

// Path: home
class _Translations$home$id extends Translations$home$en {
	_Translations$home$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Tampilan Folder';
	@override String get listView => 'Tampilan Daftar';
	@override String get sortWatchlist => 'Urutkan Daftar';
	@override String get notifications => 'Notifikasi';
	@override String get settings => 'Pengaturan';
	@override String get search => 'Cari';
	@override String get clearSelection => 'Hapus Pilihan';
	@override String get backToFolders => 'Kembali ke Folder';
	@override String get selectAll => 'Pilih Semua';
	@override String get pauseSelected => 'Jeda Pilihan';
	@override String get resumeSelected => 'Lanjutkan Pilihan';
	@override String get deleteSelected => 'Hapus Pilihan';
	@override String get totalSaved => 'Total Dihemat';
	@override String get checkAll => 'Periksa Semua';
	@override String get tracked => 'Dipantau';
	@override String get priceDrops => 'Harga Turun';
	@override String get lastCheck => 'Terakhir Dicek';
	@override String get filterAll => 'Semua';
	@override String get filterActive => 'Aktif';
	@override String get filterPriceDropped => 'Harga Turun';
	@override String get filterTargetHit => 'Target Tercapai';
	@override String get filterErrors => 'Error';
	@override String get filterPaused => 'Dijeda';
	@override String get trackProduct => 'Pantau Produk';
	@override String get trackFirstProduct => 'Pantau Produk Pertama';
	@override String get resetFilters => 'Reset Filter';
	@override String get emptyTitle => 'Daftar pantau Anda siap';
	@override String get emptyBody => 'Tambahkan tautan toko dan ketuk harga di halaman untuk memulai pemantauan harga secara privat di perangkat.';
	@override String get noMatchTitle => 'Tidak ada item yang cocok';
	@override String get noMatchBody => 'Coba ganti filter atau bersihkan pilihan aktif.';
	@override String get checking => 'Memeriksa...';
}

// Path: trackSheet
class _Translations$trackSheet$id extends Translations$trackSheet$en {
	_Translations$trackSheet$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pantau Produk';
	@override String get subtitle => 'Masukkan atau tempel tautan produk toko mana saja untuk memuat halaman dan memilih harga.';
	@override String get urlLabel => 'URL Produk';
	@override String get pasteFromClipboard => 'Tempel dari Clipboard';
	@override String get continueLabel => 'Lanjutkan';
	@override String get clearUrl => 'Hapus URL';
	@override String get invalidUrl => 'Masukkan URL produk http:// atau https:// yang valid';
	@override String get emptyClipboard => 'Clipboard tidak berisi tautan.';
}

// Path: settings
class _Translations$settings$id extends Translations$settings$en {
	_Translations$settings$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pengaturan';
	@override String get appearance => 'Tampilan';
	@override String get theme => 'Tema';
	@override String get themeSystem => 'Sistem';
	@override String get themeLight => 'Terang';
	@override String get themeDark => 'Gelap';
	@override String get dynamicColors => 'Warna Dinamis';
	@override String get dynamicColorsSubtitle => 'Sesuaikan dengan palet wallpaper jika didukung';
	@override String get accentTone => 'Warna Aksen';
	@override String get language => 'Bahasa';
	@override String get displaySize => 'Ukuran Tampilan (DPI)';
	@override String get displaySizeSubtitle => 'Ubah skala seluruh antarmuka aplikasi';
	@override String get trackingNotifications => 'Pemantauan & Notifikasi';
	@override String get checkInterval => 'Interval Pemeriksaan';
	@override String get defaultCurrency => 'Mata Uang Default';
	@override String get lastBackgroundSweep => 'Pemeriksaan Latar Terakhir';
	@override String get noSweepYet => 'Belum ada pemeriksaan latar tercatat';
	@override String get headsUpPriceRises => 'Peringatan Pop-up Kenaikan Harga';
	@override String get headsUpSubtitle => 'Tampilkan banner pop-up prioritas';
	@override String get desktopWebView => 'Default WebView Desktop';
	@override String get desktopWebViewSubtitle => 'Gunakan user-agent Chrome desktop';
	@override String get adBlocker => 'Pemblokir Iklan';
	@override String get quietHours => 'Jam Tenang';
	@override String get organizationApp => 'Organisasi & Aplikasi';
	@override String get manageTags => 'Kelola Tag';
	@override String get backupRestore => 'Cadangkan & Pulihkan';
	@override String get recentlyDeleted => 'Baru Dihapus';
	@override String get permissions => 'Izin';
	@override String get aboutTrackUp => 'Tentang TrackUp';
	@override String get autoCheckUpdates => 'Periksa Pembaruan Otomatis';
	@override String get autoCheckUpdatesSubtitle => 'Periksa GitHub Releases saat membuka aplikasi';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Senyapkan semua peringatan dari ${start} hingga ${end}';
	@override String get quietHoursSheetDesc => 'Bisukan semua notifikasi dan alarm prioritas tinggi selama rentang waktu ini.';
	@override String get quietHoursStart => 'Waktu Mulai';
	@override String get quietHoursEnd => 'Waktu Selesai';
	@override String get saveQuietHours => 'Simpan Jam Tenang';
	@override String get quietHoursAllowAlarms => 'Izinkan Alarm Prioritas Tinggi';
	@override String get quietHoursAllowAlarmsSubtitle => 'Tetap bunyikan alarm layar penuh selama Jam Tenang';
}

// Path: permissions
class _Translations$permissions$id extends Translations$permissions$en {
	_Translations$permissions$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Izin';
	@override String get refreshStatus => 'Segarkan Status';
	@override String get priceDropNotifications => 'Notifikasi Penurunan Harga';
	@override String get priceDropNotificationsDesc => 'Mengizinkan TrackUp menampilkan banner saat harga turun atau mencapai target.';
	@override String get enableNotifications => 'Aktifkan Notifikasi';
	@override String get granted => 'Diizinkan';
	@override String get unrestrictedBackgroundChecks => 'Pemeriksaan Latar Tanpa Batas';
	@override String get unrestrictedBackgroundChecksDesc => 'Membuka Pengaturan Baterai Android agar TrackUp dapat diatur ke Tidak Dibatasi.';
	@override String get openBatterySettings => 'Buka Pengaturan Baterai';
	@override String get unrestricted => 'Tidak Dibatasi';
	@override String get lastBackgroundSweep => 'Pemeriksaan Latar Terakhir';
	@override String get openSystemSettings => 'Buka Pengaturan Sistem';
	@override String get alarmsReminders => 'Alarm & Pengingat';
	@override String get alarmsRemindersDesc => 'Izinkan item prioritas tinggi memicu alarm seketika (mematuhi Jam Tenang).';
	@override String get allowed => 'Diizinkan';
	@override String get openAlarmSettings => 'Buka Setelan Alarm';
	@override String get fullScreenAlarms => 'Alarm Layar Penuh';
	@override String get fullScreenAlarmsDesc => 'Mengizinkan alarm prioritas tinggi tampil layar penuh di layar kunci dan di atas aplikasi lain.';
	@override String get openFullScreenAlarmSettings => 'Buka Pengaturan Layar Penuh';
}

// Path: about
class _Translations$about$id extends Translations$about$en {
	_Translations$about$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tentang TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Pelacak harga pribadi open-source yang berjalan 100% di perangkat Anda. Tanpa akun, tanpa iklan, dan tanpa pengumpulan data.';
	@override String get builtBy => 'Dibuat oleh Burhanuddin Bohra';
	@override String get version => 'Versi';
	@override String get diagnosticsDebug => 'Diagnostik & Alat Debug';
	@override String get sourceCode => 'Kode Sumber';
	@override String get releasesUpdates => 'Rilis & Pembaruan';
	@override String get releasesSubtitle => 'Cek GitHub Releases untuk APK terbaru';
	@override String get reportBug => 'Laporkan Bug atau Minta Fitur';
	@override String get reportBugSubtitle => 'Buka issue di GitHub';
	@override String get license => 'Lisensi';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => 'Lisensi Open-Source';
	@override String get openSourceLicensesSubtitle => 'Lihat pemberitahuan paket pihak ketiga';
	@override String get openLinkError => 'Tidak dapat membuka tautan di browser.';
	@override String get checkForUpdates => 'Periksa Pembaruan';
	@override String get checkingForUpdates => 'Memeriksa GitHub Releases...';
	@override String get upToDate => 'Anda sudah menggunakan versi terbaru.';
	@override String get updateCheckFailed => 'Tidak dapat memeriksa pembaruan saat ini.';
}

// Path: productDetails
class _Translations$productDetails$id extends Translations$productDetails$en {
	_Translations$productDetails$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get current => 'Saat Ini';
	@override String get target => 'Target';
	@override String get notSet => 'Belum diatur';
	@override String lowest({required Object range}) => 'Terendah (${range})';
	@override String highest({required Object range}) => 'Tertinggi (${range})';
	@override String get priceHistory => 'Riwayat Harga';
	@override String get watchLog => 'Log Pantauan';
	@override String get checkNow => 'Cek Sekarang';
	@override String get clearLog => 'Hapus Log';
	@override String get watchLogCleared => 'Log pantauan dihapus.';
}

// Path: update
class _Translations$update$id extends Translations$update$en {
	_Translations$update$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pembaruan Tersedia';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Yang Baru';
	@override String get noReleaseNotes => 'Perbaikan bug dan peningkatan performa.';
	@override String get updateNow => 'Perbarui Sekarang';
	@override String get downloadApk => 'Unduh APK';
	@override String downloading({required Object percent}) => 'Mengunduh APK... ${percent}%';
	@override String get verifyingSha256 => 'Memverifikasi checksum SHA-256...';
	@override String get startingInstaller => 'Membuka pemasang Android...';
	@override String savedToDownloads({required Object path}) => 'Disimpan ke ${path}';
	@override String get installPermissionNeeded => 'Izinkan TrackUp memasang pembaruan di setelan Android, lalu ketuk Perbarui Sekarang lagi.';
	@override String get openSettings => 'Buka Setelan';
	@override String get skipVersion => 'Lewati versi ini';
	@override String get viewOnGithub => 'Lihat di GitHub';
	@override String get cancelDownload => 'Batal';
	@override String downloadFailed({required Object error}) => 'Pembaruan gagal: ${error}';
}

// Path: alarm
class _Translations$alarm$id extends Translations$alarm$en {
	_Translations$alarm$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alarm Prioritas Tinggi';
	@override String get subtitleDefault => 'Picu peringatan alarm (mematuhi Jam Tenang)';
	@override String get subtitlePrice => 'Alarm saat harga berubah (mematuhi Jam Tenang)';
	@override String get subtitleVisual => 'Alarm saat perubahan visual signifikan (mematuhi Jam Tenang)';
	@override String get badge => 'Alarm';
	@override String get permissionSnackBar => 'Izinkan "Alarm dan pengingat" untuk TrackUp agar alarm prioritas tinggi berbunyi andal.';
}

// Path: visual
class _Translations$visual$id extends Translations$visual$en {
	_Translations$visual$id._(TranslationsId root) : this._root = root, super.internal(root);

	final TranslationsId _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Pilih Harga';
	@override String get trackVisual => 'Lacak Visual';
	@override String get badge => 'Visual';
	@override String get visualWatch => 'Pantauan visual';
	@override String get fullView => 'Tampilan Penuh';
	@override String get cropRegion => 'Potong Area';
	@override String get cropHint => 'Seret kotak atau sudut untuk memilih area yang dipantau.';
	@override String get scrollHint => 'Gulir ke bagian yang ingin dipantau lalu tangkap.';
	@override String get capturing => 'Menangkap...';
	@override String get captureAndTrack => 'Tangkap & Lacak';
	@override String get captureFailed => 'Gagal mengambil tangkapan layar. Coba lagi.';
	@override String get confirmTitle => 'Lacak Perubahan Visual';
	@override String get watchName => 'Nama Pantauan';
	@override String alertThresholdTitle({required Object percent}) => 'Batas Peringatan: ${percent}% perubahan visual';
	@override String alertThresholdSubtitle({required Object percent}) => 'Beri tahu saat minimal ${percent}% area berubah.';
	@override String get thresholdLabel => 'Batas Perubahan Visual';
	@override String get updateBaseline => 'Perbarui Acuan';
	@override String get saveVisualWatch => 'Simpan Pantauan Visual';
	@override String get recaptureArea => 'Tangkap Ulang Halaman / Area';
	@override String get recaptureShort => 'Tangkap Ulang';
	@override String get baseline => 'Acuan';
	@override String changedStatus({required Object percent}) => 'Berubah · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Tetap · ${percent}%';
	@override String get modeLabel => 'Mode';
	@override String get lastDiffLabel => 'Selisih Terakhir';
	@override String get thresholdMetric => 'Batas';
	@override String get statusLabel => 'Status';
	@override String get statusChanged => 'Berubah';
	@override String get statusUnchanged => 'Tetap';
	@override String get diffTab => 'Selisih Visual';
	@override String get comparisonTitle => 'Perbandingan Visual';
	@override String get viewOriginal => 'Asli';
	@override String get viewLatest => 'Terbaru';
	@override String get viewBefore => 'Sebelum';
	@override String get viewDiff => 'Selisih';
	@override String get noScreenshotYet => 'Belum ada tangkapan layar.';
	@override String get noVisualChangeYet => 'Belum ada perubahan visual tercatat.';
	@override String get setAsBaseline => 'Jadikan Acuan';
	@override String get baselineUpdated => 'Tangkapan acuan diperbarui.';
	@override String get logChanged => 'Perubahan visual terdeteksi';
	@override String get logNoChangeSingle => 'Tidak ada perubahan visual';
	@override String logNoChangeMany({required Object count}) => 'Tidak ada perubahan visual · ${count} cek';
	@override String get notifBadge => 'VISUAL';
	@override String notifDetail({required Object percent}) => 'Perubahan visual (+${percent}%)';
}

/// The flat map containing all translations for locale <id>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsId {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Batal',
			'common.save' => 'Simpan',
			'common.continueLabel' => 'Lanjutkan',
			'common.close' => 'Tutup',
			'common.search' => 'Cari',
			'common.clear' => 'Hapus',
			'common.done' => 'Selesai',
			'common.reset' => 'Reset',
			'common.paste' => 'Tempel',
			'languagePicker.title' => 'Pilih Bahasa',
			'languagePicker.searchHint' => 'Cari bahasa atau wilayah...',
			'languagePicker.defaultBadge' => 'Default',
			'onboarding.skip' => 'Lewati',
			'onboarding.next' => 'Berikutnya',
			'onboarding.getStarted' => 'Mulai',
			'onboarding.languageTitle' => 'Pilih Bahasa Anda',
			'onboarding.languageBody' => 'Pilih bahasa pilihan Anda untuk TrackUp. Bahasa Inggris diatur secara default dan dapat diubah kapan saja di Pengaturan.',
			'onboarding.chooseLanguage' => 'Ubah Bahasa',
			'onboarding.privateTitle' => 'Privasi Terjaga Sejak Awal',
			'onboarding.privateBody' => 'Semua ekstraksi harga, deteksi anomali, dan riwayat harga tetap di perangkat Anda — tanpa akun atau server eksternal.',
			'onboarding.pickerTitle' => 'Ketuk Harga di Toko Mana Saja',
			'onboarding.pickerBody' => 'Jelajahi langsung di TrackUp, tutup popup cookie otomatis, dan ketuk label harga untuk mulai memantau.',
			'onboarding.chartsTitle' => 'Grafik Cerdas & Perlindungan Karantina',
			'onboarding.chartsBody' => 'Lihat tren harga 365 hari dan target harga sementara penurunan mencurigakan diverifikasi otomatis sebelum memberi tahu Anda.',
			'onboarding.alertsTitle' => 'Peringatan Instan dengan Jam Tenang',
			'onboarding.alertsBody' => 'Dapatkan notifikasi saat harga turun, mencapai target, atau tersedia lagi — lengkap dengan jam tenang & kartu promo.',
			'onboarding.openSourceTitle' => '100% Open Source & Tanpa Batas',
			'onboarding.openSourceBody' => 'Tanpa langganan, tanpa paywall, tanpa iklan, dan tanpa batas item. Semua fitur TrackUp gratis untuk semua orang.',
			'onboarding.notificationsTitle' => 'Izinkan Notifikasi Penurunan Harga',
			'onboarding.notificationsBody' => 'Aktifkan notifikasi agar TrackUp dapat segera memberi tahu Anda saat harga turun, mencapai target, atau stok tersedia kembali.',
			'onboarding.allowNotifications' => 'Izinkan Notifikasi',
			'onboarding.notificationsEnabled' => 'Notifikasi Diaktifkan',
			'onboarding.batteryTitle' => 'Pemeriksaan Latar Belakang Tanpa Batas',
			'onboarding.batteryBody' => 'Atur TrackUp ke Tidak Dibatasi di Pengoptimalan Baterai Android agar pemeriksaan terjadwal berjalan andal di latar belakang.',
			'onboarding.openBatterySettings' => 'Buka Pengaturan Baterai',
			'onboarding.batteryUnrestricted' => 'Baterai Tidak Dibatasi',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Tampilan Folder',
			'home.listView' => 'Tampilan Daftar',
			'home.sortWatchlist' => 'Urutkan Daftar',
			'home.notifications' => 'Notifikasi',
			'home.settings' => 'Pengaturan',
			'home.search' => 'Cari',
			'home.clearSelection' => 'Hapus Pilihan',
			'home.backToFolders' => 'Kembali ke Folder',
			'home.selectAll' => 'Pilih Semua',
			'home.pauseSelected' => 'Jeda Pilihan',
			'home.resumeSelected' => 'Lanjutkan Pilihan',
			'home.deleteSelected' => 'Hapus Pilihan',
			'home.totalSaved' => 'Total Dihemat',
			'home.checkAll' => 'Periksa Semua',
			'home.tracked' => 'Dipantau',
			'home.priceDrops' => 'Harga Turun',
			'home.lastCheck' => 'Terakhir Dicek',
			'home.filterAll' => 'Semua',
			'home.filterActive' => 'Aktif',
			'home.filterPriceDropped' => 'Harga Turun',
			'home.filterTargetHit' => 'Target Tercapai',
			'home.filterErrors' => 'Error',
			'home.filterPaused' => 'Dijeda',
			'home.trackProduct' => 'Pantau Produk',
			'home.trackFirstProduct' => 'Pantau Produk Pertama',
			'home.resetFilters' => 'Reset Filter',
			'home.emptyTitle' => 'Daftar pantau Anda siap',
			'home.emptyBody' => 'Tambahkan tautan toko dan ketuk harga di halaman untuk memulai pemantauan harga secara privat di perangkat.',
			'home.noMatchTitle' => 'Tidak ada item yang cocok',
			'home.noMatchBody' => 'Coba ganti filter atau bersihkan pilihan aktif.',
			'home.checking' => 'Memeriksa...',
			'trackSheet.title' => 'Pantau Produk',
			'trackSheet.subtitle' => 'Masukkan atau tempel tautan produk toko mana saja untuk memuat halaman dan memilih harga.',
			'trackSheet.urlLabel' => 'URL Produk',
			'trackSheet.pasteFromClipboard' => 'Tempel dari Clipboard',
			'trackSheet.continueLabel' => 'Lanjutkan',
			'trackSheet.clearUrl' => 'Hapus URL',
			'trackSheet.invalidUrl' => 'Masukkan URL produk http:// atau https:// yang valid',
			'trackSheet.emptyClipboard' => 'Clipboard tidak berisi tautan.',
			'settings.title' => 'Pengaturan',
			'settings.appearance' => 'Tampilan',
			'settings.theme' => 'Tema',
			'settings.themeSystem' => 'Sistem',
			'settings.themeLight' => 'Terang',
			'settings.themeDark' => 'Gelap',
			'settings.dynamicColors' => 'Warna Dinamis',
			'settings.dynamicColorsSubtitle' => 'Sesuaikan dengan palet wallpaper jika didukung',
			'settings.accentTone' => 'Warna Aksen',
			'settings.language' => 'Bahasa',
			'settings.displaySize' => 'Ukuran Tampilan (DPI)',
			'settings.displaySizeSubtitle' => 'Ubah skala seluruh antarmuka aplikasi',
			'settings.trackingNotifications' => 'Pemantauan & Notifikasi',
			'settings.checkInterval' => 'Interval Pemeriksaan',
			'settings.defaultCurrency' => 'Mata Uang Default',
			'settings.lastBackgroundSweep' => 'Pemeriksaan Latar Terakhir',
			'settings.noSweepYet' => 'Belum ada pemeriksaan latar tercatat',
			'settings.headsUpPriceRises' => 'Peringatan Pop-up Kenaikan Harga',
			'settings.headsUpSubtitle' => 'Tampilkan banner pop-up prioritas',
			'settings.desktopWebView' => 'Default WebView Desktop',
			'settings.desktopWebViewSubtitle' => 'Gunakan user-agent Chrome desktop',
			'settings.adBlocker' => 'Pemblokir Iklan',
			'settings.quietHours' => 'Jam Tenang',
			'settings.organizationApp' => 'Organisasi & Aplikasi',
			'settings.manageTags' => 'Kelola Tag',
			'settings.backupRestore' => 'Cadangkan & Pulihkan',
			'settings.recentlyDeleted' => 'Baru Dihapus',
			'settings.permissions' => 'Izin',
			'settings.aboutTrackUp' => 'Tentang TrackUp',
			'settings.autoCheckUpdates' => 'Periksa Pembaruan Otomatis',
			'settings.autoCheckUpdatesSubtitle' => 'Periksa GitHub Releases saat membuka aplikasi',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Senyapkan semua peringatan dari ${start} hingga ${end}',
			'settings.quietHoursSheetDesc' => 'Bisukan semua notifikasi dan alarm prioritas tinggi selama rentang waktu ini.',
			'settings.quietHoursStart' => 'Waktu Mulai',
			'settings.quietHoursEnd' => 'Waktu Selesai',
			'settings.saveQuietHours' => 'Simpan Jam Tenang',
			'settings.quietHoursAllowAlarms' => 'Izinkan Alarm Prioritas Tinggi',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Tetap bunyikan alarm layar penuh selama Jam Tenang',
			'permissions.title' => 'Izin',
			'permissions.refreshStatus' => 'Segarkan Status',
			'permissions.priceDropNotifications' => 'Notifikasi Penurunan Harga',
			'permissions.priceDropNotificationsDesc' => 'Mengizinkan TrackUp menampilkan banner saat harga turun atau mencapai target.',
			'permissions.enableNotifications' => 'Aktifkan Notifikasi',
			'permissions.granted' => 'Diizinkan',
			'permissions.unrestrictedBackgroundChecks' => 'Pemeriksaan Latar Tanpa Batas',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Membuka Pengaturan Baterai Android agar TrackUp dapat diatur ke Tidak Dibatasi.',
			'permissions.openBatterySettings' => 'Buka Pengaturan Baterai',
			'permissions.unrestricted' => 'Tidak Dibatasi',
			'permissions.lastBackgroundSweep' => 'Pemeriksaan Latar Terakhir',
			'permissions.openSystemSettings' => 'Buka Pengaturan Sistem',
			'permissions.alarmsReminders' => 'Alarm & Pengingat',
			'permissions.alarmsRemindersDesc' => 'Izinkan item prioritas tinggi memicu alarm seketika (mematuhi Jam Tenang).',
			'permissions.allowed' => 'Diizinkan',
			'permissions.openAlarmSettings' => 'Buka Setelan Alarm',
			'permissions.fullScreenAlarms' => 'Alarm Layar Penuh',
			'permissions.fullScreenAlarmsDesc' => 'Mengizinkan alarm prioritas tinggi tampil layar penuh di layar kunci dan di atas aplikasi lain.',
			'permissions.openFullScreenAlarmSettings' => 'Buka Pengaturan Layar Penuh',
			'about.title' => 'Tentang TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Pelacak harga pribadi open-source yang berjalan 100% di perangkat Anda. Tanpa akun, tanpa iklan, dan tanpa pengumpulan data.',
			'about.builtBy' => 'Dibuat oleh Burhanuddin Bohra',
			'about.version' => 'Versi',
			'about.diagnosticsDebug' => 'Diagnostik & Alat Debug',
			'about.sourceCode' => 'Kode Sumber',
			'about.releasesUpdates' => 'Rilis & Pembaruan',
			'about.releasesSubtitle' => 'Cek GitHub Releases untuk APK terbaru',
			'about.reportBug' => 'Laporkan Bug atau Minta Fitur',
			'about.reportBugSubtitle' => 'Buka issue di GitHub',
			'about.license' => 'Lisensi',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => 'Lisensi Open-Source',
			'about.openSourceLicensesSubtitle' => 'Lihat pemberitahuan paket pihak ketiga',
			'about.openLinkError' => 'Tidak dapat membuka tautan di browser.',
			'about.checkForUpdates' => 'Periksa Pembaruan',
			'about.checkingForUpdates' => 'Memeriksa GitHub Releases...',
			'about.upToDate' => 'Anda sudah menggunakan versi terbaru.',
			'about.updateCheckFailed' => 'Tidak dapat memeriksa pembaruan saat ini.',
			'productDetails.current' => 'Saat Ini',
			'productDetails.target' => 'Target',
			'productDetails.notSet' => 'Belum diatur',
			'productDetails.lowest' => ({required Object range}) => 'Terendah (${range})',
			'productDetails.highest' => ({required Object range}) => 'Tertinggi (${range})',
			'productDetails.priceHistory' => 'Riwayat Harga',
			'productDetails.watchLog' => 'Log Pantauan',
			'productDetails.checkNow' => 'Cek Sekarang',
			'productDetails.clearLog' => 'Hapus Log',
			'productDetails.watchLogCleared' => 'Log pantauan dihapus.',
			'update.title' => 'Pembaruan Tersedia',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Yang Baru',
			'update.noReleaseNotes' => 'Perbaikan bug dan peningkatan performa.',
			'update.updateNow' => 'Perbarui Sekarang',
			'update.downloadApk' => 'Unduh APK',
			'update.downloading' => ({required Object percent}) => 'Mengunduh APK... ${percent}%',
			'update.verifyingSha256' => 'Memverifikasi checksum SHA-256...',
			'update.startingInstaller' => 'Membuka pemasang Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Disimpan ke ${path}',
			'update.installPermissionNeeded' => 'Izinkan TrackUp memasang pembaruan di setelan Android, lalu ketuk Perbarui Sekarang lagi.',
			'update.openSettings' => 'Buka Setelan',
			'update.skipVersion' => 'Lewati versi ini',
			'update.viewOnGithub' => 'Lihat di GitHub',
			'update.cancelDownload' => 'Batal',
			'update.downloadFailed' => ({required Object error}) => 'Pembaruan gagal: ${error}',
			'alarm.title' => 'Alarm Prioritas Tinggi',
			'alarm.subtitleDefault' => 'Picu peringatan alarm (mematuhi Jam Tenang)',
			'alarm.subtitlePrice' => 'Alarm saat harga berubah (mematuhi Jam Tenang)',
			'alarm.subtitleVisual' => 'Alarm saat perubahan visual signifikan (mematuhi Jam Tenang)',
			'alarm.badge' => 'Alarm',
			'alarm.permissionSnackBar' => 'Izinkan "Alarm dan pengingat" untuk TrackUp agar alarm prioritas tinggi berbunyi andal.',
			'visual.pickPrice' => 'Pilih Harga',
			'visual.trackVisual' => 'Lacak Visual',
			'visual.badge' => 'Visual',
			'visual.visualWatch' => 'Pantauan visual',
			'visual.fullView' => 'Tampilan Penuh',
			'visual.cropRegion' => 'Potong Area',
			'visual.cropHint' => 'Seret kotak atau sudut untuk memilih area yang dipantau.',
			'visual.scrollHint' => 'Gulir ke bagian yang ingin dipantau lalu tangkap.',
			'visual.capturing' => 'Menangkap...',
			'visual.captureAndTrack' => 'Tangkap & Lacak',
			'visual.captureFailed' => 'Gagal mengambil tangkapan layar. Coba lagi.',
			'visual.confirmTitle' => 'Lacak Perubahan Visual',
			'visual.watchName' => 'Nama Pantauan',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Batas Peringatan: ${percent}% perubahan visual',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Beri tahu saat minimal ${percent}% area berubah.',
			'visual.thresholdLabel' => 'Batas Perubahan Visual',
			'visual.updateBaseline' => 'Perbarui Acuan',
			'visual.saveVisualWatch' => 'Simpan Pantauan Visual',
			'visual.recaptureArea' => 'Tangkap Ulang Halaman / Area',
			'visual.recaptureShort' => 'Tangkap Ulang',
			'visual.baseline' => 'Acuan',
			'visual.changedStatus' => ({required Object percent}) => 'Berubah · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Tetap · ${percent}%',
			'visual.modeLabel' => 'Mode',
			'visual.lastDiffLabel' => 'Selisih Terakhir',
			'visual.thresholdMetric' => 'Batas',
			'visual.statusLabel' => 'Status',
			'visual.statusChanged' => 'Berubah',
			'visual.statusUnchanged' => 'Tetap',
			'visual.diffTab' => 'Selisih Visual',
			'visual.comparisonTitle' => 'Perbandingan Visual',
			'visual.viewOriginal' => 'Asli',
			'visual.viewLatest' => 'Terbaru',
			'visual.viewBefore' => 'Sebelum',
			'visual.viewDiff' => 'Selisih',
			'visual.noScreenshotYet' => 'Belum ada tangkapan layar.',
			'visual.noVisualChangeYet' => 'Belum ada perubahan visual tercatat.',
			'visual.setAsBaseline' => 'Jadikan Acuan',
			'visual.baselineUpdated' => 'Tangkapan acuan diperbarui.',
			'visual.logChanged' => 'Perubahan visual terdeteksi',
			'visual.logNoChangeSingle' => 'Tidak ada perubahan visual',
			'visual.logNoChangeMany' => ({required Object count}) => 'Tidak ada perubahan visual · ${count} cek',
			'visual.notifBadge' => 'VISUAL',
			'visual.notifDetail' => ({required Object percent}) => 'Perubahan visual (+${percent}%)',
			_ => null,
		};
	}
}
