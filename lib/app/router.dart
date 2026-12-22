import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/about/about_screen.dart';
import '../features/add_product/add_product_draft.dart';
import '../features/add_product/add_product_screen.dart';
import '../features/debug/debug_screen.dart';
import '../features/edit_product/edit_product_screen.dart';
import '../features/home/home_screen.dart';
import '../features/notifications/notification_history_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/permissions/permissions_screen.dart';
import '../features/product_details/product_details_screen.dart';
import '../features/search/search_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/tags/manage_tags_screen.dart';
import '../features/trash/recently_deleted_screen.dart';
import '../features/webview_picker/webview_picker_screen.dart';
import 'providers.dart';

/// Canonical GoRouter path constants for TrackUp's 14 open-source routes.
abstract final class AppRoutes {
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const addProduct = '/add_product';
  static const editProduct = '/edit_product/:productId';
  static const webview = '/webview';
  static const productDetails = '/product_details/:productId';
  static const notificationHistory = '/notification_history';
  static const settings = '/settings';
  static const manageTags = '/manage_tags';
  static const recentlyDeleted = '/recently_deleted';
  static const permissions = '/permissions';
  static const search = '/search';
  static const about = '/about';
  static const debug = '/debug';

  static String editProductPath(int productId) => '/edit_product/$productId';
  static String productDetailsPath(int productId) =>
      '/product_details/$productId';
}

class _RouterRefreshNotifier extends ChangeNotifier {
  void trigger() => notifyListeners();
}

final routerProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _RouterRefreshNotifier();
  ref.onDispose(refreshNotifier.dispose);

  bool? lastCompleted;
  ref.listen(userPreferencesProvider, (previous, next) {
    final completed = next.value?.hasCompletedOnboarding;
    if (completed != lastCompleted) {
      lastCompleted = completed;
      refreshNotifier.trigger();
    }
  });

  return GoRouter(
    initialLocation: AppRoutes.home,
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final prefsAsync = ref.read(userPreferencesProvider);
      final completed = prefsAsync.value?.hasCompletedOnboarding;
      if (completed == null) return null;

      final onOnboarding = state.matchedLocation == AppRoutes.onboarding;
      if (!completed && !onOnboarding) {
        return AppRoutes.onboarding;
      }
      if (completed && onOnboarding) {
        return AppRoutes.home;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.addProduct,
        builder: (context, state) =>
            AddProductScreen(initialUrl: state.uri.queryParameters['url']),
      ),
      GoRoute(
        path: AppRoutes.editProduct,
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['productId'] ?? '') ?? 0;
          return EditProductScreen(productId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.webview,
        builder: (context, state) {
          final extraDraft = state.extra is AddProductDraft
              ? state.extra as AddProductDraft
              : null;
          final rawUrl =
              state.uri.queryParameters['url'] ??
              extraDraft?.url ??
              'https://example.com';
          final rawId = state.uri.queryParameters['productId'];
          final initialVisual = state.uri.queryParameters['visual'] == '1';
          return WebViewPickerScreen(
            initialUrl: rawUrl,
            productId: rawId == null ? null : int.tryParse(rawId),
            draft: extraDraft,
            initialVisualMode: initialVisual,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.productDetails,
        builder: (context, state) {
          final id = int.tryParse(state.pathParameters['productId'] ?? '') ?? 0;
          return ProductDetailsScreen(productId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.notificationHistory,
        builder: (context, state) => const NotificationHistoryScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.manageTags,
        builder: (context, state) => const ManageTagsScreen(),
      ),
      GoRoute(
        path: AppRoutes.recentlyDeleted,
        builder: (context, state) => const RecentlyDeletedScreen(),
      ),
      GoRoute(
        path: AppRoutes.permissions,
        builder: (context, state) => const PermissionsScreen(),
      ),
      GoRoute(
        path: AppRoutes.search,
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(
        path: AppRoutes.about,
        builder: (context, state) => const AboutScreen(),
      ),
      GoRoute(
        path: AppRoutes.debug,
        builder: (context, state) => const DebugScreen(),
      ),
    ],
  );
});
