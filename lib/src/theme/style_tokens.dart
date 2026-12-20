import 'package:material_ui/material_ui.dart';

import '../tokens/motion.dart';
import '../tokens/radius.dart';
import '../tokens/spacing.dart';

/// Bundles layout spacing, corner radii, and motion tokens in a single
/// [ThemeExtension] so apps can customize density or feel per theme.
@immutable
class StyleTokens extends ThemeExtension<StyleTokens> {
  /// Creates a [StyleTokens] extension.
  const new({
    this.spacing = StyleSpacing.standard,
    this.radius = StyleRadius.standard,
    this.durations = StyleDurations.standard,
    this.curves = StyleCurves.standardSet,
  });

  /// Standard balanced token preset.
  static const StyleTokens standard = StyleTokens();

  /// Compact token preset (tighter spacing and corners).
  static const StyleTokens compact = StyleTokens(
    spacing: StyleSpacing(unit: 3.5),
    radius: StyleRadius(
      xs: 3.0,
      sm: 6.0,
      md: 8.0,
      lg: 12.0,
      xl: 16.0,
      xxl: 20.0,
    ),
  );

  /// Spacing and sizing tokens.
  final StyleSpacing spacing;

  /// Corner radius tokens.
  final StyleRadius radius;

  /// Animation duration tokens.
  final StyleDurations durations;

  /// Animation curve tokens.
  final StyleCurves curves;

  @override
  StyleTokens copyWith({
    StyleSpacing? spacing,
    StyleRadius? radius,
    StyleDurations? durations,
    StyleCurves? curves,
  }) {
    return StyleTokens(
      spacing: spacing ?? this.spacing,
      radius: radius ?? this.radius,
      durations: durations ?? this.durations,
      curves: curves ?? this.curves,
    );
  }

  @override
  StyleTokens lerp(covariant ThemeExtension<StyleTokens>? other, double t) {
    if (other is! StyleTokens) {
      return this;
    }
    return StyleTokens(
      spacing: StyleSpacing.lerp(spacing, other.spacing, t),
      radius: StyleRadius.lerp(radius, other.radius, t),
      durations: t < 0.5 ? durations : other.durations,
      curves: t < 0.5 ? curves : other.curves,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StyleTokens &&
          spacing == other.spacing &&
          radius == other.radius &&
          durations == other.durations &&
          curves == other.curves;

  @override
  int get hashCode => Object.hash(spacing, radius, durations, curves);
}
