import 'package:flutter/painting.dart';

import 'elevation.dart';
import 'radius.dart';

/// Composable surface and border decoration builders.
abstract final class StyleDecorations {
  /// Extra-small chamfer bevel (`2.0`).
  static const double chamferXs = 2.0;

  /// Small chamfer bevel (`4.0`).
  static const double chamferSm = 4.0;

  /// Medium chamfer bevel (`8.0`).
  static const double chamferMd = 8.0;

  /// Large chamfer bevel (`12.0`).
  static const double chamferLg = 12.0;

  /// Standard rounded card [BoxDecoration].
  static BoxDecoration card({
    required Color color,
    required bool isDark,
    Color? borderColor,
    double borderWidth = 1.0,
    double radius = 16.0,
    bool elevated = true,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: borderColor != null
          ? Border.all(color: borderColor, width: borderWidth)
          : null,
      boxShadow: elevated ? StyleElevation.card(isDark: isDark) : null,
    );
  }

  /// Pill/racetrack [BoxDecoration] for badges, chips, and floating docks.
  static BoxDecoration pill({
    required Color color,
    Color? borderColor,
    double borderWidth = 1.0,
    List<BoxShadow>? boxShadow,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: StyleRadius.standard.borderPill,
      border: borderColor != null
          ? Border.all(color: borderColor, width: borderWidth)
          : null,
      boxShadow: boxShadow,
    );
  }

  /// Chamfered (beveled) [ShapeDecoration] for technical/HUD surfaces.
  static ShapeDecoration chamfer({
    required Color color,
    required Color borderColor,
    double chamfer = 8.0,
    double borderWidth = 1.0,
    List<BoxShadow>? shadows,
  }) {
    return ShapeDecoration(
      color: color,
      shadows: shadows,
      shape: StyleRadius.standard.chamferShape(
        chamfer: chamfer,
        side: BorderSide(color: borderColor, width: borderWidth),
      ),
    );
  }

  /// Input container [BoxDecoration] with optional focus/error border states.
  static BoxDecoration input({
    required Color color,
    required Color borderColor,
    double borderWidth = 1.0,
    double radius = 12.0,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: borderColor, width: borderWidth),
    );
  }
}
