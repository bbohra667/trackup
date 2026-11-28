import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/preferences/user_preferences.dart';
import 'providers.dart';
import 'router.dart';
import 'theme/trackup_theme.dart';

/// Root Material 3 Expressive application widget wired to Riverpod preferences,
/// Android share intent ingestion, and GoRouter navigation.
class TrackUpApp extends ConsumerStatefulWidget {
  const TrackUpApp({super.key});

  @override
  ConsumerState<TrackUpApp> createState() => _TrackUpAppState();
}

class _TrackUpAppState extends ConsumerState<TrackUpApp> {
  bool _shareInitialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _initShareListener());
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
