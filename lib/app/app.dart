import 'package:dynamic_color/dynamic_color.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/preferences/user_preferences.dart';
import 'providers.dart';
import 'router.dart';
import 'theme/trackup_theme.dart';

/// Root Material 3 Expressive application widget wired to Riverpod preferences
/// and GoRouter navigation.
class TrackUpApp extends ConsumerWidget {
  const TrackUpApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
