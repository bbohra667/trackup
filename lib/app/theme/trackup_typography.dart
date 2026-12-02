import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Material 3 Expressive 15 emphasized typography slots paired alongside
/// Flutter's 15 baseline [TextTheme] slots (30 total styles), combining
/// Archivo Black, Inter, and tabular JetBrains Mono.
@immutable
class ExpressiveTextTheme extends ThemeExtension<ExpressiveTextTheme> {
  const ExpressiveTextTheme({
    required this.displayLarge,
    required this.displayMedium,
    required this.displaySmall,
    required this.headlineLarge,
    required this.headlineMedium,
    required this.headlineSmall,
    required this.titleLarge,
    required this.titleMedium,
    required this.titleSmall,
    required this.bodyLarge,
    required this.bodyMedium,
    required this.bodySmall,
    required this.labelLarge,
    required this.labelMedium,
    required this.labelSmall,
    required this.priceLarge,
    required this.priceMedium,
    required this.priceSmall,
  });

  final TextStyle displayLarge;
  final TextStyle displayMedium;
  final TextStyle displaySmall;
  final TextStyle headlineLarge;
  final TextStyle headlineMedium;
  final TextStyle headlineSmall;
  final TextStyle titleLarge;
  final TextStyle titleMedium;
  final TextStyle titleSmall;
  final TextStyle bodyLarge;
  final TextStyle bodyMedium;
  final TextStyle bodySmall;
  final TextStyle labelLarge;
  final TextStyle labelMedium;
  final TextStyle labelSmall;

  /// Dedicated tabular JetBrains Mono metric styles for prices and deltas.
  final TextStyle priceLarge;
  final TextStyle priceMedium;
  final TextStyle priceSmall;

  @override
  ExpressiveTextTheme copyWith({
    TextStyle? displayLarge,
    TextStyle? displayMedium,
    TextStyle? displaySmall,
    TextStyle? headlineLarge,
    TextStyle? headlineMedium,
    TextStyle? headlineSmall,
    TextStyle? titleLarge,
    TextStyle? titleMedium,
    TextStyle? titleSmall,
    TextStyle? bodyLarge,
    TextStyle? bodyMedium,
    TextStyle? bodySmall,
    TextStyle? labelLarge,
    TextStyle? labelMedium,
    TextStyle? labelSmall,
    TextStyle? priceLarge,
    TextStyle? priceMedium,
    TextStyle? priceSmall,
  }) {
    return ExpressiveTextTheme(
      displayLarge: displayLarge ?? this.displayLarge,
      displayMedium: displayMedium ?? this.displayMedium,
      displaySmall: displaySmall ?? this.displaySmall,
      headlineLarge: headlineLarge ?? this.headlineLarge,
      headlineMedium: headlineMedium ?? this.headlineMedium,
      headlineSmall: headlineSmall ?? this.headlineSmall,
      titleLarge: titleLarge ?? this.titleLarge,
      titleMedium: titleMedium ?? this.titleMedium,
      titleSmall: titleSmall ?? this.titleSmall,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodySmall: bodySmall ?? this.bodySmall,
      labelLarge: labelLarge ?? this.labelLarge,
      labelMedium: labelMedium ?? this.labelMedium,
      labelSmall: labelSmall ?? this.labelSmall,
      priceLarge: priceLarge ?? this.priceLarge,
      priceMedium: priceMedium ?? this.priceMedium,
      priceSmall: priceSmall ?? this.priceSmall,
    );
  }

  @override
  ExpressiveTextTheme lerp(
    covariant ThemeExtension<ExpressiveTextTheme>? other,
    double t,
  ) {
    if (other is! ExpressiveTextTheme) return this;
    return ExpressiveTextTheme(
      displayLarge: TextStyle.lerp(displayLarge, other.displayLarge, t)!,
      displayMedium: TextStyle.lerp(displayMedium, other.displayMedium, t)!,
      displaySmall: TextStyle.lerp(displaySmall, other.displaySmall, t)!,
      headlineLarge: TextStyle.lerp(headlineLarge, other.headlineLarge, t)!,
      headlineMedium: TextStyle.lerp(headlineMedium, other.headlineMedium, t)!,
      headlineSmall: TextStyle.lerp(headlineSmall, other.headlineSmall, t)!,
      titleLarge: TextStyle.lerp(titleLarge, other.titleLarge, t)!,
      titleMedium: TextStyle.lerp(titleMedium, other.titleMedium, t)!,
      titleSmall: TextStyle.lerp(titleSmall, other.titleSmall, t)!,
      bodyLarge: TextStyle.lerp(bodyLarge, other.bodyLarge, t)!,
      bodyMedium: TextStyle.lerp(bodyMedium, other.bodyMedium, t)!,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t)!,
      labelLarge: TextStyle.lerp(labelLarge, other.labelLarge, t)!,
      labelMedium: TextStyle.lerp(labelMedium, other.labelMedium, t)!,
      labelSmall: TextStyle.lerp(labelSmall, other.labelSmall, t)!,
      priceLarge: TextStyle.lerp(priceLarge, other.priceLarge, t)!,
      priceMedium: TextStyle.lerp(priceMedium, other.priceMedium, t)!,
      priceSmall: TextStyle.lerp(priceSmall, other.priceSmall, t)!,
    );
  }
}

