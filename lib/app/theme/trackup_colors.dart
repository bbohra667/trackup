import 'package:material_ui/material_ui.dart';

/// Base warm cream (light) and deep espresso (dark) surface tokens plus the
/// 10 curated accent tone presets for TrackUp's Material 3 Expressive theme.
abstract final class TrackUpSurfacePalette {
  // Light warm parchment / cream surface hierarchy.
  static const Color lightBackground = Color(0xFFFFFAE3);
  static const Color lightSurface = Color(0xFFEFEAD6);
  static const Color lightSurfaceContainer = Color(0xFFFFF3D6);
  static const Color lightSurfaceContainerHigh = Color(0xFFDFD6B8);
  static const Color lightOutline = Color(0xFFDFD6B8);
  static const Color lightOnSurface = Color(0xFF1A1A1A);
  static const Color lightOnSurfaceVariant = Color(0xFF6B6453);
  static const Color lightError = Color(0xFFC2341C);

  // Dark deep roasted espresso / charcoal surface hierarchy.
  static const Color darkBackground = Color(0xFF0F0C06);
  static const Color darkSurface = Color(0xFF080502);
  static const Color darkSurfaceContainer = Color(0xFF1C1810);
  static const Color darkSurfaceContainerHigh = Color(0xFF28231A);
  static const Color darkOutline = Color(0xFF3D372C);
  static const Color darkOnSurface = Color(0xFFDFD7C0);
  static const Color darkOnSurfaceVariant = Color(0xFFA29B88);
  static const Color darkError = Color(0xFFC74C3F);
}

/// Expressive accent tone preset paired with a tonal seed and high-contrast
/// light/dark badge foreground & soft container roles.
@immutable
class TrackUpAccentTones extends ThemeExtension<TrackUpAccentTones> {
  const TrackUpAccentTones({
    required this.key,
    required this.label,
    required this.seed,
    required this.fill,
    required this.onFill,
    required this.fgLight,
    required this.softLight,
    required this.fgDark,
    required this.softDark,
  });

  final String key;
  final String label;
  final Color seed;
  final Color fill;
  final Color onFill;
  final Color fgLight;
  final Color softLight;
  final Color fgDark;
  final Color softDark;

  Color foregroundFor(Brightness brightness) =>
      brightness == Brightness.dark ? fgDark : fgLight;

  Color softContainerFor(Brightness brightness) =>
      brightness == Brightness.dark ? softDark : softLight;

  @override
  TrackUpAccentTones copyWith({
    String? key,
    String? label,
    Color? seed,
    Color? fill,
    Color? onFill,
    Color? fgLight,
    Color? softLight,
    Color? fgDark,
    Color? softDark,
  }) {
    return TrackUpAccentTones(
      key: key ?? this.key,
      label: label ?? this.label,
      seed: seed ?? this.seed,
      fill: fill ?? this.fill,
      onFill: onFill ?? this.onFill,
      fgLight: fgLight ?? this.fgLight,
      softLight: softLight ?? this.softLight,
      fgDark: fgDark ?? this.fgDark,
      softDark: softDark ?? this.softDark,
    );
  }

  @override
  TrackUpAccentTones lerp(
    covariant ThemeExtension<TrackUpAccentTones>? other,
    double t,
  ) {
    if (other is! TrackUpAccentTones) return this;
    return TrackUpAccentTones(
      key: t < 0.5 ? key : other.key,
      label: t < 0.5 ? label : other.label,
      seed: Color.lerp(seed, other.seed, t) ?? seed,
      fill: Color.lerp(fill, other.fill, t) ?? fill,
      onFill: Color.lerp(onFill, other.onFill, t) ?? onFill,
      fgLight: Color.lerp(fgLight, other.fgLight, t) ?? fgLight,
      softLight: Color.lerp(softLight, other.softLight, t) ?? softLight,
      fgDark: Color.lerp(fgDark, other.fgDark, t) ?? fgDark,
      softDark: Color.lerp(softDark, other.softDark, t) ?? softDark,
    );
  }
}

/// Registry of all 10 curated accent tone presets.
abstract final class AccentToneRegistry {
  static const Color sharedOnFill = Color(0xFF16140F);

  static const TrackUpAccentTones red = TrackUpAccentTones(
    key: 'red',
    label: 'Red',
    seed: Color(0xFFE75347),
    fill: Color(0xFFDE5C53),
    onFill: sharedOnFill,
    fgLight: Color(0xFFB32309),
    softLight: Color(0xFFFFDCD7),
    fgDark: Color(0xFFFD8074),
    softDark: Color(0xFF512824),
  );

  static const TrackUpAccentTones orange = TrackUpAccentTones(
    key: 'orange',
    label: 'Orange',
    seed: Color(0xFFD67524),
    fill: Color(0xFFD36C00),
    onFill: sharedOnFill,
    fgLight: Color(0xFF994800),
    softLight: Color(0xFFFFDDC6),
    fgDark: Color(0xFFFDA76A),
    softDark: Color(0xFF4D2C13),
  );

  static const TrackUpAccentTones yellow = TrackUpAccentTones(
    key: 'yellow',
    label: 'Yellow',
    seed: Color(0xFFE4A83B),
    fill: Color(0xFFE0A020),
    onFill: sharedOnFill,
    fgLight: Color(0xFF845503),
    softLight: Color(0xFFF9E1AE),
    fgDark: Color(0xFFF5C16D),
    softDark: Color(0xFF473108),
  );

