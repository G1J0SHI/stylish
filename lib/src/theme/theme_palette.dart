import 'package:material_ui/material_ui.dart';

import '../color/semantic_colors.dart';

/// Data-driven color palette used by `StyleTheme` to construct matched light
/// and dark [ThemeData] objects.
@immutable
class ThemePalette {
  /// Creates a [ThemePalette].
  const new({
    required this.primary,
    this.secondary,
    this.tertiary,
    this.lightBackground,
    this.lightSurface,
    this.darkBackground,
    this.darkSurface,
    this.lightSemantic = const SemanticColors.light(),
    this.darkSemantic = const SemanticColors.dark(),
  });

  /// Primary brand seed/accent color.
  final Color primary;

  /// Optional secondary accent color.
  final Color? secondary;

  /// Optional tertiary accent color.
  final Color? tertiary;

  /// Optional explicit light scaffold background color.
  final Color? lightBackground;

  /// Optional explicit light surface/card color.
  final Color? lightSurface;

  /// Optional explicit dark scaffold background color.
  final Color? darkBackground;

  /// Optional explicit dark surface/card color.
  final Color? darkSurface;

  /// Semantic status colors used in light mode.
  final SemanticColors lightSemantic;

  /// Semantic status colors used in dark mode.
  final SemanticColors darkSemantic;
}

/// Named, selectable theme preset pairing metadata with a [ThemePalette].
@immutable
class ThemePreset {
  /// Creates a [ThemePreset].
  const new({
    required this.id,
    required this.label,
    required this.palette,
    this.description,
  });

  /// Stable identifier suitable for persistence (e.g. `'warm_amber'`).
  final String id;

  /// Human-readable display name.
  final String label;

  /// Optional short description shown in theme pickers.
  final String? description;

  /// Color palette backing this preset.
  final ThemePalette palette;
}
