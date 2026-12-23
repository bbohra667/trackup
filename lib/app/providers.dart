import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/diagnostics/diagnostic_logger.dart';
import '../core/tracking/ad_blocker_service.dart';
import '../core/tracking/domain_health_tracker.dart';
import '../core/tracking/headless_price_checker.dart';
import '../core/tracking/http_price_fetcher.dart';
import '../core/tracking/js_bundle_loader.dart';
import '../data/database/app_database.dart';
import '../data/preferences/background_status_store.dart';
import '../data/preferences/product_image_style_store.dart';
import '../data/preferences/timeout_store.dart';
import '../data/preferences/user_preferences.dart';
import '../data/preferences/user_preferences_repository.dart';
import '../i18n/strings.g.dart';
import '../i18n/supported_languages.dart';
import '../services/background/background_scheduler.dart';
import '../services/backup/backup_restore_service.dart';
import '../services/notifications/notification_service.dart';
import '../services/share/deal_card_renderer.dart';
import '../services/share/share_intent_service.dart';
import '../services/update/app_update_service.dart';
import '../services/widget/watchlist_widget_sync.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final jsBundleLoaderProvider = Provider<JsBundleLoader>(
  (ref) => JsBundleLoader(),
);

final userPreferencesRepositoryProvider = Provider<UserPreferencesRepository>((
  ref,
) {
  return UserPreferencesRepository();
});

final timeoutStoreProvider = Provider<TimeoutStore>((ref) => TimeoutStore());

class UserPreferencesNotifier extends AsyncNotifier<UserPreferences> {
  @override
  Future<UserPreferences> build() {
    return ref.read(userPreferencesRepositoryProvider).load();
  }

  UserPreferences get _current => state.value ?? const UserPreferences();

  Future<void> setThemeMode(String mode) async {
    await ref.read(userPreferencesRepositoryProvider).setThemeMode(mode);
    state = AsyncData(_current.copyWith(themeMode: mode));
  }

  Future<void> setAccentColor(String accentKey) async {
    await ref.read(userPreferencesRepositoryProvider).setAccentColor(accentKey);
    state = AsyncData(_current.copyWith(accentColor: accentKey));
  }

  Future<void> setUseDynamicColors(bool enabled) async {
    await ref
        .read(userPreferencesRepositoryProvider)
        .setUseDynamicColors(enabled);
    state = AsyncData(_current.copyWith(useDynamicColors: enabled));
  }

  Future<void> setHasCompletedOnboarding(bool completed) async {
    await ref
        .read(userPreferencesRepositoryProvider)
        .setHasCompletedOnboarding(completed);
    state = AsyncData(_current.copyWith(hasCompletedOnboarding: completed));
  }

  Future<void> setCurrencyCode(String code) async {
    await ref.read(userPreferencesRepositoryProvider).setCurrencyCode(code);
    state = AsyncData(_current.copyWith(currencyCode: code));
  }

  Future<void> setUseDesktopMode(bool enabled) async {
    await ref
        .read(userPreferencesRepositoryProvider)
        .setUseDesktopMode(enabled);
    state = AsyncData(_current.copyWith(useDesktopMode: enabled));
  }

  Future<void> setSortOption(String option) async {
    await ref.read(userPreferencesRepositoryProvider).setSortOption(option);
    state = AsyncData(_current.copyWith(sortOption: option));
  }

  Future<void> setCheckIntervalMinutes(int minutes) async {
    await ref
        .read(userPreferencesRepositoryProvider)
        .setCheckIntervalMinutes(minutes);
    state = AsyncData(_current.copyWith(checkIntervalMinutes: minutes));
  }

  Future<void> setQuietHours({
    required bool enabled,
    required int startHour,
    required int endHour,
  }) async {
    await ref
        .read(userPreferencesRepositoryProvider)
        .setQuietHours(
          enabled: enabled,
          startHour: startHour,
          endHour: endHour,
        );
    state = AsyncData(
      _current.copyWith(
        quietHoursEnabled: enabled,
        quietHoursStart: startHour,
        quietHoursEnd: endHour,
      ),
    );
  }

  Future<void> setPerProductCustomInterval({
    required int productId,
    int? minutes,
  }) async {
    final encoded = await ref
        .read(userPreferencesRepositoryProvider)
        .setPerProductCustomInterval(productId: productId, minutes: minutes);
    state = AsyncData(_current.copyWith(perProductFasterIntervals: encoded));
  }

