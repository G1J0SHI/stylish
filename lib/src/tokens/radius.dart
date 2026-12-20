import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Corner radius tokens and shape builders (rounded, pill, and chamfered).
@immutable
class StyleRadius {
  /// Creates a [StyleRadius] token set.
  const new({
    this.xxs = 2.0,
    this.xs = 4.0,
    this.sm = 8.0,
    this.md = 12.0,
    this.lg = 16.0,
    this.xl = 20.0,
    this.xxl = 28.0,
    this.pill = 999.0,
  });

  /// Creates a [StyleRadius] interpolated between [a] and [b] by [t].
  factory lerp(StyleRadius a, StyleRadius b, double t) {
    double l(double x, double y) => x + (y - x) * t;
    return StyleRadius(
      xxs: l(a.xxs, b.xxs),
      xs: l(a.xs, b.xs),
      sm: l(a.sm, b.sm),
      md: l(a.md, b.md),
      lg: l(a.lg, b.lg),
      xl: l(a.xl, b.xl),
      xxl: l(a.xxl, b.xxl),
      pill: l(a.pill, b.pill),
    );
  }

  /// Standard radius scale.
  static const StyleRadius standard = StyleRadius();

  // Compile-time constant radius tokens for `const` shapes and BorderRadius.

  /// Tiny constant corner radius (`2.0`).
  static const double r2 = 2.0;

  /// Extra-small constant corner radius (`4.0`).
  static const double r4 = 4.0;

  /// Small constant corner radius (`8.0`).
  static const double r8 = 8.0;

  /// Medium constant corner radius (`12.0`).
  static const double r12 = 12.0;

  /// Large constant corner radius (`16.0`).
  static const double r16 = 16.0;

  /// Extra-large constant corner radius (`20.0`).
  static const double r20 = 20.0;

  /// Extra-extra-large constant corner radius (`28.0`).
  static const double r28 = 28.0;

  /// Full pill/racetrack constant corner radius (`999.0`).
  static const double rPill = 999.0;

  /// Tiny corner radius (`2.0`).
  final double xxs;

  /// Extra-small corner radius (`4.0`).
  final double xs;

  /// Small corner radius (`8.0`).
  final double sm;

  /// Medium corner radius (`12.0`).
  final double md;

  /// Large corner radius (`16.0`).
  final double lg;

  /// Extra-large corner radius (`20.0`).
  final double xl;

  /// Extra-extra-large corner radius (`28.0`).
  final double xxl;

  /// Full pill / racetrack radius (`999.0`).
  final double pill;

  /// Circular [BorderRadius] using [sm].
  BorderRadius get borderSm => BorderRadius.circular(sm);

  /// Circular [BorderRadius] using [md].
  BorderRadius get borderMd => BorderRadius.circular(md);

  /// Circular [BorderRadius] using [lg].
  BorderRadius get borderLg => BorderRadius.circular(lg);

  /// Circular [BorderRadius] using [xl].
  BorderRadius get borderXl => BorderRadius.circular(xl);

  /// Circular [BorderRadius] using [pill].
  BorderRadius get borderPill => BorderRadius.circular(pill);

  /// Top-only rounded [BorderRadius] suitable for bottom sheets.
  BorderRadius topSheet([double? radius]) =>
      BorderRadius.vertical(top: Radius.circular(radius ?? xl));

  /// Rounded border shape using [radius] (defaults to [md]).
  RoundedRectangleBorder roundedShape({
    double? radius,
    BorderSide side = BorderSide.none,
  }) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius ?? md),
      side: side,
    );
  }

  /// Chamfered (beveled) border shape useful for technical/industrial UIs.
  BeveledRectangleBorder chamferShape({
    double? chamfer,
    BorderSide side = BorderSide.none,
  }) {
    return BeveledRectangleBorder(
      borderRadius: BorderRadius.circular(chamfer ?? sm),
      side: side,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StyleRadius &&
          xxs == other.xxs &&
          xs == other.xs &&
          sm == other.sm &&
          md == other.md &&
          lg == other.lg &&
          xl == other.xl &&
          xxl == other.xxl &&
          pill == other.pill;

  @override
  int get hashCode => Object.hash(xxs, xs, sm, md, lg, xl, xxl, pill);
}
