import 'dart:async';
import 'dart:math' as math;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/url/url_extractor.dart';
import '../data/preferences/background_status_store.dart';
import '../data/preferences/user_preferences.dart';
import '../i18n/strings.g.dart';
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
  bool _isResumed = true;
  int _activeTickerSeconds = 0;
  Timer? _foregroundTimer;
  AppLifecycleListener? _lifecycleListener;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onResume: () {
        _isResumed = true;
        _syncForegroundTimer(
          ref.read(userPreferencesProvider).value ?? const UserPreferences(),
        );
        unawaited(_runForegroundCatchUp(trigger: 'foreground_catchup'));
      },
      onPause: () {
        _isResumed = false;
        _foregroundTimer?.cancel();
        _foregroundTimer = null;
      },
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initShareListener();
      _initConnectivityCatchUp();
      _syncForegroundTimer(
        ref.read(userPreferencesProvider).value ?? const UserPreferences(),
      );
      unawaited(ref.read(reconcileBackgroundScheduleProvider)());
      unawaited(_runForegroundCatchUp(trigger: 'foreground_catchup'));
    });
  }

  @override
  void dispose() {
    _foregroundTimer?.cancel();
    _lifecycleListener?.dispose();
    _connectivitySub?.cancel();
    super.dispose();
  }

  void _syncForegroundTimer(UserPreferences prefs) {
    if (!mounted || !_isResumed) return;
    final desiredSeconds = prefs.debugCheckIntervalSeconds > 0
        ? math.max(5, prefs.debugCheckIntervalSeconds)
        : 30;
    if (_foregroundTimer != null && _activeTickerSeconds == desiredSeconds) {
      return;
    }
    _foregroundTimer?.cancel();
    _activeTickerSeconds = desiredSeconds;
    _foregroundTimer = Timer.periodic(Duration(seconds: desiredSeconds), (_) {
      unawaited(_runForegroundCatchUp(trigger: 'foreground_timer'));
    });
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
          unawaited(_runForegroundCatchUp(trigger: 'connectivity_restored'));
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
      final normalized = UrlExtractor.normalizeUrlString(url) ?? url;
      final target = Uri(
        path: AppRoutes.webview,
        queryParameters: {'url': normalized},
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
    final uiScale =
        (ref.watch(uiScaleProvider).value ??
                BackgroundStatusStore.defaultUiScale)
            .clamp(
              BackgroundStatusStore.minUiScale,
              BackgroundStatusStore.maxUiScale,
            );
    ref.watch(appLocaleProvider);
    _syncForegroundTimer(prefs);
    final router = ref.watch(routerProvider);

    return TranslationProvider(
      child: Builder(
        builder: (context) {
          final activeLocale = TranslationProvider.of(context).flutterLocale;
          return DynamicColorBuilder(
            builder: (lightDynamic, darkDynamic) {
              final useDynamic = prefs.useDynamicColors;
              return MaterialApp.router(
                title: 'TrackUp',
                debugShowCheckedModeBanner: false,
                locale: activeLocale,
                supportedLocales: AppLocaleUtils.supportedLocales,
                localizationsDelegates: GlobalMaterialLocalizations.delegates,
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
                builder: (context, child) {
                  if (child == null) return const SizedBox.shrink();
                  if ((uiScale - 1.0).abs() < 0.001) return child;
                  final mq = MediaQuery.of(context);
                  return MediaQuery(
                    data: mq.copyWith(
                      size: mq.size / uiScale,
                      devicePixelRatio: mq.devicePixelRatio * uiScale,
                      padding: mq.padding / uiScale,
                      viewPadding: mq.viewPadding / uiScale,
                      viewInsets: mq.viewInsets / uiScale,
                      systemGestureInsets: mq.systemGestureInsets / uiScale,
                    ),
                    child: FittedBox(
                      fit: BoxFit.fill,
                      alignment: Alignment.topLeft,
                      child: SizedBox(
                        width: mq.size.width / uiScale,
                        height: mq.size.height / uiScale,
                        child: child,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