  Future<void> setDebugCheckIntervalSeconds(int seconds) async {
    final normalized = seconds <= 0 ? 0 : seconds;
    await ref
        .read(userPreferencesRepositoryProvider)
        .setDebugCheckIntervalSeconds(normalized);
    state = AsyncData(_current.copyWith(debugCheckIntervalSeconds: normalized));
  }
}

class UiScaleNotifier extends AsyncNotifier<double> {
  @override
  Future<double> build() {
    return ref.read(backgroundStatusStoreProvider).getUiScale();
  }

  Future<void> setScale(double scale) async {
    final clamped = scale.clamp(
      BackgroundStatusStore.minUiScale,
      BackgroundStatusStore.maxUiScale,
    );
    state = AsyncData(clamped);
    await ref.read(backgroundStatusStoreProvider).setUiScale(clamped);
  }
}

final uiScaleProvider = AsyncNotifierProvider<UiScaleNotifier, double>(
  UiScaleNotifier.new,
);

class AppLocaleNotifier extends AsyncNotifier<AppLocale> {
  @override
  Future<AppLocale> build() async {
    final code = await ref.read(backgroundStatusStoreProvider).getAppLanguage();
    final lang = SupportedLanguages.byCode(code);
    LocaleSettings.setLocaleSync(lang.locale);
    return lang.locale;
  }

  Future<void> setLocale(AppLocale locale) async {
    final lang = SupportedLanguages.byLocale(locale);
    LocaleSettings.setLocaleSync(lang.locale);
    state = AsyncData(lang.locale);
    await ref.read(backgroundStatusStoreProvider).setAppLanguage(lang.code);
  }
}

final appLocaleProvider = AsyncNotifierProvider<AppLocaleNotifier, AppLocale>(
  AppLocaleNotifier.new,
);

class AutoCheckUpdatesNotifier extends AsyncNotifier<bool> {
  @override
  Future<bool> build() {
    return ref.read(backgroundStatusStoreProvider).getAutoCheckUpdates();
  }

  Future<void> setEnabled(bool enabled) async {
    state = AsyncData(enabled);
    await ref.read(backgroundStatusStoreProvider).setAutoCheckUpdates(enabled);
  }
}

final autoCheckUpdatesProvider =
    AsyncNotifierProvider<AutoCheckUpdatesNotifier, bool>(
      AutoCheckUpdatesNotifier.new,
    );

final appUpdateServiceProvider = Provider<AppUpdateService>((ref) {
  return AppUpdateService(statusStore: ref.read(backgroundStatusStoreProvider));
});

final diagnosticLoggerProvider = Provider<DiagnosticLogger>(
  (ref) => DiagnosticLogger(),
);

final shareIntentServiceProvider = Provider<ShareIntentService>((ref) {
  return ShareIntentService();
});

final watchlistWidgetSyncProvider = Provider<WatchlistWidgetSync>((ref) {
  return const WatchlistWidgetSync();
});

final userPreferencesProvider =
    AsyncNotifierProvider<UserPreferencesNotifier, UserPreferences>(
      UserPreferencesNotifier.new,
    );

final activeProductsProvider = StreamProvider<List<Product>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchActiveProducts();
});

final productByIdProvider = StreamProvider.family<Product?, int>((ref, id) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchProductById(id);
});

final priceHistoryProvider =
    StreamProvider.family<List<PriceHistoryEntry>, int>((ref, productId) {
      final db = ref.watch(appDatabaseProvider);
      return db.watchPriceHistoryForProduct(productId);
    });

final watchLogsProvider = StreamProvider.family<List<WatchLogEntry>, int>((
  ref,
  productId,
) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchLogsForProduct(productId);
});

final deletedProductsProvider = StreamProvider<List<Product>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchDeletedProducts();
});

final allTagsProvider = StreamProvider<List<Tag>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchAllTags();
});

final productTagsProvider = StreamProvider.family<List<Tag>, int>((
  ref,
  productId,
) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchTagsForProduct(productId);
});

final productTagIdsMapProvider = StreamProvider<Map<int, Set<int>>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchProductTagIdsMap();
});

final allNotificationsProvider = StreamProvider<List<NotificationHistoryEntry>>(
  (ref) {
    final db = ref.watch(appDatabaseProvider);
    return db.watchAllNotifications();
  },
);

final unreadNotificationCountProvider = StreamProvider<int>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchUnreadNotificationCount();
});

final domainHealthTrackerProvider = Provider<DomainHealthTracker>(
  (ref) => DomainHealthTracker(),
);

final notificationServiceProvider = Provider<NotificationService>(
  (ref) => NotificationService(),
);

