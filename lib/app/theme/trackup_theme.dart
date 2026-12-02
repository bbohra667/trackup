import 'package:material_ui/material_ui.dart';

import 'trackup_colors.dart';
import 'trackup_motion.dart';
import 'trackup_typography.dart';

/// Builds TrackUp's light and dark Material 3 Expressive [ThemeData].
abstract final class TrackUpTheme {
  static ThemeData build({
    required Brightness brightness,
    required String accentKey,
    ColorScheme? dynamicScheme,
    bool isCompact = false,
  }) {
    final isDark = brightness == Brightness.dark;
    final tone = AccentToneRegistry.byKey(accentKey);

    final bg = isDark
        ? TrackUpSurfacePalette.darkBackground
        : TrackUpSurfacePalette.lightBackground;
    final surface = isDark
        ? TrackUpSurfacePalette.darkSurface
        : TrackUpSurfacePalette.lightSurface;
    final surfaceContainer = isDark
        ? TrackUpSurfacePalette.darkSurfaceContainer
        : TrackUpSurfacePalette.lightSurfaceContainer;
    final surfaceContainerHigh = isDark
        ? TrackUpSurfacePalette.darkSurfaceContainerHigh
        : TrackUpSurfacePalette.lightSurfaceContainerHigh;
    final outline = isDark
        ? TrackUpSurfacePalette.darkOutline
        : TrackUpSurfacePalette.lightOutline;
    final onSurface = isDark
        ? TrackUpSurfacePalette.darkOnSurface
        : TrackUpSurfacePalette.lightOnSurface;
    final onSurfaceVariant = isDark
        ? TrackUpSurfacePalette.darkOnSurfaceVariant
        : TrackUpSurfacePalette.lightOnSurfaceVariant;
    final error = isDark
        ? TrackUpSurfacePalette.darkError
        : TrackUpSurfacePalette.lightError;

    final baseScheme =
        dynamicScheme ??
        ColorScheme.fromSeed(seedColor: tone.seed, brightness: brightness);

    final colorScheme = dynamicScheme != null
        ? baseScheme.copyWith(error: error)
        : baseScheme.copyWith(
            primary: tone.fill,
            onPrimary: tone.onFill,
            primaryContainer: tone.softContainerFor(brightness),
            onPrimaryContainer: tone.foregroundFor(brightness),
            surface: surface,
            surfaceDim: surface,
            surfaceContainerLowest: bg,
            surfaceContainerLow: surfaceContainer,
            surfaceContainer: surfaceContainer,
            surfaceContainerHigh: surfaceContainerHigh,
            surfaceContainerHighest: surfaceContainerHigh,
            onSurface: onSurface,
            onSurfaceVariant: onSurfaceVariant,
            outline: outline,
            outlineVariant: outline,
            error: error,
          );

    final typo = TrackUpTypography.build(
      onSurface: colorScheme.onSurface,
      onSurfaceVariant: colorScheme.onSurfaceVariant,
    );

    final density = TrackUpDensity.fromCompact(isCompact);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: dynamicScheme != null ? baseScheme.surface : bg,
      textTheme: typo.baseline,
      appBarTheme: AppBarTheme(
        backgroundColor: dynamicScheme != null ? baseScheme.surface : bg,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: TrackUpMotion.heroCardShape(borderColor: colorScheme.outline),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: TrackUpMotion.pillShape,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          textStyle: typo.expressive.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: TrackUpMotion.pillShape,
          side: BorderSide(color: colorScheme.outline),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: TrackUpMotion.pillShape,
        side: BorderSide(color: colorScheme.outline),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          if (states.contains(WidgetState.disabled)) {
            return isSelected
                ? colorScheme.surface
                : colorScheme.onSurface.withValues(alpha: 0.38);
          }
          if (isSelected) return colorScheme.onPrimary;
          return isDark ? colorScheme.outline : colorScheme.onSurfaceVariant;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          if (states.contains(WidgetState.disabled)) {
            return isSelected
                ? colorScheme.onSurface.withValues(alpha: 0.12)
                : colorScheme.surfaceContainerHighest.withValues(alpha: 0.4);
          }
          if (isSelected) return colorScheme.primary;
          return isDark
              ? colorScheme.surfaceContainerHighest
              : colorScheme.surface;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.transparent;
          if (states.contains(WidgetState.disabled)) {
            return colorScheme.onSurface.withValues(alpha: 0.12);
          }
          return isDark
              ? colorScheme.outline
              : colorScheme.onSurfaceVariant.withValues(alpha: 0.6);
        }),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        showDragHandle: true,
        dragHandleColor: colorScheme.onSurfaceVariant.withValues(alpha: 0.45),
        backgroundColor: colorScheme.surfaceContainer,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dividerTheme: DividerThemeData(color: colorScheme.outline, thickness: 1),
      extensions: <ThemeExtension<dynamic>>[tone, typo.expressive, density],
    );
  }
}

extension TrackUpThemeContext on BuildContext {
  TrackUpAccentTones get accentTones =>
      Theme.of(this).extension<TrackUpAccentTones>() ?? AccentToneRegistry.red;

  ExpressiveTextTheme get expressiveText =>
      Theme.of(this).extension<ExpressiveTextTheme>()!;

  TrackUpDensity get densityTokens =>
      Theme.of(this).extension<TrackUpDensity>() ??
      TrackUpDensity.fromCompact(false);
}
