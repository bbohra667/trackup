import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/preferences/user_preferences.dart';
import 'providers.dart';
import 'router.dart';
import 'theme/trackup_theme.dart';

/// Root Material 3 Expressive application widget wired to Riverpod preferences,
/// Android share intent ingestion, lifecycle/reconnect sweeps, and GoRouter.
class TrackUpApp extends ConsumerStatefulWidget {
  const TrackUpApp({super.key});

  @override
  ConsumerState<TrackUpApp> createState() => _TrackUpAppState();
}

class _TrackUpAppState extends ConsumerState<TrackUpApp> {
  bool _shareInitialized = false;
  bool _catchUpRunning = false;
  bool _wasOffline = false;
  AppLifecycleListener? _lifecycleListener;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onResume: () => _runForegroundCatchUp(trigger: 'foreground_catchup'),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initShareListener();
      _initConnectivityCatchUp();
      unawaited(ref.read(reconcileBackgroundScheduleProvider)());
      unawaited(_runForegroundCatchUp(trigger: 'foreground_catchup'));
    });
  }

  @override
  void dispose() {
    _lifecycleListener?.dispose();
    _connectivitySub?.cancel();
    super.dispose();
  }

  void _initConnectivityCatchUp() {
    try {
      _connectivitySub = Connectivity().onConnectivityChanged.listen((results) {
        final hasConnection = results.any((r) => r != ConnectivityResult.none);
        if (!hasConnection) {
          _wasOffline = true;
          return;
        }
        if (_wasOffline) {
          _wasOffline = false;
          unawaited(_runForegroundCatchUp(trigger: 'foreground_catchup'));
        }
      }, onError: (_) {});
    } catch (_) {
      // Ignore in widget test environments without Connectivity channel bindings.
    }
  }

  Future<void> _runForegroundCatchUp({required String trigger}) async {
    if (!mounted || _catchUpRunning) return;
    _catchUpRunning = true;
    try {
      final prefs =
          ref.read(userPreferencesProvider).value ??
          await ref.read(userPreferencesRepositoryProvider).load();
      await ref
          .read(headlessPriceCheckerProvider)
          .checkDueProducts(
            prefs: prefs,
            allowWebViewFallback: true,
            trigger: trigger,
          );
      await ref.read(reconcileBackgroundScheduleProvider)();
    } catch (_) {
      // Safe no-op during shutdown or test disposal.
    } finally {
      _catchUpRunning = false;
    }
  }

  Future<void> _initShareListener() async {
    if (_shareInitialized || !mounted) return;
    _shareInitialized = true;

    final shareService = ref.read(shareIntentServiceProvider);
    void openSharedUrl(String url) {
      if (!mounted) return;
      final target = Uri(
        path: AppRoutes.addProduct,
        queryParameters: {'url': url},
      ).toString();
      ref.read(routerProvider).push(target);
    }

    shareService.listen(openSharedUrl);
    final initialUrl = await shareService.fetchInitialSharedUrl();
    if (initialUrl != null) {
      openSharedUrl(initialUrl);
    }
  }

  @override
  Widget build(BuildContext context) {
    final prefs =
        ref.watch(userPreferencesProvider).value ?? const UserPreferences();
    final router = ref.watch(routerProvider);

    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        final useDynamic = prefs.useDynamicColors;
        return MaterialApp.router(
          title: 'TrackUp',
          debugShowCheckedModeBanner: false,
          themeMode: prefs.materialThemeMode,
          theme: TrackUpTheme.build(
            brightness: Brightness.light,
            accentKey: prefs.accentColor,
            dynamicScheme: useDynamic ? lightDynamic : null,
          ),
          darkTheme: TrackUpTheme.build(
            brightness: Brightness.dark,
            accentKey: prefs.accentColor,
            dynamicScheme: useDynamic ? darkDynamic : null,
          ),
          routerConfig: router,
        );
      },
    );
  }
}