final backgroundSchedulerProvider = Provider<BackgroundScheduler>(
  (ref) => BackgroundScheduler(),
);

final httpPriceFetcherProvider = Provider<HttpPriceFetcher>(
  (ref) => HttpPriceFetcher(),
);

final backgroundStatusStoreProvider = Provider<BackgroundStatusStore>(
  (ref) => BackgroundStatusStore(),
);

final lastBackgroundSweepProvider =
    FutureProvider<({int? timestampMs, String? outcome})>((ref) {
      return ref.watch(backgroundStatusStoreProvider).loadLastSweep();
    });

final headsUpPriceRisesProvider = FutureProvider<bool>((ref) {
  return ref.watch(backgroundStatusStoreProvider).getHeadsUpForPriceRises();
});

final allowHighPriorityAlarmsInQuietHoursProvider = FutureProvider<bool>((ref) {
  return ref
      .watch(backgroundStatusStoreProvider)
      .getAllowHighPriorityAlarmsInQuietHours();
});

final developerModeEnabledProvider = FutureProvider<bool>((ref) {
  return ref.watch(backgroundStatusStoreProvider).getDeveloperModeEnabled();
});

final groupByStoreProvider = FutureProvider<bool>((ref) {
  return ref.watch(backgroundStatusStoreProvider).getGroupByStore();
});

final initialPricesMapProvider = StreamProvider<Map<int, double>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchInitialPricesMap();
});

final previousPricesMapProvider = StreamProvider<Map<int, double>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchPreviousPricesMap();
});

final checkingProductIdsProvider = StreamProvider<Set<int>>((ref) {
  final checker = ref.watch(headlessPriceCheckerProvider);
  final controller = StreamController<Set<int>>();
  controller.add(checker.activeCheckIds.value);
  void listener() {
    if (!controller.isClosed) {
      controller.add(checker.activeCheckIds.value);
    }
  }

  checker.activeCheckIds.addListener(listener);
  ref.onDispose(() {
    checker.activeCheckIds.removeListener(listener);
    controller.close();
  });
  return controller.stream;
});

final productImageStyleStoreProvider = Provider<ProductImageStyleStore>(
  (ref) => ProductImageStyleStore(),
);

final productImageStylesProvider = FutureProvider<Map<int, ProductImageStyle>>(
  (ref) => ref.watch(productImageStyleStoreProvider).loadAll(),
);

final dealCardRendererProvider = Provider<DealCardRenderer>(
  (ref) => const DealCardRenderer(),
);

final backupRestoreServiceProvider = Provider<BackupRestoreService>(
  (ref) => const BackupRestoreService(),
);

final adBlockerServiceProvider = Provider<AdBlockerService>((ref) {
  return AdBlockerService(
    statusStore: ref.watch(backgroundStatusStoreProvider),
  );
});

final adBlockerEnabledProvider = FutureProvider<bool>((ref) {
  return ref.watch(backgroundStatusStoreProvider).getAdBlockerEnabled();
});

final adFilterSourceProvider = FutureProvider<AdFilterListSource>((ref) async {
  final key = await ref
      .watch(backgroundStatusStoreProvider)
      .getAdFilterSource();
  return AdFilterListSource.fromKey(key);
});

final adFilterMetaProvider =
    FutureProvider<({int? updatedAtMs, int domainCount})>((ref) {
      return ref.watch(backgroundStatusStoreProvider).getAdFilterMeta();
    });

final headlessPriceCheckerProvider = Provider<HeadlessPriceChecker>((ref) {
  return HeadlessPriceChecker(
    database: ref.watch(appDatabaseProvider),
    jsBundleLoader: ref.watch(jsBundleLoaderProvider),
    timeoutStore: ref.watch(timeoutStoreProvider),
    domainHealthTracker: ref.watch(domainHealthTrackerProvider),
    notificationService: ref.watch(notificationServiceProvider),
    backgroundScheduler: ref.watch(backgroundSchedulerProvider),
    httpFetcher: ref.watch(httpPriceFetcherProvider),
  );
});

final reconcileBackgroundScheduleProvider = Provider<Future<void> Function()>((
  ref,
) {
  return () async {
    final db = ref.read(appDatabaseProvider);
    final prefs =
        ref.read(userPreferencesProvider).value ??
        await ref.read(userPreferencesRepositoryProvider).load();
    final active = await db.getActiveTrackedProducts();
    await ref
        .read(backgroundSchedulerProvider)
        .reconcileForProducts(activeProducts: active, prefs: prefs);
  };
});
