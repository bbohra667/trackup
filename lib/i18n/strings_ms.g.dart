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
class TranslationsMs extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsMs({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ms,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ms>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsMs _root = this; // ignore: unused_field

	@override 
	TranslationsMs $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsMs(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ms common = _Translations$common$ms._(_root);
	@override late final _Translations$languagePicker$ms languagePicker = _Translations$languagePicker$ms._(_root);
	@override late final _Translations$onboarding$ms onboarding = _Translations$onboarding$ms._(_root);
	@override late final _Translations$home$ms home = _Translations$home$ms._(_root);
	@override late final _Translations$trackSheet$ms trackSheet = _Translations$trackSheet$ms._(_root);
	@override late final _Translations$settings$ms settings = _Translations$settings$ms._(_root);
	@override late final _Translations$permissions$ms permissions = _Translations$permissions$ms._(_root);
	@override late final _Translations$about$ms about = _Translations$about$ms._(_root);
	@override late final _Translations$productDetails$ms productDetails = _Translations$productDetails$ms._(_root);
	@override late final _Translations$update$ms update = _Translations$update$ms._(_root);
	@override late final _Translations$alarm$ms alarm = _Translations$alarm$ms._(_root);
	@override late final _Translations$visual$ms visual = _Translations$visual$ms._(_root);
}

// Path: common
class _Translations$common$ms extends Translations$common$en {
	_Translations$common$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'Batal';
	@override String get save => 'Simpan';
	@override String get continueLabel => 'Teruskan';
	@override String get close => 'Tutup';
	@override String get search => 'Cari';
	@override String get clear => 'Kosongkan';
	@override String get done => 'Selesai';
	@override String get reset => 'Tetapkan semula';
	@override String get paste => 'Tampal';
}

// Path: languagePicker
class _Translations$languagePicker$ms extends Translations$languagePicker$en {
	_Translations$languagePicker$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pilih Bahasa';
	@override String get searchHint => 'Cari bahasa atau negara...';
	@override String get defaultBadge => 'Lalai';
}

// Path: onboarding
class _Translations$onboarding$ms extends Translations$onboarding$en {
	_Translations$onboarding$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get skip => 'Langkau';
	@override String get next => 'Seterusnya';
	@override String get getStarted => 'Mula Sekarang';
	@override String get languageTitle => 'Pilih Bahasa Anda';
	@override String get languageBody => 'Pilih bahasa pilihan anda untuk TrackUp. Bahasa Inggeris ditetapkan secara lalai dan boleh ditukar bila-bila masa di Tetapan.';
	@override String get chooseLanguage => 'Tukar Bahasa';
	@override String get privateTitle => 'Privasi Terjamin';
	@override String get privateBody => 'Semua pengekstrakan harga, pengesanan anomali dan sejarah harga kekal pada peranti anda — tanpa akaun atau pelayan luar.';
	@override String get pickerTitle => 'Ketik Mana-Mana Harga di Kedai';
	@override String get pickerBody => 'Layari terus dalam TrackUp, tutup tetingkap kuki secara automatik dan ketik tag harga untuk memantaunya.';
	@override String get chartsTitle => 'Carta Pintar & Perlindungan';
	@override String get chartsBody => 'Terokai trend harga 365 hari dan sasaran harga sementara penurunan mencurigakan disahkan secara automatik.';
	@override String get alertsTitle => 'Amaran Segera & Waktu Senyap';
	@override String get alertsBody => 'Terima pemberitahuan apabila harga turun, mencapai sasaran atau kembali ada stok — dengan waktu senyap.';
	@override String get openSourceTitle => '100% Sumber Terbuka & Tanpa Had';
	@override String get openSourceBody => 'Tiada langganan, tiada sekatan bayaran, tiada iklan dan tiada had item. Semua ciri TrackUp percuma.';
	@override String get notificationsTitle => 'Benarkan Amaran Penurunan Harga';
	@override String get notificationsBody => 'Aktifkan pemberitahuan supaya TrackUp dapat memaklumkan anda serta-merta apabila harga turun atau mencapai sasaran.';
	@override String get allowNotifications => 'Benarkan Pemberitahuan';
	@override String get notificationsEnabled => 'Pemberitahuan Diaktifkan';
	@override String get batteryTitle => 'Semakan Latar Belakang Tanpa Sekatan';
	@override String get batteryBody => 'Tetapkan TrackUp kepada Tanpa Sekatan dalam Pengoptimuman Bateri Android agar semakan harga berjadual berjalan lancar.';
	@override String get openBatterySettings => 'Buka Tetapan Bateri';
	@override String get batteryUnrestricted => 'Bateri Tanpa Sekatan';
}

// Path: home
class _Translations$home$ms extends Translations$home$en {
	_Translations$home$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => 'Paparan Folder';
	@override String get listView => 'Paparan Senarai';
	@override String get sortWatchlist => 'Susun Senarai';
	@override String get notifications => 'Pemberitahuan';
	@override String get settings => 'Tetapan';
	@override String get search => 'Cari';
	@override String get clearSelection => 'Kosongkan Pilihan';
	@override String get backToFolders => 'Kembali ke Folder';
	@override String get selectAll => 'Pilih Semua';
	@override String get pauseSelected => 'Jeda Pilihan';
	@override String get resumeSelected => 'Sambung Pilihan';
	@override String get deleteSelected => 'Padam Pilihan';
	@override String get totalSaved => 'Jumlah Dijimat';
	@override String get checkAll => 'Semak Semua';
	@override String get tracked => 'Dipantau';
	@override String get priceDrops => 'Harga Turun';
	@override String get lastCheck => 'Semakan Terakhir';
	@override String get filterAll => 'Semua';
	@override String get filterActive => 'Aktif';
	@override String get filterPriceDropped => 'Harga Turun';
	@override String get filterTargetHit => 'Capai Sasaran';
	@override String get filterErrors => 'Ralat';
	@override String get filterPaused => 'Dijeda';
	@override String get trackProduct => 'Pantau Produk';
	@override String get trackFirstProduct => 'Pantau Produk Pertama';
	@override String get resetFilters => 'Tetap Semula Penapis';
	@override String get emptyTitle => 'Senarai pantau anda sedia';
	@override String get emptyBody => 'Tambah pautan kedai dan ketik harga di halaman untuk memulakan pemantauan harga peribadi pada peranti.';
	@override String get noMatchTitle => 'Tiada item sepadan';
	@override String get noMatchBody => 'Cuba tukar penapis atau kosongkan pilihan aktif anda.';
	@override String get checking => 'Menyemak...';
}

// Path: trackSheet
class _Translations$trackSheet$ms extends Translations$trackSheet$en {
	_Translations$trackSheet$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pantau Produk';
	@override String get subtitle => 'Masukkan atau tampal pautan produk mana-mana kedai untuk memuatkan halaman dan memilih harga.';
	@override String get urlLabel => 'URL Produk';
	@override String get pasteFromClipboard => 'Tampal daripada Papan Keratan';
	@override String get continueLabel => 'Teruskan';
	@override String get clearUrl => 'Kosongkan URL';
	@override String get invalidUrl => 'Masukkan URL produk http:// atau https:// yang sah';
	@override String get emptyClipboard => 'Papan keratan tidak mengandungi pautan.';
}

// Path: settings
class _Translations$settings$ms extends Translations$settings$en {
	_Translations$settings$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tetapan';
	@override String get appearance => 'Penampilan';
	@override String get theme => 'Tema';
	@override String get themeSystem => 'Sistem';
	@override String get themeLight => 'Cerah';
	@override String get themeDark => 'Gelap';
	@override String get dynamicColors => 'Warna Dinamik';
	@override String get dynamicColorsSubtitle => 'Padankan dengan palet kertas dinding apabila disokong';
	@override String get accentTone => 'Warna Aksen';
	@override String get language => 'Bahasa';
	@override String get displaySize => 'Saiz Paparan (DPI)';
	@override String get displaySizeSubtitle => 'Ubah saiz keseluruhan antara muka aplikasi';
	@override String get trackingNotifications => 'Pemantauan & Pemberitahuan';
	@override String get checkInterval => 'Sela Semakan';
	@override String get defaultCurrency => 'Mata Wang Lalai';
	@override String get lastBackgroundSweep => 'Semakan Latar Belakang Terakhir';
	@override String get noSweepYet => 'Tiada semakan latar belakang direkodkan lagi';
	@override String get headsUpPriceRises => 'Amaran Pop-up Kenaikan Harga';
	@override String get headsUpSubtitle => 'Tunjukkan sepanduk pop-up keutamaan';
	@override String get desktopWebView => 'WebView Desktop Lalai';
	@override String get desktopWebViewSubtitle => 'Guna ejen pengguna Chrome desktop';
	@override String get adBlocker => 'Penyekat Iklan';
	@override String get quietHours => 'Waktu Senyap';
	@override String get organizationApp => 'Organisasi & Aplikasi';
	@override String get manageTags => 'Urus Tag';
	@override String get backupRestore => 'Sandaran & Pulihkan';
	@override String get recentlyDeleted => 'Baru Dipadamkan';
	@override String get permissions => 'Kebenaran';
	@override String get aboutTrackUp => 'Perihal TrackUp';
	@override String get autoCheckUpdates => 'Semak Kemas Kini Secara Automatik';
	@override String get autoCheckUpdatesSubtitle => 'Semak GitHub Releases apabila membuka aplikasi';
	@override String quietHoursSubtitle({required Object start, required Object end}) => 'Senyapkan semua amaran dari ${start} hingga ${end}';
	@override String get quietHoursSheetDesc => 'Senyapkan semua pemberitahuan dan penggera keutamaan tinggi dalam tempoh ini.';
	@override String get quietHoursStart => 'Masa Mula';
	@override String get quietHoursEnd => 'Masa Tamat';
	@override String get saveQuietHours => 'Simpan Waktu Senyap';
	@override String get quietHoursAllowAlarms => 'Benarkan Penggera Keutamaan Tinggi';
	@override String get quietHoursAllowAlarmsSubtitle => 'Tetap bunyikan penggera skrin penuh semasa Waktu Senyap';
}

// Path: permissions
class _Translations$permissions$ms extends Translations$permissions$en {
	_Translations$permissions$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kebenaran';
	@override String get refreshStatus => 'Segarkan Status';
	@override String get priceDropNotifications => 'Pemberitahuan Penurunan Harga';
	@override String get priceDropNotificationsDesc => 'Membenarkan TrackUp memaparkan sepanduk apabila harga turun atau mencapai sasaran.';
	@override String get enableNotifications => 'Dayakan Pemberitahuan';
	@override String get granted => 'Dibenarkan';
	@override String get unrestrictedBackgroundChecks => 'Semakan Latar Tanpa Sekatan';
	@override String get unrestrictedBackgroundChecksDesc => 'Membuka pengoptimuman bateri Android untuk menetapkan TrackUp kepada Tanpa Sekatan.';
	@override String get openBatterySettings => 'Buka Tetapan Bateri';
	@override String get unrestricted => 'Tanpa Sekatan';
	@override String get lastBackgroundSweep => 'Semakan Latar Belakang Terakhir';
	@override String get openSystemSettings => 'Buka Tetapan Sistem';
	@override String get alarmsReminders => 'Penggera & Peringatan';
	@override String get alarmsRemindersDesc => 'Membenarkan item keutamaan tinggi mencetuskan penggera serta-merta (mematuhi Waktu Senyap).';
	@override String get allowed => 'Dibenarkan';
	@override String get openAlarmSettings => 'Buka Tetapan Penggera';
	@override String get fullScreenAlarms => 'Penggera Skrin Penuh';
	@override String get fullScreenAlarmsDesc => 'Membolehkan penggera keutamaan tinggi dipaparkan skrin penuh pada skrin kunci dan di atas aplikasi lain.';
	@override String get openFullScreenAlarmSettings => 'Buka Tetapan Skrin Penuh';
}

// Path: about
class _Translations$about$ms extends Translations$about$en {
	_Translations$about$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Perihal TrackUp';
	@override String get appName => 'TrackUp';
	@override String get description => 'Penjejak harga peribadi sumber terbuka yang berjalan 100% pada peranti anda. Tiada akaun, tiada iklan dan tiada pengumpulan data.';
	@override String get builtBy => 'Dibina oleh Burhanuddin Bohra';
	@override String get version => 'Versi';
	@override String get diagnosticsDebug => 'Diagnostik & Alat Nyahpepijat';
	@override String get sourceCode => 'Kod Sumber';
	@override String get releasesUpdates => 'Keluaran & Kemas Kini';
	@override String get releasesSubtitle => 'Semak GitHub Releases untuk APK terbaharu';
	@override String get reportBug => 'Laporkan Pepijat atau Minta Ciri';
	@override String get reportBugSubtitle => 'Buka isu di GitHub';
	@override String get license => 'Lesen';
	@override String get licenseSubtitle => 'Lesen Apache 2.0';
	@override String get openSourceLicenses => 'Lesen Sumber Terbuka';
	@override String get openSourceLicensesSubtitle => 'Lihat notis pakej pihak ketiga';
	@override String get openLinkError => 'Tidak dapat membuka pautan dalam pelayar.';
	@override String get checkForUpdates => 'Semak Kemas Kini';
	@override String get checkingForUpdates => 'Menyemak GitHub Releases...';
	@override String get upToDate => 'Anda sudah menggunakan versi terkini.';
	@override String get updateCheckFailed => 'Tidak dapat menyemak kemas kini buat masa ini.';
}

// Path: productDetails
class _Translations$productDetails$ms extends Translations$productDetails$en {
	_Translations$productDetails$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get current => 'Semasa';
	@override String get target => 'Sasaran';
	@override String get notSet => 'Belum ditetapkan';
	@override String lowest({required Object range}) => 'Terendah (${range})';
	@override String highest({required Object range}) => 'Tertinggi (${range})';
	@override String get priceHistory => 'Sejarah Harga';
	@override String get watchLog => 'Log Pantauan';
	@override String get checkNow => 'Semak Sekarang';
	@override String get clearLog => 'Kosongkan Log';
	@override String get watchLogCleared => 'Log pantauan dikosongkan.';
}

// Path: update
class _Translations$update$ms extends Translations$update$en {
	_Translations$update$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kemas Kini Tersedia';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => 'Pembaharuan';
	@override String get noReleaseNotes => 'Pembaikan pepijat dan peningkatan prestasi.';
	@override String get updateNow => 'Kemas Kini Sekarang';
	@override String get downloadApk => 'Muat Turun APK';
	@override String downloading({required Object percent}) => 'Memuat turun APK... ${percent}%';
	@override String get verifyingSha256 => 'Mengesahkan checksum SHA-256...';
	@override String get startingInstaller => 'Membuka pemasang Android...';
	@override String savedToDownloads({required Object path}) => 'Disimpan ke ${path}';
	@override String get installPermissionNeeded => 'Benarkan TrackUp memasang kemas kini dalam tetapan Android, kemudian ketik Kemas Kini Sekarang semula.';
	@override String get openSettings => 'Buka Tetapan';
	@override String get skipVersion => 'Langkau versi ini';
	@override String get viewOnGithub => 'Lihat di GitHub';
	@override String get cancelDownload => 'Batal';
	@override String downloadFailed({required Object error}) => 'Kemas kini gagal: ${error}';
}

// Path: alarm
class _Translations$alarm$ms extends Translations$alarm$en {
	_Translations$alarm$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Penggera Keutamaan Tinggi';
	@override String get subtitleDefault => 'Cetuskan amaran penggera (mematuhi Waktu Senyap)';
	@override String get subtitlePrice => 'Penggera apabila harga berubah (mematuhi Waktu Senyap)';
	@override String get subtitleVisual => 'Penggera apabila perubahan visual ketara (mematuhi Waktu Senyap)';
	@override String get badge => 'Penggera';
	@override String get permissionSnackBar => 'Benarkan "Penggera dan peringatan" untuk TrackUp supaya penggera keutamaan tinggi berfungsi dengan lancar.';
}

// Path: visual
class _Translations$visual$ms extends Translations$visual$en {
	_Translations$visual$ms._(TranslationsMs root) : this._root = root, super.internal(root);

	final TranslationsMs _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => 'Pilih Harga';
	@override String get trackVisual => 'Jejak Visual';
	@override String get badge => 'Visual';
	@override String get visualWatch => 'Pantauan visual';
	@override String get fullView => 'Paparan Penuh';
	@override String get cropRegion => 'Potong Kawasan';
	@override String get cropHint => 'Seret kotak atau bucu untuk memilih kawasan yang dipantau.';
	@override String get scrollHint => 'Tatal ke bahagian yang ingin dipantau lalu tangkap.';
	@override String get capturing => 'Menangkap...';
	@override String get captureAndTrack => 'Tangkap & Jejak';
	@override String get captureFailed => 'Gagal mengambil tangkapan skrin. Cuba lagi.';
	@override String get confirmTitle => 'Jejak Perubahan Visual';
	@override String get watchName => 'Nama Pantauan';
	@override String alertThresholdTitle({required Object percent}) => 'Ambang Amaran: ${percent}% perubahan visual';
	@override String alertThresholdSubtitle({required Object percent}) => 'Maklumkan apabila sekurang-kurangnya ${percent}% kawasan berubah.';
	@override String get thresholdLabel => 'Ambang Perubahan Visual';
	@override String get updateBaseline => 'Kemas Kini Asas';
	@override String get saveVisualWatch => 'Simpan Pantauan Visual';
	@override String get recaptureArea => 'Tangkap Semula Halaman / Kawasan';
	@override String get recaptureShort => 'Tangkap Semula';
	@override String get baseline => 'Asas';
	@override String changedStatus({required Object percent}) => 'Berubah · ${percent}%';
	@override String noChangeStatus({required Object percent}) => 'Tiada perubahan · ${percent}%';
	@override String get modeLabel => 'Mod';
	@override String get lastDiffLabel => 'Beza Terakhir';
	@override String get thresholdMetric => 'Ambang';
	@override String get statusLabel => 'Status';
	@override String get statusChanged => 'Berubah';
	@override String get statusUnchanged => 'Tidak berubah';
	@override String get diffTab => 'Beza Visual';
	@override String get comparisonTitle => 'Perbandingan Visual';
	@override String get viewOriginal => 'Asal';
	@override String get viewLatest => 'Terkini';
	@override String get viewBefore => 'Sebelum';
	@override String get viewDiff => 'Beza';
	@override String get noScreenshotYet => 'Belum ada tangkapan skrin.';
	@override String get noVisualChangeYet => 'Belum ada perubahan visual direkodkan.';
	@override String get setAsBaseline => 'Tetapkan sebagai Asas';
	@override String get baselineUpdated => 'Tangkapan skrin asas dikemas kini.';
	@override String get logChanged => 'Perubahan visual dikesan';
	@override String get logNoChangeSingle => 'Tiada perubahan visual';
	@override String logNoChangeMany({required Object count}) => 'Tiada perubahan visual · ${count} semakan';
	@override String get notifBadge => 'VISUAL';
	@override String notifDetail({required Object percent}) => 'Perubahan visual (+${percent}%)';
}

/// The flat map containing all translations for locale <ms>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsMs {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => 'Batal',
			'common.save' => 'Simpan',
			'common.continueLabel' => 'Teruskan',
			'common.close' => 'Tutup',
			'common.search' => 'Cari',
			'common.clear' => 'Kosongkan',
			'common.done' => 'Selesai',
			'common.reset' => 'Tetapkan semula',
			'common.paste' => 'Tampal',
			'languagePicker.title' => 'Pilih Bahasa',
			'languagePicker.searchHint' => 'Cari bahasa atau negara...',
			'languagePicker.defaultBadge' => 'Lalai',
			'onboarding.skip' => 'Langkau',
			'onboarding.next' => 'Seterusnya',
			'onboarding.getStarted' => 'Mula Sekarang',
			'onboarding.languageTitle' => 'Pilih Bahasa Anda',
			'onboarding.languageBody' => 'Pilih bahasa pilihan anda untuk TrackUp. Bahasa Inggeris ditetapkan secara lalai dan boleh ditukar bila-bila masa di Tetapan.',
			'onboarding.chooseLanguage' => 'Tukar Bahasa',
			'onboarding.privateTitle' => 'Privasi Terjamin',
			'onboarding.privateBody' => 'Semua pengekstrakan harga, pengesanan anomali dan sejarah harga kekal pada peranti anda — tanpa akaun atau pelayan luar.',
			'onboarding.pickerTitle' => 'Ketik Mana-Mana Harga di Kedai',
			'onboarding.pickerBody' => 'Layari terus dalam TrackUp, tutup tetingkap kuki secara automatik dan ketik tag harga untuk memantaunya.',
			'onboarding.chartsTitle' => 'Carta Pintar & Perlindungan',
			'onboarding.chartsBody' => 'Terokai trend harga 365 hari dan sasaran harga sementara penurunan mencurigakan disahkan secara automatik.',
			'onboarding.alertsTitle' => 'Amaran Segera & Waktu Senyap',
			'onboarding.alertsBody' => 'Terima pemberitahuan apabila harga turun, mencapai sasaran atau kembali ada stok — dengan waktu senyap.',
			'onboarding.openSourceTitle' => '100% Sumber Terbuka & Tanpa Had',
			'onboarding.openSourceBody' => 'Tiada langganan, tiada sekatan bayaran, tiada iklan dan tiada had item. Semua ciri TrackUp percuma.',
			'onboarding.notificationsTitle' => 'Benarkan Amaran Penurunan Harga',
			'onboarding.notificationsBody' => 'Aktifkan pemberitahuan supaya TrackUp dapat memaklumkan anda serta-merta apabila harga turun atau mencapai sasaran.',
			'onboarding.allowNotifications' => 'Benarkan Pemberitahuan',
			'onboarding.notificationsEnabled' => 'Pemberitahuan Diaktifkan',
			'onboarding.batteryTitle' => 'Semakan Latar Belakang Tanpa Sekatan',
			'onboarding.batteryBody' => 'Tetapkan TrackUp kepada Tanpa Sekatan dalam Pengoptimuman Bateri Android agar semakan harga berjadual berjalan lancar.',
			'onboarding.openBatterySettings' => 'Buka Tetapan Bateri',
			'onboarding.batteryUnrestricted' => 'Bateri Tanpa Sekatan',
			'home.title' => 'TrackUp',
			'home.folderView' => 'Paparan Folder',
			'home.listView' => 'Paparan Senarai',
			'home.sortWatchlist' => 'Susun Senarai',
			'home.notifications' => 'Pemberitahuan',
			'home.settings' => 'Tetapan',
			'home.search' => 'Cari',
			'home.clearSelection' => 'Kosongkan Pilihan',
			'home.backToFolders' => 'Kembali ke Folder',
			'home.selectAll' => 'Pilih Semua',
			'home.pauseSelected' => 'Jeda Pilihan',
			'home.resumeSelected' => 'Sambung Pilihan',
			'home.deleteSelected' => 'Padam Pilihan',
			'home.totalSaved' => 'Jumlah Dijimat',
			'home.checkAll' => 'Semak Semua',
			'home.tracked' => 'Dipantau',
			'home.priceDrops' => 'Harga Turun',
			'home.lastCheck' => 'Semakan Terakhir',
			'home.filterAll' => 'Semua',
			'home.filterActive' => 'Aktif',
			'home.filterPriceDropped' => 'Harga Turun',
			'home.filterTargetHit' => 'Capai Sasaran',
			'home.filterErrors' => 'Ralat',
			'home.filterPaused' => 'Dijeda',
			'home.trackProduct' => 'Pantau Produk',
			'home.trackFirstProduct' => 'Pantau Produk Pertama',
			'home.resetFilters' => 'Tetap Semula Penapis',
			'home.emptyTitle' => 'Senarai pantau anda sedia',
			'home.emptyBody' => 'Tambah pautan kedai dan ketik harga di halaman untuk memulakan pemantauan harga peribadi pada peranti.',
			'home.noMatchTitle' => 'Tiada item sepadan',
			'home.noMatchBody' => 'Cuba tukar penapis atau kosongkan pilihan aktif anda.',
			'home.checking' => 'Menyemak...',
			'trackSheet.title' => 'Pantau Produk',
			'trackSheet.subtitle' => 'Masukkan atau tampal pautan produk mana-mana kedai untuk memuatkan halaman dan memilih harga.',
			'trackSheet.urlLabel' => 'URL Produk',
			'trackSheet.pasteFromClipboard' => 'Tampal daripada Papan Keratan',
			'trackSheet.continueLabel' => 'Teruskan',
			'trackSheet.clearUrl' => 'Kosongkan URL',
			'trackSheet.invalidUrl' => 'Masukkan URL produk http:// atau https:// yang sah',
			'trackSheet.emptyClipboard' => 'Papan keratan tidak mengandungi pautan.',
			'settings.title' => 'Tetapan',
			'settings.appearance' => 'Penampilan',
			'settings.theme' => 'Tema',
			'settings.themeSystem' => 'Sistem',
			'settings.themeLight' => 'Cerah',
			'settings.themeDark' => 'Gelap',
			'settings.dynamicColors' => 'Warna Dinamik',
			'settings.dynamicColorsSubtitle' => 'Padankan dengan palet kertas dinding apabila disokong',
			'settings.accentTone' => 'Warna Aksen',
			'settings.language' => 'Bahasa',
			'settings.displaySize' => 'Saiz Paparan (DPI)',
			'settings.displaySizeSubtitle' => 'Ubah saiz keseluruhan antara muka aplikasi',
			'settings.trackingNotifications' => 'Pemantauan & Pemberitahuan',
			'settings.checkInterval' => 'Sela Semakan',
			'settings.defaultCurrency' => 'Mata Wang Lalai',
			'settings.lastBackgroundSweep' => 'Semakan Latar Belakang Terakhir',
			'settings.noSweepYet' => 'Tiada semakan latar belakang direkodkan lagi',
			'settings.headsUpPriceRises' => 'Amaran Pop-up Kenaikan Harga',
			'settings.headsUpSubtitle' => 'Tunjukkan sepanduk pop-up keutamaan',
			'settings.desktopWebView' => 'WebView Desktop Lalai',
			'settings.desktopWebViewSubtitle' => 'Guna ejen pengguna Chrome desktop',
			'settings.adBlocker' => 'Penyekat Iklan',
			'settings.quietHours' => 'Waktu Senyap',
			'settings.organizationApp' => 'Organisasi & Aplikasi',
			'settings.manageTags' => 'Urus Tag',
			'settings.backupRestore' => 'Sandaran & Pulihkan',
			'settings.recentlyDeleted' => 'Baru Dipadamkan',
			'settings.permissions' => 'Kebenaran',
			'settings.aboutTrackUp' => 'Perihal TrackUp',
			'settings.autoCheckUpdates' => 'Semak Kemas Kini Secara Automatik',
			'settings.autoCheckUpdatesSubtitle' => 'Semak GitHub Releases apabila membuka aplikasi',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => 'Senyapkan semua amaran dari ${start} hingga ${end}',
			'settings.quietHoursSheetDesc' => 'Senyapkan semua pemberitahuan dan penggera keutamaan tinggi dalam tempoh ini.',
			'settings.quietHoursStart' => 'Masa Mula',
			'settings.quietHoursEnd' => 'Masa Tamat',
			'settings.saveQuietHours' => 'Simpan Waktu Senyap',
			'settings.quietHoursAllowAlarms' => 'Benarkan Penggera Keutamaan Tinggi',
			'settings.quietHoursAllowAlarmsSubtitle' => 'Tetap bunyikan penggera skrin penuh semasa Waktu Senyap',
			'permissions.title' => 'Kebenaran',
			'permissions.refreshStatus' => 'Segarkan Status',
			'permissions.priceDropNotifications' => 'Pemberitahuan Penurunan Harga',
			'permissions.priceDropNotificationsDesc' => 'Membenarkan TrackUp memaparkan sepanduk apabila harga turun atau mencapai sasaran.',
			'permissions.enableNotifications' => 'Dayakan Pemberitahuan',
			'permissions.granted' => 'Dibenarkan',
			'permissions.unrestrictedBackgroundChecks' => 'Semakan Latar Tanpa Sekatan',
			'permissions.unrestrictedBackgroundChecksDesc' => 'Membuka pengoptimuman bateri Android untuk menetapkan TrackUp kepada Tanpa Sekatan.',
			'permissions.openBatterySettings' => 'Buka Tetapan Bateri',
			'permissions.unrestricted' => 'Tanpa Sekatan',
			'permissions.lastBackgroundSweep' => 'Semakan Latar Belakang Terakhir',
			'permissions.openSystemSettings' => 'Buka Tetapan Sistem',
			'permissions.alarmsReminders' => 'Penggera & Peringatan',
			'permissions.alarmsRemindersDesc' => 'Membenarkan item keutamaan tinggi mencetuskan penggera serta-merta (mematuhi Waktu Senyap).',
			'permissions.allowed' => 'Dibenarkan',
			'permissions.openAlarmSettings' => 'Buka Tetapan Penggera',
			'permissions.fullScreenAlarms' => 'Penggera Skrin Penuh',
			'permissions.fullScreenAlarmsDesc' => 'Membolehkan penggera keutamaan tinggi dipaparkan skrin penuh pada skrin kunci dan di atas aplikasi lain.',
			'permissions.openFullScreenAlarmSettings' => 'Buka Tetapan Skrin Penuh',
			'about.title' => 'Perihal TrackUp',
			'about.appName' => 'TrackUp',
			'about.description' => 'Penjejak harga peribadi sumber terbuka yang berjalan 100% pada peranti anda. Tiada akaun, tiada iklan dan tiada pengumpulan data.',
			'about.builtBy' => 'Dibina oleh Burhanuddin Bohra',
			'about.version' => 'Versi',
			'about.diagnosticsDebug' => 'Diagnostik & Alat Nyahpepijat',
			'about.sourceCode' => 'Kod Sumber',
			'about.releasesUpdates' => 'Keluaran & Kemas Kini',
			'about.releasesSubtitle' => 'Semak GitHub Releases untuk APK terbaharu',
			'about.reportBug' => 'Laporkan Pepijat atau Minta Ciri',
			'about.reportBugSubtitle' => 'Buka isu di GitHub',
			'about.license' => 'Lesen',
			'about.licenseSubtitle' => 'Lesen Apache 2.0',
			'about.openSourceLicenses' => 'Lesen Sumber Terbuka',
			'about.openSourceLicensesSubtitle' => 'Lihat notis pakej pihak ketiga',
			'about.openLinkError' => 'Tidak dapat membuka pautan dalam pelayar.',
			'about.checkForUpdates' => 'Semak Kemas Kini',
			'about.checkingForUpdates' => 'Menyemak GitHub Releases...',
			'about.upToDate' => 'Anda sudah menggunakan versi terkini.',
			'about.updateCheckFailed' => 'Tidak dapat menyemak kemas kini buat masa ini.',
			'productDetails.current' => 'Semasa',
			'productDetails.target' => 'Sasaran',
			'productDetails.notSet' => 'Belum ditetapkan',
			'productDetails.lowest' => ({required Object range}) => 'Terendah (${range})',
			'productDetails.highest' => ({required Object range}) => 'Tertinggi (${range})',
			'productDetails.priceHistory' => 'Sejarah Harga',
			'productDetails.watchLog' => 'Log Pantauan',
			'productDetails.checkNow' => 'Semak Sekarang',
			'productDetails.clearLog' => 'Kosongkan Log',
			'productDetails.watchLogCleared' => 'Log pantauan dikosongkan.',
			'update.title' => 'Kemas Kini Tersedia',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => 'Pembaharuan',
			'update.noReleaseNotes' => 'Pembaikan pepijat dan peningkatan prestasi.',
			'update.updateNow' => 'Kemas Kini Sekarang',
			'update.downloadApk' => 'Muat Turun APK',
			'update.downloading' => ({required Object percent}) => 'Memuat turun APK... ${percent}%',
			'update.verifyingSha256' => 'Mengesahkan checksum SHA-256...',
			'update.startingInstaller' => 'Membuka pemasang Android...',
			'update.savedToDownloads' => ({required Object path}) => 'Disimpan ke ${path}',
			'update.installPermissionNeeded' => 'Benarkan TrackUp memasang kemas kini dalam tetapan Android, kemudian ketik Kemas Kini Sekarang semula.',
			'update.openSettings' => 'Buka Tetapan',
			'update.skipVersion' => 'Langkau versi ini',
			'update.viewOnGithub' => 'Lihat di GitHub',
			'update.cancelDownload' => 'Batal',
			'update.downloadFailed' => ({required Object error}) => 'Kemas kini gagal: ${error}',
			'alarm.title' => 'Penggera Keutamaan Tinggi',
			'alarm.subtitleDefault' => 'Cetuskan amaran penggera (mematuhi Waktu Senyap)',
			'alarm.subtitlePrice' => 'Penggera apabila harga berubah (mematuhi Waktu Senyap)',
			'alarm.subtitleVisual' => 'Penggera apabila perubahan visual ketara (mematuhi Waktu Senyap)',
			'alarm.badge' => 'Penggera',
			'alarm.permissionSnackBar' => 'Benarkan "Penggera dan peringatan" untuk TrackUp supaya penggera keutamaan tinggi berfungsi dengan lancar.',
			'visual.pickPrice' => 'Pilih Harga',
			'visual.trackVisual' => 'Jejak Visual',
			'visual.badge' => 'Visual',
			'visual.visualWatch' => 'Pantauan visual',
			'visual.fullView' => 'Paparan Penuh',
			'visual.cropRegion' => 'Potong Kawasan',
			'visual.cropHint' => 'Seret kotak atau bucu untuk memilih kawasan yang dipantau.',
			'visual.scrollHint' => 'Tatal ke bahagian yang ingin dipantau lalu tangkap.',
			'visual.capturing' => 'Menangkap...',
			'visual.captureAndTrack' => 'Tangkap & Jejak',
			'visual.captureFailed' => 'Gagal mengambil tangkapan skrin. Cuba lagi.',
			'visual.confirmTitle' => 'Jejak Perubahan Visual',
			'visual.watchName' => 'Nama Pantauan',
			'visual.alertThresholdTitle' => ({required Object percent}) => 'Ambang Amaran: ${percent}% perubahan visual',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => 'Maklumkan apabila sekurang-kurangnya ${percent}% kawasan berubah.',
			'visual.thresholdLabel' => 'Ambang Perubahan Visual',
			'visual.updateBaseline' => 'Kemas Kini Asas',
			'visual.saveVisualWatch' => 'Simpan Pantauan Visual',
			'visual.recaptureArea' => 'Tangkap Semula Halaman / Kawasan',
			'visual.recaptureShort' => 'Tangkap Semula',
			'visual.baseline' => 'Asas',
			'visual.changedStatus' => ({required Object percent}) => 'Berubah · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => 'Tiada perubahan · ${percent}%',
			'visual.modeLabel' => 'Mod',
			'visual.lastDiffLabel' => 'Beza Terakhir',
			'visual.thresholdMetric' => 'Ambang',
			'visual.statusLabel' => 'Status',
			'visual.statusChanged' => 'Berubah',
			'visual.statusUnchanged' => 'Tidak berubah',
			'visual.diffTab' => 'Beza Visual',
			'visual.comparisonTitle' => 'Perbandingan Visual',
			'visual.viewOriginal' => 'Asal',
			'visual.viewLatest' => 'Terkini',
			'visual.viewBefore' => 'Sebelum',
			'visual.viewDiff' => 'Beza',
			'visual.noScreenshotYet' => 'Belum ada tangkapan skrin.',
			'visual.noVisualChangeYet' => 'Belum ada perubahan visual direkodkan.',
			'visual.setAsBaseline' => 'Tetapkan sebagai Asas',
			'visual.baselineUpdated' => 'Tangkapan skrin asas dikemas kini.',
			'visual.logChanged' => 'Perubahan visual dikesan',
			'visual.logNoChangeSingle' => 'Tiada perubahan visual',
			'visual.logNoChangeMany' => ({required Object count}) => 'Tiada perubahan visual · ${count} semakan',
			'visual.notifBadge' => 'VISUAL',
			'visual.notifDetail' => ({required Object percent}) => 'Perubahan visual (+${percent}%)',
			_ => null,
		};
	}
}
