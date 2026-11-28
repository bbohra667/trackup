import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/add_product/add_product_draft.dart';
import '../features/add_product/add_product_screen.dart';
import '../features/home/home_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/shared/placeholder_screen.dart';
import '../features/webview_picker/webview_picker_screen.dart';
import 'providers.dart';

/// Canonical GoRouter path constants covering all 15 application routes.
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
  static const premium = '/premium';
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
        builder: (context, state) => const OnboardingShellScreen(),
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
          final id = state.pathParameters['productId'] ?? '';
          return RoutePlaceholderScreen(
            title: 'Edit Product #$id',
            subtitle:
                'Configure target price, alerts, tags, and custom intervals.',
            icon: Icons.tune_rounded,
            phaseLabel: 'Phase 3',
          );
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
          return WebViewPickerScreen(
            initialUrl: rawUrl,
            productId: rawId == null ? null : int.tryParse(rawId),
            draft: extraDraft,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.productDetails,
        builder: (context, state) {
          final id = state.pathParameters['productId'] ?? '';
          return RoutePlaceholderScreen(
            title: 'Product Details #$id',
            subtitle:
                'Price trend chart, quarantine badges, and deal card export.',
            icon: Icons.show_chart_rounded,
            phaseLabel: 'Phase 3',
          );
        },
      ),
      GoRoute(
        path: AppRoutes.notificationHistory,
        builder: (context, state) => const RoutePlaceholderScreen(
          title: 'Notification History',
          subtitle: 'Chronological log of price drops, rises, and target hits.',
          icon: Icons.notifications_active_outlined,
          phaseLabel: 'Phase 4',
        ),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.manageTags,
        builder: (context, state) => const RoutePlaceholderScreen(
          title: 'Manage Tags',
          subtitle: 'Create and organize color-coded watchlist tags.',
          icon: Icons.sell_outlined,
          phaseLabel: 'Phase 3',
        ),
      ),
      GoRoute(
        path: AppRoutes.recentlyDeleted,
        builder: (context, state) => const RoutePlaceholderScreen(
          title: 'Recently Deleted',
          subtitle: 'Restore tracked items or permanently remove them.',
          icon: Icons.delete_outline_rounded,
          phaseLabel: 'Phase 3',
        ),
      ),
      GoRoute(
        path: AppRoutes.permissions,
        builder: (context, state) => const RoutePlaceholderScreen(
          title: 'Permissions & Background Health',
          subtitle:
              'Review notification access and battery optimization exemptions.',
          icon: Icons.verified_user_outlined,
          phaseLabel: 'Phase 5',
        ),
      ),
      GoRoute(
        path: AppRoutes.search,
        builder: (context, state) => const RoutePlaceholderScreen(
          title: 'Search Watchlist',
          subtitle:
              'Instant search across product titles, notes, URLs, and tags.',
          icon: Icons.search_rounded,
          phaseLabel: 'Phase 3',
        ),
      ),
      GoRoute(
        path: AppRoutes.about,
        builder: (context, state) => RoutePlaceholderScreen(
          title: 'About TrackUp',
          subtitle: 'Local-first price monitoring built with Flutter.',
          icon: Icons.info_outline_rounded,
          phaseLabel: 'Phase 5',
          secondaryActionLabel: 'Open Debug Tools',
          onSecondaryAction: () => context.push(AppRoutes.debug),
        ),
      ),
      GoRoute(
        path: AppRoutes.premium,
        builder: (context, state) {
          final source = state.uri.queryParameters['source'] ?? 'general';
          return RoutePlaceholderScreen(
            title: 'TrackUp Pro',
            subtitle:
                'Unlock unlimited tracked items, 15m checks, and 365d history (source: $source).',
            icon: Icons.workspace_premium_outlined,
            phaseLabel: 'Phase 6',
          );
        },
      ),
      GoRoute(
        path: AppRoutes.debug,
        builder: (context, state) => const RoutePlaceholderScreen(
          title: 'Debug Tools',
          subtitle: 'Inspect background task queue status and trigger test notifications.',
          icon: Icons.bug_report_outlined,
          phaseLabel: 'Phase 6',
        ),
      ),
    ],
  );
});
