import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Material 3 Expressive motion physics, corner radii, and spacing constants.
abstract final class TrackUpMotion {
  static const SpringDescription spatialSpring = SpringDescription(
    mass: 1,
    stiffness: 380,
    damping: 28,
  );

  static const Duration fastDuration = Duration(milliseconds: 180);
  static const Duration standardDuration = Duration(milliseconds: 280);
  static const Duration expressiveDuration = Duration(milliseconds: 380);

  static const double heroCardRadius = 24.0;
  static const double cardRadius = 20.0;
  static const double innerCardRadius = 8.0;
  static const double pillRadius = 999.0;

  static RoundedRectangleBorder heroCardShape({Color? borderColor}) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(heroCardRadius),
      side: borderColor == null
          ? BorderSide.none
          : BorderSide(color: borderColor, width: 1),
    );
  }

  static const RoundedRectangleBorder pillShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(pillRadius)),
  );
}

/// Adaptive density tokens controlled by standard vs compact UI spacing.
@immutable
class TrackUpDensity extends ThemeExtension<TrackUpDensity> {
  const TrackUpDensity({
    required this.isCompact,
    required this.cardPadding,
    required this.listGap,
  });

  factory TrackUpDensity.fromCompact(bool isCompact) {
    return TrackUpDensity(
      isCompact: isCompact,
      cardPadding: isCompact ? 12.0 : 16.0,
      listGap: isCompact ? 8.0 : 12.0,
    );
  }

  final bool isCompact;
  final double cardPadding;
  final double listGap;

  @override
  TrackUpDensity copyWith({
    bool? isCompact,
    double? cardPadding,
    double? listGap,
  }) {
    return TrackUpDensity(
      isCompact: isCompact ?? this.isCompact,
      cardPadding: cardPadding ?? this.cardPadding,
      listGap: listGap ?? this.listGap,
    );
  }

  @override
  TrackUpDensity lerp(
    covariant ThemeExtension<TrackUpDensity>? other,
    double t,
  ) {
    if (other is! TrackUpDensity) return this;
    return TrackUpDensity(
      isCompact: t < 0.5 ? isCompact : other.isCompact,
      cardPadding: lerpDouble(cardPadding, other.cardPadding, t) ?? cardPadding,
      listGap: lerpDouble(listGap, other.listGap, t) ?? listGap,
    );
  }
}
