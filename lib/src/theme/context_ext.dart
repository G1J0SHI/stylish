import 'package:material_ui/material_ui.dart';

import '../color/semantic_colors.dart';
import '../tokens/motion.dart';
import '../tokens/radius.dart';
import '../tokens/spacing.dart';
import 'style_tokens.dart';

/// Ergonomic theme and design-token accessors on [BuildContext].
extension StylishContextExtension on BuildContext {
  /// Nearest [ThemeData].
  ThemeData get theme => Theme.of(this);

  /// Nearest [ColorScheme].
  ColorScheme get colorScheme => theme.colorScheme;

  /// Nearest [TextTheme].
  TextTheme get textTheme => theme.textTheme;

  /// Whether the active theme uses [Brightness.dark].
  bool get isDarkMode => theme.brightness == Brightness.dark;

  /// Nearest [SemanticColors] extension, falling back to light/dark defaults
  /// if not explicitly registered on the theme.
  SemanticColors get semanticColors =>
      theme.extension<SemanticColors>() ??
      (isDarkMode ? const SemanticColors.dark() : const SemanticColors.light());

  /// Nearest [StyleTokens] extension, falling back to [StyleTokens.standard].
  StyleTokens get styleTokens =>
      theme.extension<StyleTokens>() ?? StyleTokens.standard;

  /// Active [StyleSpacing] tokens.
  StyleSpacing get spacing => styleTokens.spacing;

  /// Active [StyleRadius] tokens.
  StyleRadius get radius => styleTokens.radius;

  /// Active [StyleDurations] tokens.
  StyleDurations get durations => styleTokens.durations;

  /// Active [StyleCurves] tokens.
  StyleCurves get curves => styleTokens.curves;
}