  static const TrackUpAccentTones lime = TrackUpAccentTones(
    key: 'lime',
    label: 'Lime',
    seed: Color(0xFF77A329),
    fill: Color(0xFF6F9E09),
    onFill: sharedOnFill,
    fgLight: Color(0xFF456900),
    softLight: Color(0xFFD5EBB9),
    fgDark: Color(0xFFB2DB7B),
    softDark: Color(0xFF2C3B16),
  );

  static const TrackUpAccentTones green = TrackUpAccentTones(
    key: 'green',
    label: 'Green',
    seed: Color(0xFF39AC5C),
    fill: Color(0xFF22A752),
    onFill: sharedOnFill,
    fgLight: Color(0xFF066C3F),
    softLight: Color(0xFFC0EEC9),
    fgDark: Color(0xFF7BD690),
    softDark: Color(0xFF1B3E24),
  );

  static const TrackUpAccentTones teal = TrackUpAccentTones(
    key: 'teal',
    label: 'Teal',
    seed: Color(0xFF2CA797),
    fill: Color(0xFF00A291),
    onFill: sharedOnFill,
    fgLight: Color(0xFF016A62),
    softLight: Color(0xFFADF0E3),
    fgDark: Color(0xFF75D1C2),
    softDark: Color(0xFF003F38),
  );

  static const TrackUpAccentTones cyan = TrackUpAccentTones(
    key: 'cyan',
    label: 'Cyan',
    seed: Color(0xFF2CA2BC),
    fill: Color(0xFF029DB8),
    onFill: sharedOnFill,
    fgLight: Color(0xFF00687A),
    softLight: Color(0xFFB0EDFF),
    fgDark: Color(0xFF74CDE3),
    softDark: Color(0xFF003D4A),
  );

  static const TrackUpAccentTones blue = TrackUpAccentTones(
    key: 'blue',
    label: 'Blue',
    seed: Color(0xFF5292EF),
    fill: Color(0xFF468BEE),
    onFill: sharedOnFill,
    fgLight: Color(0xFF235FA7),
    softLight: Color(0xFFD4E4FF),
    fgDark: Color(0xFF88BFFF),
    softDark: Color(0xFF213655),
  );

  static const TrackUpAccentTones purple = TrackUpAccentTones(
    key: 'purple',
    label: 'Purple',
    seed: Color(0xFFA27AE2),
    fill: Color(0xFF9D71E0),
    onFill: sharedOnFill,
    fgLight: Color(0xFF6D45C0),
    softLight: Color(0xFFE8DEFF),
    fgDark: Color(0xFFCBAAFF),
    softDark: Color(0xFF3A2D50),
  );

  static const TrackUpAccentTones pink = TrackUpAccentTones(
    key: 'pink',
    label: 'Pink',
    seed: Color(0xFFDC648A),
    fill: Color(0xFFD95984),
    onFill: sharedOnFill,
    fgLight: Color(0xFFB91057),
    softLight: Color(0xFFFFDAE3),
    fgDark: Color(0xFFFF98B7),
    softDark: Color(0xFF4F2733),
  );

  static const List<TrackUpAccentTones> presets = [
    red,
    orange,
    yellow,
    lime,
    green,
    teal,
    cyan,
    blue,
    purple,
    pink,
  ];

  static final RegExp _customHexRegex = RegExp(
    r'^(?:custom:)?#?([0-9a-f]{6})$',
  );

  /// Parses `'custom:#RRGGBB'` or `'#RRGGBB'` keys into a [Color].
  static Color? tryParseCustomColor(String key) {
    final normalized = key.trim().toLowerCase();
    final match = _customHexRegex.firstMatch(normalized);
    if (match == null) return null;
    final value = int.tryParse(match.group(1)!, radix: 16);
    if (value == null) return null;
    return Color(0xFF000000 | value);
  }

  /// Encodes a custom [color] into its persisted `'custom:#RRGGBB'` preference key.
  static String customKeyForColor(Color color) {
    final rgb = (color.toARGB32() & 0xFFFFFF)
        .toRadixString(16)
        .padLeft(6, '0')
        .toUpperCase();
    return 'custom:#$rgb';
  }

  /// Derives readable light/dark tonal tokens from an arbitrary custom [seed].
  static TrackUpAccentTones fromCustomColor(Color seed) {
    final lightScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    );
    final darkScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
    );
    return TrackUpAccentTones(
      key: customKeyForColor(seed),
      label: 'Custom',
      seed: seed,
      fill: seed,
      onFill: seed.computeLuminance() > 0.42 ? sharedOnFill : Colors.white,
      fgLight: lightScheme.primary,
      softLight: lightScheme.primaryContainer,
      fgDark: darkScheme.primary,
      softDark: darkScheme.primaryContainer,
    );
  }

  static TrackUpAccentTones byKey(String key) {
    final normalized = key.trim().toLowerCase();
    for (final preset in presets) {
      if (preset.key == normalized) return preset;
    }
    final customColor = tryParseCustomColor(normalized);
    if (customColor != null) {
      return fromCustomColor(customColor);
    }
    return red;
  }
}
