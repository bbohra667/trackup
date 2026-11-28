import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/tracking/js_bundle_loader.dart';
import '../data/database/app_database.dart';
import '../data/preferences/timeout_store.dart';
import '../data/preferences/user_preferences.dart';
import '../data/preferences/user_preferences_repository.dart';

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
}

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