/// Builds the 15 baseline + 15 emphasized Material 3 Expressive text styles.
abstract final class TrackUpTypography {
  static bool useGoogleFonts = true;

  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  static TextStyle _archivo(
    double size,
    double lineHeight,
    double letterSpacing,
    Color color,
  ) {
    if (!useGoogleFonts) {
      return TextStyle(
        fontFamily: 'ArchivoBlack',
        fontSize: size,
        height: lineHeight / size,
        letterSpacing: letterSpacing,
        fontWeight: FontWeight.w900,
        color: color,
      );
    }
    return GoogleFonts.archivoBlack(
      fontSize: size,
      height: lineHeight / size,
      letterSpacing: letterSpacing,
      fontWeight: FontWeight.w900,
      color: color,
    );
  }

  static TextStyle _inter(
    double size,
    double lineHeight,
    double letterSpacing,
    FontWeight weight,
    Color color,
  ) {
    if (!useGoogleFonts) {
      return TextStyle(
        fontFamily: 'Inter',
        fontSize: size,
        height: lineHeight / size,
        letterSpacing: letterSpacing,
        fontWeight: weight,
        color: color,
      );
    }
    return GoogleFonts.inter(
      fontSize: size,
      height: lineHeight / size,
      letterSpacing: letterSpacing,
      fontWeight: weight,
      color: color,
    );
  }

  static TextStyle _mono(
    double size,
    double lineHeight,
    double letterSpacing,
    FontWeight weight,
    Color color,
  ) {
    if (!useGoogleFonts) {
      return TextStyle(
        fontFamily: 'JetBrainsMono',
        fontSize: size,
        height: lineHeight / size,
        letterSpacing: letterSpacing,
        fontWeight: weight,
        fontFeatures: _tabular,
        color: color,
      );
    }
    return GoogleFonts.jetBrainsMono(
      fontSize: size,
      height: lineHeight / size,
      letterSpacing: letterSpacing,
      fontWeight: weight,
      fontFeatures: _tabular,
      color: color,
    );
  }

  static ({TextTheme baseline, ExpressiveTextTheme expressive}) build({
    required Color onSurface,
    required Color onSurfaceVariant,
  }) {
    final baseline = TextTheme(
      displayLarge: _archivo(44, 52, -0.25, onSurface),
      displayMedium: _archivo(36, 44, 0.0, onSurface),
      displaySmall: _archivo(30, 38, 0.0, onSurface),
      headlineLarge: _archivo(24, 30, 0.0, onSurface),
      headlineMedium: _inter(21, 28, 0.0, FontWeight.w700, onSurface),
      headlineSmall: _inter(18, 24, 0.0, FontWeight.w600, onSurface),
      titleLarge: _inter(18, 24, 0.0, FontWeight.w700, onSurface),
      titleMedium: _inter(14.5, 20, 0.1, FontWeight.w600, onSurface),
      titleSmall: _inter(13, 18, 0.1, FontWeight.w500, onSurface),
      bodyLarge: _inter(14.5, 20, 0.3, FontWeight.w400, onSurface),
      bodyMedium: _inter(13, 18, 0.2, FontWeight.w400, onSurfaceVariant),
      bodySmall: _inter(11.5, 16, 0.3, FontWeight.w400, onSurfaceVariant),
      labelLarge: _inter(13, 18, 0.1, FontWeight.w600, onSurface),
      labelMedium: _inter(11, 15, 0.4, FontWeight.w500, onSurfaceVariant),
      labelSmall: _inter(10.5, 14, 0.4, FontWeight.w500, onSurfaceVariant),
    );

    final expressive = ExpressiveTextTheme(
      displayLarge: _archivo(44, 52, -0.25, onSurface),
      displayMedium: _archivo(36, 44, 0.0, onSurface),
      displaySmall: _archivo(30, 38, 0.0, onSurface),
      headlineLarge: _archivo(24, 30, 0.0, onSurface),
      headlineMedium: _inter(21, 28, 0.0, FontWeight.w800, onSurface),
      headlineSmall: _inter(18, 24, 0.0, FontWeight.w700, onSurface),
      titleLarge: _inter(18, 24, 0.0, FontWeight.w800, onSurface),
      titleMedium: _inter(14.5, 20, 0.1, FontWeight.w700, onSurface),
      titleSmall: _inter(13, 18, 0.1, FontWeight.w600, onSurface),
      bodyLarge: _inter(14.5, 20, 0.3, FontWeight.w500, onSurface),
      bodyMedium: _inter(13, 18, 0.2, FontWeight.w500, onSurface),
      bodySmall: _inter(11.5, 16, 0.3, FontWeight.w500, onSurfaceVariant),
      labelLarge: _inter(13, 18, 0.1, FontWeight.w700, onSurface),
      labelMedium: _inter(11, 15, 0.4, FontWeight.w600, onSurface),
      labelSmall: _mono(10.5, 14, 0.4, FontWeight.w600, onSurfaceVariant),
      priceLarge: _mono(22, 28, -0.2, FontWeight.w800, onSurface),
      priceMedium: _mono(15, 20, 0.0, FontWeight.w700, onSurface),
      priceSmall: _mono(12, 16, 0.15, FontWeight.w600, onSurface),
    );

    return (baseline: baseline, expressive: expressive);
  }
}
