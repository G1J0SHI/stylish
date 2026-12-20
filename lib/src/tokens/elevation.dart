import 'package:flutter/painting.dart';

/// Theme-aware box shadow and glow builders.
abstract final class StyleElevation {
  /// Subtle resting elevation for cards.
  static List<BoxShadow> card({
    required bool isDark,
    Color base = const Color(0xFF000000),
  }) => <BoxShadow>[
    BoxShadow(
      color: base.withValues(alpha: isDark ? 0.35 : 0.06),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
  ];

  /// Tight elevation for interactive controls and chips.
  static List<BoxShadow> control({
    required bool isDark,
    Color base = const Color(0xFF000000),
  }) => <BoxShadow>[
    BoxShadow(
      color: base.withValues(alpha: isDark ? 0.22 : 0.04),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  /// Elevated shadow for floating surfaces, sheets, and modals.
  static List<BoxShadow> overlay({
    required bool isDark,
    Color base = const Color(0xFF000000),
  }) => <BoxShadow>[
    BoxShadow(
      color: base.withValues(alpha: isDark ? 0.45 : 0.14),
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
  ];

  /// Colored ambient glow for status indicators, LED jewels, or active states.
  static List<BoxShadow> glow(
    Color color, {
    double alpha = 0.45,
    double blurRadius = 8,
  }) => <BoxShadow>[
    BoxShadow(
      color: color.withValues(alpha: alpha),
      blurRadius: blurRadius,
    ),
  ];

  /// Subtle top-lit tactile pedestal shadow.
  static List<BoxShadow> pedestal({
    required bool isDark,
    Color shadowColor = const Color(0xFF000000),
    Color highlightColor = const Color(0xFFFFFFFF),
  }) => <BoxShadow>[
    BoxShadow(
      color: shadowColor.withValues(alpha: isDark ? 0.45 : 0.12),
      blurRadius: 18,
      offset: const Offset(0, 8),
    ),
    BoxShadow(
      color: highlightColor.withValues(alpha: isDark ? 0.06 : 0.7),
      blurRadius: 1,
      offset: const Offset(0, -1),
    ),
  ];
}
