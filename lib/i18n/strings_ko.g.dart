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
class TranslationsKo extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsKo({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ko,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ko>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsKo _root = this; // ignore: unused_field

	@override 
	TranslationsKo $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsKo(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ko common = _Translations$common$ko._(_root);
	@override late final _Translations$languagePicker$ko languagePicker = _Translations$languagePicker$ko._(_root);
	@override late final _Translations$onboarding$ko onboarding = _Translations$onboarding$ko._(_root);
	@override late final _Translations$home$ko home = _Translations$home$ko._(_root);
	@override late final _Translations$trackSheet$ko trackSheet = _Translations$trackSheet$ko._(_root);
	@override late final _Translations$settings$ko settings = _Translations$settings$ko._(_root);
	@override late final _Translations$permissions$ko permissions = _Translations$permissions$ko._(_root);
	@override late final _Translations$about$ko about = _Translations$about$ko._(_root);
	@override late final _Translations$productDetails$ko productDetails = _Translations$productDetails$ko._(_root);
	@override late final _Translations$update$ko update = _Translations$update$ko._(_root);
	@override late final _Translations$alarm$ko alarm = _Translations$alarm$ko._(_root);
	@override late final _Translations$visual$ko visual = _Translations$visual$ko._(_root);
}

// Path: common
class _Translations$common$ko extends Translations$common$en {
	_Translations$common$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get cancel => '취소';
	@override String get save => '저장';
	@override String get continueLabel => '계속';
	@override String get close => '닫기';
	@override String get search => '검색';
	@override String get clear => '지우기';
	@override String get done => '완료';
	@override String get reset => '초기화';
	@override String get paste => '붙여넣기';
}

// Path: languagePicker
class _Translations$languagePicker$ko extends Translations$languagePicker$en {
	_Translations$languagePicker$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '언어 선택';
	@override String get searchHint => '언어 또는 지역 검색...';
	@override String get defaultBadge => '기본값';
}

// Path: onboarding
class _Translations$onboarding$ko extends Translations$onboarding$en {
	_Translations$onboarding$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get skip => '건너뛰기';
	@override String get next => '다음';
	@override String get getStarted => '시작하기';
	@override String get languageTitle => '언어를 선택하세요';
	@override String get languageBody => 'TrackUp에서 사용할 언어를 선택하세요. 기본값은 영어이며 설정에서 언제든지 바꿀 수 있습니다.';
	@override String get chooseLanguage => '언어 변경';
	@override String get privateTitle => '설계부터 프라이버시 보호';
	@override String get privateBody => '모든 가격 추출, 이상 가격 감지, 가격 기록은 계정이나 외부 서버 없이 기기 내부에만 저장됩니다.';
	@override String get pickerTitle => '어느 쇼핑몰이든 가격만 탭하세요';
	@override String get pickerBody => 'TrackUp 내에서 바로 쇼핑몰을 열고 쿠키 팝업을 자동으로 닫은 뒤 가격을 탭해 추적을 시작하세요.';
	@override String get chartsTitle => '스마트 차트 & 격리 보호';
	@override String get chartsBody => '365일 가격 추이와 목표 가격을 확인하세요. 비정상적인 급락은 알림 전에 자동으로 검증됩니다.';
	@override String get alertsTitle => '즉시 알림 & 방해 금지 시간';
	@override String get alertsBody => '가격 하락, 목표 도달, 재입고 시 바로 알림을 받고 방해 금지 시간 설정과 딜 카드 공유도 활용하세요.';
	@override String get openSourceTitle => '100% 오픈소스 & 무제한';
	@override String get openSourceBody => '구독, 유료 장벽, 광고, 품목 수 제한이 전혀 없습니다. TrackUp의 모든 기능은 무료입니다.';
	@override String get notificationsTitle => '가격 하락 알림 허용';
	@override String get notificationsBody => '알림을 켜면 추적 중인 상품이 할인되거나 목표가 도달·재입고될 때 즉시 알려드립니다.';
	@override String get allowNotifications => '알림 허용';
	@override String get notificationsEnabled => '알림 허용됨';
	@override String get batteryTitle => '제한 없는 백그라운드 확인';
	@override String get batteryBody => 'Android 배터리 최적화에서 TrackUp을 \'제한 없음\'으로 설정하면 예약된 가격 확인이 안정적으로 실행됩니다.';
	@override String get openBatterySettings => '배터리 설정 열기';
	@override String get batteryUnrestricted => '배터리 제한 없음';
}

// Path: home
class _Translations$home$ko extends Translations$home$en {
	_Translations$home$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp';
	@override String get folderView => '폴더 보기';
	@override String get listView => '목록 보기';
	@override String get sortWatchlist => '목록 정렬';
	@override String get notifications => '알림';
	@override String get settings => '설정';
	@override String get search => '검색';
	@override String get clearSelection => '선택 해제';
	@override String get backToFolders => '폴더로 돌아가기';
	@override String get selectAll => '모두 선택';
	@override String get pauseSelected => '선택 일시중지';
	@override String get resumeSelected => '선택 재개';
	@override String get deleteSelected => '선택 삭제';
	@override String get totalSaved => '총 절약 금액';
	@override String get checkAll => '모두 확인';
	@override String get tracked => '추적 중';
	@override String get priceDrops => '가격 하락';
	@override String get lastCheck => '마지막 확인';
	@override String get filterAll => '전체';
	@override String get filterActive => '활성';
	@override String get filterPriceDropped => '가격 하락';
	@override String get filterTargetHit => '목표 달성';
	@override String get filterErrors => '오류';
	@override String get filterPaused => '일시중지';
	@override String get trackProduct => '상품 추적';
	@override String get trackFirstProduct => '첫 상품 추적하기';
	@override String get resetFilters => '필터 초기화';
	@override String get emptyTitle => '관심 목록이 준비되었습니다';
	@override String get emptyBody => '쇼핑몰 링크를 추가하고 페이지의 가격을 탭해 기기 내 비공개 가격 추적을 시작하세요.';
	@override String get noMatchTitle => '일치하는 항목 없음';
	@override String get noMatchBody => '필터를 변경하거나 현재 선택을 해제해 보세요.';
	@override String get checking => '확인 중...';
}

// Path: trackSheet
class _Translations$trackSheet$ko extends Translations$trackSheet$en {
	_Translations$trackSheet$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '상품 추적';
	@override String get subtitle => '상품 페이지 링크를 입력하거나 붙여넣어 페이지를 열고 가격을 선택하세요.';
	@override String get urlLabel => '상품 URL';
	@override String get pasteFromClipboard => '클립보드에서 붙여넣기';
	@override String get continueLabel => '계속';
	@override String get clearUrl => 'URL 지우기';
	@override String get invalidUrl => '올바른 http:// 또는 https:// 상품 URL을 입력하세요';
	@override String get emptyClipboard => '클립보드에 링크가 없습니다.';
}

// Path: settings
class _Translations$settings$ko extends Translations$settings$en {
	_Translations$settings$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '설정';
	@override String get appearance => '화면 스타일';
	@override String get theme => '테마';
	@override String get themeSystem => '시스템';
	@override String get themeLight => '라이트';
	@override String get themeDark => '다크';
	@override String get dynamicColors => '다이나믹 컬러';
	@override String get dynamicColorsSubtitle => '지원 시 배경화면 색상과 일치';
	@override String get accentTone => '강조 색상';
	@override String get language => '언어';
	@override String get displaySize => '표시 크기 (DPI)';
	@override String get displaySizeSubtitle => '전체 앱 인터페이스 크기 조절';
	@override String get trackingNotifications => '추적 및 알림';
	@override String get checkInterval => '확인 주기';
	@override String get defaultCurrency => '기본 통화';
	@override String get lastBackgroundSweep => '마지막 백그라운드 점검';
	@override String get noSweepYet => '아직 백그라운드 점검 기록이 없습니다';
	@override String get headsUpPriceRises => '가격 상승 시 헤드업 알림';
	@override String get headsUpSubtitle => '우선순위 팝업 배너 표시';
	@override String get desktopWebView => '기본 데스크톱 WebView';
	@override String get desktopWebViewSubtitle => '데스크톱 Chrome 사용자 에이전트 사용';
	@override String get adBlocker => '광고 차단기';
	@override String get quietHours => '방해 금지 시간';
	@override String get organizationApp => '구성 및 앱';
	@override String get manageTags => '태그 관리';
	@override String get backupRestore => '백업 및 복원';
	@override String get recentlyDeleted => '최근 삭제됨';
	@override String get permissions => '권한';
	@override String get aboutTrackUp => 'TrackUp 정보';
	@override String get autoCheckUpdates => '업데이트 자동 확인';
	@override String get autoCheckUpdatesSubtitle => '앱을 열 때 GitHub Releases 확인';
	@override String quietHoursSubtitle({required Object start, required Object end}) => '${start}부터 ${end}까지 모든 알림 음소거';
	@override String get quietHoursSheetDesc => '이 시간 동안 모든 알림과 높은 우선순위 알람을 음소거합니다.';
	@override String get quietHoursStart => '시작 시간';
	@override String get quietHoursEnd => '종료 시간';
	@override String get saveQuietHours => '방해 금지 시간 저장';
	@override String get quietHoursAllowAlarms => '높은 우선순위 알람 허용';
	@override String get quietHoursAllowAlarmsSubtitle => '방해 금지 시간에도 전체 화면 알람 울리기';
}

// Path: permissions
class _Translations$permissions$ko extends Translations$permissions$en {
	_Translations$permissions$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '권한';
	@override String get refreshStatus => '상태 새로고침';
	@override String get priceDropNotifications => '가격 하락 알림';
	@override String get priceDropNotificationsDesc => '가격이 하락하거나 목표에 도달했을 때 TrackUp이 배너를 표시할 수 있습니다.';
	@override String get enableNotifications => '알림 활성화';
	@override String get granted => '허용됨';
	@override String get unrestrictedBackgroundChecks => '제한 없는 백그라운드 확인';
	@override String get unrestrictedBackgroundChecksDesc => 'TrackUp을 \'제한 없음\'으로 설정할 수 있도록 Android 배터리 최적화 설정을 엽니다.';
	@override String get openBatterySettings => '배터리 설정 열기';
	@override String get unrestricted => '제한 없음';
	@override String get lastBackgroundSweep => '마지막 백그라운드 점검';
	@override String get openSystemSettings => '시스템 설정 열기';
	@override String get alarmsReminders => '알람 및 리마인더';
	@override String get alarmsRemindersDesc => '높은 우선순위 항목에 대해 즉시 알람을 울립니다 (방해 금지 시간 준수).';
	@override String get allowed => '허용됨';
	@override String get openAlarmSettings => '알람 설정 열기';
	@override String get fullScreenAlarms => '전체 화면 알람';
	@override String get fullScreenAlarmsDesc => '잠금 화면 및 다른 앱 위에 우선순위 높은 알람을 전체 화면으로 표시할 수 있습니다.';
	@override String get openFullScreenAlarmSettings => '전체 화면 설정 열기';
}

// Path: about
class _Translations$about$ko extends Translations$about$en {
	_Translations$about$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => 'TrackUp 정보';
	@override String get appName => 'TrackUp';
	@override String get description => '계정, 광고, 데이터 수집 없이 기기에서 100% 작동하는 완전 오픈소스 비공개 가격 추적기입니다.';
	@override String get builtBy => '제작: Burhanuddin Bohra';
	@override String get version => '버전';
	@override String get diagnosticsDebug => '진단 및 디버그 도구';
	@override String get sourceCode => '소스 코드';
	@override String get releasesUpdates => '릴리스 및 업데이트';
	@override String get releasesSubtitle => 'GitHub Releases에서 새 APK 확인';
	@override String get reportBug => '버그 신고 또는 기능 요청';
	@override String get reportBugSubtitle => 'GitHub에 이슈 등록';
	@override String get license => '라이선스';
	@override String get licenseSubtitle => 'Apache License 2.0';
	@override String get openSourceLicenses => '오픈소스 라이선스';
	@override String get openSourceLicensesSubtitle => '타사 패키지 고지 보기';
	@override String get openLinkError => '브라우저에서 링크를 열 수 없습니다.';
	@override String get checkForUpdates => '업데이트 확인';
	@override String get checkingForUpdates => 'GitHub Releases 확인 중...';
	@override String get upToDate => '이미 최신 버전을 사용 중입니다.';
	@override String get updateCheckFailed => '지금은 업데이트를 확인할 수 없습니다.';
}

// Path: productDetails
class _Translations$productDetails$ko extends Translations$productDetails$en {
	_Translations$productDetails$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get current => '현재가';
	@override String get target => '목표가';
	@override String get notSet => '미설정';
	@override String lowest({required Object range}) => '최저 (${range})';
	@override String highest({required Object range}) => '최고 (${range})';
	@override String get priceHistory => '가격 기록';
	@override String get watchLog => '추적 로그';
	@override String get checkNow => '지금 확인';
	@override String get clearLog => '로그 지우기';
	@override String get watchLogCleared => '추적 로그가 지워졌습니다.';
}

// Path: update
class _Translations$update$ko extends Translations$update$en {
	_Translations$update$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '업데이트 사용 가능';
	@override String versionTransition({required Object current, required Object latest}) => 'v${current} → v${latest}';
	@override String get whatsNew => '새로운 기능';
	@override String get noReleaseNotes => '버그 수정 및 성능 개선.';
	@override String get updateNow => '지금 업데이트';
	@override String get downloadApk => 'APK 다운로드';
	@override String downloading({required Object percent}) => 'APK 다운로드 중... ${percent}%';
	@override String get verifyingSha256 => 'SHA-256 체크섬 확인 중...';
	@override String get startingInstaller => 'Android 설치 관리자 여는 중...';
	@override String savedToDownloads({required Object path}) => '${path}에 저장됨';
	@override String get installPermissionNeeded => 'Android 설정에서 TrackUp의 업데이트 설치 권한을 허용한 뒤 \'지금 업데이트\'를 다시 탭하세요.';
	@override String get openSettings => '설정 열기';
	@override String get skipVersion => '이 버전 건너뛰기';
	@override String get viewOnGithub => 'GitHub에서 보기';
	@override String get cancelDownload => '취소';
	@override String downloadFailed({required Object error}) => '업데이트 실패: ${error}';
}

// Path: alarm
class _Translations$alarm$ko extends Translations$alarm$en {
	_Translations$alarm$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get title => '고우선순위 알람';
	@override String get subtitleDefault => '알람 스타일 알림 발생 (방해 금지 시간 준수)';
	@override String get subtitlePrice => '가격 변동 시 알람 알림 (방해 금지 시간 준수)';
	@override String get subtitleVisual => '큰 시각적 변화 시 알람 알림 (방해 금지 시간 준수)';
	@override String get badge => '알람';
	@override String get permissionSnackBar => '고우선순위 알람이 정확히 울리도록 TrackUp의 \'알람 및 리마인더\'를 허용해 주세요.';
}

// Path: visual
class _Translations$visual$ko extends Translations$visual$en {
	_Translations$visual$ko._(TranslationsKo root) : this._root = root, super.internal(root);

	final TranslationsKo _root; // ignore: unused_field

	// Translations
	@override String get pickPrice => '가격 선택';
	@override String get trackVisual => '시각 추적';
	@override String get badge => '시각';
	@override String get visualWatch => '시각 모니터링';
	@override String get fullView => '전체 화면';
	@override String get cropRegion => '영역 지정';
	@override String get cropHint => '상자나 모서리를 끌어 감시할 영역을 지정하세요.';
	@override String get scrollHint => '감시할 위치로 스크롤한 뒤 캡처하세요.';
	@override String get capturing => '캡처 중...';
	@override String get captureAndTrack => '캡처 및 추적';
	@override String get captureFailed => '스크린샷을 캡처할 수 없습니다. 다시 시도하세요.';
	@override String get confirmTitle => '시각적 변화 추적';
	@override String get watchName => '이름';
	@override String alertThresholdTitle({required Object percent}) => '알림 기준: ${percent}% 변화';
	@override String alertThresholdSubtitle({required Object percent}) => '영역의 최소 ${percent}%가 변경되면 알립니다.';
	@override String get thresholdLabel => '시각 변화 기준';
	@override String get updateBaseline => '기준 이미지 업데이트';
	@override String get saveVisualWatch => '시각 모니터링 저장';
	@override String get recaptureArea => '페이지 / 영역 다시 캡처';
	@override String get recaptureShort => '다시 캡처';
	@override String get baseline => '기준';
	@override String changedStatus({required Object percent}) => '변경됨 · ${percent}%';
	@override String noChangeStatus({required Object percent}) => '변화 없음 · ${percent}%';
	@override String get modeLabel => '모드';
	@override String get lastDiffLabel => '최근 차이';
	@override String get thresholdMetric => '기준';
	@override String get statusLabel => '상태';
	@override String get statusChanged => '변경됨';
	@override String get statusUnchanged => '변화 없음';
	@override String get diffTab => '시각 차이';
	@override String get comparisonTitle => '이미지 비교';
	@override String get viewOriginal => '원본';
	@override String get viewLatest => '최신';
	@override String get viewBefore => '이전';
	@override String get viewDiff => '차이';
	@override String get noScreenshotYet => '아직 캡처된 스크린샷이 없습니다.';
	@override String get noVisualChangeYet => '아직 시각 변화 기록이 없습니다.';
	@override String get setAsBaseline => '기준으로 설정';
	@override String get baselineUpdated => '기준 스크린샷을 업데이트했습니다.';
	@override String get logChanged => '시각 변화 감지됨';
	@override String get logNoChangeSingle => '시각 변화 없음';
	@override String logNoChangeMany({required Object count}) => '시각 변화 없음 · ${count}회 확인';
	@override String get notifBadge => '시각';
	@override String notifDetail({required Object percent}) => '시각 변화 (+${percent}%)';
}

/// The flat map containing all translations for locale <ko>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsKo {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.cancel' => '취소',
			'common.save' => '저장',
			'common.continueLabel' => '계속',
			'common.close' => '닫기',
			'common.search' => '검색',
			'common.clear' => '지우기',
			'common.done' => '완료',
			'common.reset' => '초기화',
			'common.paste' => '붙여넣기',
			'languagePicker.title' => '언어 선택',
			'languagePicker.searchHint' => '언어 또는 지역 검색...',
			'languagePicker.defaultBadge' => '기본값',
			'onboarding.skip' => '건너뛰기',
			'onboarding.next' => '다음',
			'onboarding.getStarted' => '시작하기',
			'onboarding.languageTitle' => '언어를 선택하세요',
			'onboarding.languageBody' => 'TrackUp에서 사용할 언어를 선택하세요. 기본값은 영어이며 설정에서 언제든지 바꿀 수 있습니다.',
			'onboarding.chooseLanguage' => '언어 변경',
			'onboarding.privateTitle' => '설계부터 프라이버시 보호',
			'onboarding.privateBody' => '모든 가격 추출, 이상 가격 감지, 가격 기록은 계정이나 외부 서버 없이 기기 내부에만 저장됩니다.',
			'onboarding.pickerTitle' => '어느 쇼핑몰이든 가격만 탭하세요',
			'onboarding.pickerBody' => 'TrackUp 내에서 바로 쇼핑몰을 열고 쿠키 팝업을 자동으로 닫은 뒤 가격을 탭해 추적을 시작하세요.',
			'onboarding.chartsTitle' => '스마트 차트 & 격리 보호',
			'onboarding.chartsBody' => '365일 가격 추이와 목표 가격을 확인하세요. 비정상적인 급락은 알림 전에 자동으로 검증됩니다.',
			'onboarding.alertsTitle' => '즉시 알림 & 방해 금지 시간',
			'onboarding.alertsBody' => '가격 하락, 목표 도달, 재입고 시 바로 알림을 받고 방해 금지 시간 설정과 딜 카드 공유도 활용하세요.',
			'onboarding.openSourceTitle' => '100% 오픈소스 & 무제한',
			'onboarding.openSourceBody' => '구독, 유료 장벽, 광고, 품목 수 제한이 전혀 없습니다. TrackUp의 모든 기능은 무료입니다.',
			'onboarding.notificationsTitle' => '가격 하락 알림 허용',
			'onboarding.notificationsBody' => '알림을 켜면 추적 중인 상품이 할인되거나 목표가 도달·재입고될 때 즉시 알려드립니다.',
			'onboarding.allowNotifications' => '알림 허용',
			'onboarding.notificationsEnabled' => '알림 허용됨',
			'onboarding.batteryTitle' => '제한 없는 백그라운드 확인',
			'onboarding.batteryBody' => 'Android 배터리 최적화에서 TrackUp을 \'제한 없음\'으로 설정하면 예약된 가격 확인이 안정적으로 실행됩니다.',
			'onboarding.openBatterySettings' => '배터리 설정 열기',
			'onboarding.batteryUnrestricted' => '배터리 제한 없음',
			'home.title' => 'TrackUp',
			'home.folderView' => '폴더 보기',
			'home.listView' => '목록 보기',
			'home.sortWatchlist' => '목록 정렬',
			'home.notifications' => '알림',
			'home.settings' => '설정',
			'home.search' => '검색',
			'home.clearSelection' => '선택 해제',
			'home.backToFolders' => '폴더로 돌아가기',
			'home.selectAll' => '모두 선택',
			'home.pauseSelected' => '선택 일시중지',
			'home.resumeSelected' => '선택 재개',
			'home.deleteSelected' => '선택 삭제',
			'home.totalSaved' => '총 절약 금액',
			'home.checkAll' => '모두 확인',
			'home.tracked' => '추적 중',
			'home.priceDrops' => '가격 하락',
			'home.lastCheck' => '마지막 확인',
			'home.filterAll' => '전체',
			'home.filterActive' => '활성',
			'home.filterPriceDropped' => '가격 하락',
			'home.filterTargetHit' => '목표 달성',
			'home.filterErrors' => '오류',
			'home.filterPaused' => '일시중지',
			'home.trackProduct' => '상품 추적',
			'home.trackFirstProduct' => '첫 상품 추적하기',
			'home.resetFilters' => '필터 초기화',
			'home.emptyTitle' => '관심 목록이 준비되었습니다',
			'home.emptyBody' => '쇼핑몰 링크를 추가하고 페이지의 가격을 탭해 기기 내 비공개 가격 추적을 시작하세요.',
			'home.noMatchTitle' => '일치하는 항목 없음',
			'home.noMatchBody' => '필터를 변경하거나 현재 선택을 해제해 보세요.',
			'home.checking' => '확인 중...',
			'trackSheet.title' => '상품 추적',
			'trackSheet.subtitle' => '상품 페이지 링크를 입력하거나 붙여넣어 페이지를 열고 가격을 선택하세요.',
			'trackSheet.urlLabel' => '상품 URL',
			'trackSheet.pasteFromClipboard' => '클립보드에서 붙여넣기',
			'trackSheet.continueLabel' => '계속',
			'trackSheet.clearUrl' => 'URL 지우기',
			'trackSheet.invalidUrl' => '올바른 http:// 또는 https:// 상품 URL을 입력하세요',
			'trackSheet.emptyClipboard' => '클립보드에 링크가 없습니다.',
			'settings.title' => '설정',
			'settings.appearance' => '화면 스타일',
			'settings.theme' => '테마',
			'settings.themeSystem' => '시스템',
			'settings.themeLight' => '라이트',
			'settings.themeDark' => '다크',
			'settings.dynamicColors' => '다이나믹 컬러',
			'settings.dynamicColorsSubtitle' => '지원 시 배경화면 색상과 일치',
			'settings.accentTone' => '강조 색상',
			'settings.language' => '언어',
			'settings.displaySize' => '표시 크기 (DPI)',
			'settings.displaySizeSubtitle' => '전체 앱 인터페이스 크기 조절',
			'settings.trackingNotifications' => '추적 및 알림',
			'settings.checkInterval' => '확인 주기',
			'settings.defaultCurrency' => '기본 통화',
			'settings.lastBackgroundSweep' => '마지막 백그라운드 점검',
			'settings.noSweepYet' => '아직 백그라운드 점검 기록이 없습니다',
			'settings.headsUpPriceRises' => '가격 상승 시 헤드업 알림',
			'settings.headsUpSubtitle' => '우선순위 팝업 배너 표시',
			'settings.desktopWebView' => '기본 데스크톱 WebView',
			'settings.desktopWebViewSubtitle' => '데스크톱 Chrome 사용자 에이전트 사용',
			'settings.adBlocker' => '광고 차단기',
			'settings.quietHours' => '방해 금지 시간',
			'settings.organizationApp' => '구성 및 앱',
			'settings.manageTags' => '태그 관리',
			'settings.backupRestore' => '백업 및 복원',
			'settings.recentlyDeleted' => '최근 삭제됨',
			'settings.permissions' => '권한',
			'settings.aboutTrackUp' => 'TrackUp 정보',
			'settings.autoCheckUpdates' => '업데이트 자동 확인',
			'settings.autoCheckUpdatesSubtitle' => '앱을 열 때 GitHub Releases 확인',
			'settings.quietHoursSubtitle' => ({required Object start, required Object end}) => '${start}부터 ${end}까지 모든 알림 음소거',
			'settings.quietHoursSheetDesc' => '이 시간 동안 모든 알림과 높은 우선순위 알람을 음소거합니다.',
			'settings.quietHoursStart' => '시작 시간',
			'settings.quietHoursEnd' => '종료 시간',
			'settings.saveQuietHours' => '방해 금지 시간 저장',
			'settings.quietHoursAllowAlarms' => '높은 우선순위 알람 허용',
			'settings.quietHoursAllowAlarmsSubtitle' => '방해 금지 시간에도 전체 화면 알람 울리기',
			'permissions.title' => '권한',
			'permissions.refreshStatus' => '상태 새로고침',
			'permissions.priceDropNotifications' => '가격 하락 알림',
			'permissions.priceDropNotificationsDesc' => '가격이 하락하거나 목표에 도달했을 때 TrackUp이 배너를 표시할 수 있습니다.',
			'permissions.enableNotifications' => '알림 활성화',
			'permissions.granted' => '허용됨',
			'permissions.unrestrictedBackgroundChecks' => '제한 없는 백그라운드 확인',
			'permissions.unrestrictedBackgroundChecksDesc' => 'TrackUp을 \'제한 없음\'으로 설정할 수 있도록 Android 배터리 최적화 설정을 엽니다.',
			'permissions.openBatterySettings' => '배터리 설정 열기',
			'permissions.unrestricted' => '제한 없음',
			'permissions.lastBackgroundSweep' => '마지막 백그라운드 점검',
			'permissions.openSystemSettings' => '시스템 설정 열기',
			'permissions.alarmsReminders' => '알람 및 리마인더',
			'permissions.alarmsRemindersDesc' => '높은 우선순위 항목에 대해 즉시 알람을 울립니다 (방해 금지 시간 준수).',
			'permissions.allowed' => '허용됨',
			'permissions.openAlarmSettings' => '알람 설정 열기',
			'permissions.fullScreenAlarms' => '전체 화면 알람',
			'permissions.fullScreenAlarmsDesc' => '잠금 화면 및 다른 앱 위에 우선순위 높은 알람을 전체 화면으로 표시할 수 있습니다.',
			'permissions.openFullScreenAlarmSettings' => '전체 화면 설정 열기',
			'about.title' => 'TrackUp 정보',
			'about.appName' => 'TrackUp',
			'about.description' => '계정, 광고, 데이터 수집 없이 기기에서 100% 작동하는 완전 오픈소스 비공개 가격 추적기입니다.',
			'about.builtBy' => '제작: Burhanuddin Bohra',
			'about.version' => '버전',
			'about.diagnosticsDebug' => '진단 및 디버그 도구',
			'about.sourceCode' => '소스 코드',
			'about.releasesUpdates' => '릴리스 및 업데이트',
			'about.releasesSubtitle' => 'GitHub Releases에서 새 APK 확인',
			'about.reportBug' => '버그 신고 또는 기능 요청',
			'about.reportBugSubtitle' => 'GitHub에 이슈 등록',
			'about.license' => '라이선스',
			'about.licenseSubtitle' => 'Apache License 2.0',
			'about.openSourceLicenses' => '오픈소스 라이선스',
			'about.openSourceLicensesSubtitle' => '타사 패키지 고지 보기',
			'about.openLinkError' => '브라우저에서 링크를 열 수 없습니다.',
			'about.checkForUpdates' => '업데이트 확인',
			'about.checkingForUpdates' => 'GitHub Releases 확인 중...',
			'about.upToDate' => '이미 최신 버전을 사용 중입니다.',
			'about.updateCheckFailed' => '지금은 업데이트를 확인할 수 없습니다.',
			'productDetails.current' => '현재가',
			'productDetails.target' => '목표가',
			'productDetails.notSet' => '미설정',
			'productDetails.lowest' => ({required Object range}) => '최저 (${range})',
			'productDetails.highest' => ({required Object range}) => '최고 (${range})',
			'productDetails.priceHistory' => '가격 기록',
			'productDetails.watchLog' => '추적 로그',
			'productDetails.checkNow' => '지금 확인',
			'productDetails.clearLog' => '로그 지우기',
			'productDetails.watchLogCleared' => '추적 로그가 지워졌습니다.',
			'update.title' => '업데이트 사용 가능',
			'update.versionTransition' => ({required Object current, required Object latest}) => 'v${current} → v${latest}',
			'update.whatsNew' => '새로운 기능',
			'update.noReleaseNotes' => '버그 수정 및 성능 개선.',
			'update.updateNow' => '지금 업데이트',
			'update.downloadApk' => 'APK 다운로드',
			'update.downloading' => ({required Object percent}) => 'APK 다운로드 중... ${percent}%',
			'update.verifyingSha256' => 'SHA-256 체크섬 확인 중...',
			'update.startingInstaller' => 'Android 설치 관리자 여는 중...',
			'update.savedToDownloads' => ({required Object path}) => '${path}에 저장됨',
			'update.installPermissionNeeded' => 'Android 설정에서 TrackUp의 업데이트 설치 권한을 허용한 뒤 \'지금 업데이트\'를 다시 탭하세요.',
			'update.openSettings' => '설정 열기',
			'update.skipVersion' => '이 버전 건너뛰기',
			'update.viewOnGithub' => 'GitHub에서 보기',
			'update.cancelDownload' => '취소',
			'update.downloadFailed' => ({required Object error}) => '업데이트 실패: ${error}',
			'alarm.title' => '고우선순위 알람',
			'alarm.subtitleDefault' => '알람 스타일 알림 발생 (방해 금지 시간 준수)',
			'alarm.subtitlePrice' => '가격 변동 시 알람 알림 (방해 금지 시간 준수)',
			'alarm.subtitleVisual' => '큰 시각적 변화 시 알람 알림 (방해 금지 시간 준수)',
			'alarm.badge' => '알람',
			'alarm.permissionSnackBar' => '고우선순위 알람이 정확히 울리도록 TrackUp의 \'알람 및 리마인더\'를 허용해 주세요.',
			'visual.pickPrice' => '가격 선택',
			'visual.trackVisual' => '시각 추적',
			'visual.badge' => '시각',
			'visual.visualWatch' => '시각 모니터링',
			'visual.fullView' => '전체 화면',
			'visual.cropRegion' => '영역 지정',
			'visual.cropHint' => '상자나 모서리를 끌어 감시할 영역을 지정하세요.',
			'visual.scrollHint' => '감시할 위치로 스크롤한 뒤 캡처하세요.',
			'visual.capturing' => '캡처 중...',
			'visual.captureAndTrack' => '캡처 및 추적',
			'visual.captureFailed' => '스크린샷을 캡처할 수 없습니다. 다시 시도하세요.',
			'visual.confirmTitle' => '시각적 변화 추적',
			'visual.watchName' => '이름',
			'visual.alertThresholdTitle' => ({required Object percent}) => '알림 기준: ${percent}% 변화',
			'visual.alertThresholdSubtitle' => ({required Object percent}) => '영역의 최소 ${percent}%가 변경되면 알립니다.',
			'visual.thresholdLabel' => '시각 변화 기준',
			'visual.updateBaseline' => '기준 이미지 업데이트',
			'visual.saveVisualWatch' => '시각 모니터링 저장',
			'visual.recaptureArea' => '페이지 / 영역 다시 캡처',
			'visual.recaptureShort' => '다시 캡처',
			'visual.baseline' => '기준',
			'visual.changedStatus' => ({required Object percent}) => '변경됨 · ${percent}%',
			'visual.noChangeStatus' => ({required Object percent}) => '변화 없음 · ${percent}%',
			'visual.modeLabel' => '모드',
			'visual.lastDiffLabel' => '최근 차이',
			'visual.thresholdMetric' => '기준',
			'visual.statusLabel' => '상태',
			'visual.statusChanged' => '변경됨',
			'visual.statusUnchanged' => '변화 없음',
			'visual.diffTab' => '시각 차이',
			'visual.comparisonTitle' => '이미지 비교',
			'visual.viewOriginal' => '원본',
			'visual.viewLatest' => '최신',
			'visual.viewBefore' => '이전',
			'visual.viewDiff' => '차이',
			'visual.noScreenshotYet' => '아직 캡처된 스크린샷이 없습니다.',
			'visual.noVisualChangeYet' => '아직 시각 변화 기록이 없습니다.',
			'visual.setAsBaseline' => '기준으로 설정',
			'visual.baselineUpdated' => '기준 스크린샷을 업데이트했습니다.',
			'visual.logChanged' => '시각 변화 감지됨',
			'visual.logNoChangeSingle' => '시각 변화 없음',
			'visual.logNoChangeMany' => ({required Object count}) => '시각 변화 없음 · ${count}회 확인',
			'visual.notifBadge' => '시각',
			'visual.notifDetail' => ({required Object percent}) => '시각 변화 (+${percent}%)',
			_ => null,
		};
	}
}
