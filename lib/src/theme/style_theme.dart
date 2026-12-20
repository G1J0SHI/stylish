import 'package:material_ui/material_ui.dart';

import '../color/semantic_colors.dart';
import '../tokens/spacing.dart';
import '../typography/typography.dart';
import 'style_tokens.dart';
import 'theme_palette.dart';

/// Builds consistent Material 3 [ThemeData] instances wired with
/// [SemanticColors] and [StyleTokens] extensions.
abstract final class StyleTheme {
  /// Builds a [ThemeData] directly from a [seedColor].
  static ThemeData fromSeed({
    required Color seedColor,
    Brightness brightness = Brightness.light,
    String? displayFont,
    String? bodyFont,
    StyleTokens tokens = StyleTokens.standard,
    SemanticColors? semanticColors,
    List<ThemeExtension<dynamic>> extraExtensions =
        const <ThemeExtension<dynamic>>[],
  }) {
    return build(
      palette: ThemePalette(
        primary: seedColor,
        lightSemantic: semanticColors ?? const SemanticColors.light(),
        darkSemantic: semanticColors ?? const SemanticColors.dark(),
      ),
      brightness: brightness,
      displayFont: displayFont,
      bodyFont: bodyFont,
      tokens: tokens,
      extraExtensions: extraExtensions,
    );
  }

  /// Builds a [ThemeData] from a [ThemePalette] for [brightness].
  static ThemeData build({
    required ThemePalette palette,
    Brightness brightness = Brightness.light,
    String? displayFont,
    String? bodyFont,
    StyleTokens tokens = StyleTokens.standard,
    List<ThemeExtension<dynamic>> extraExtensions =
        const <ThemeExtension<dynamic>>[],
  }) {
    final isDark = brightness == Brightness.dark;
    final generated = ColorScheme.fromSeed(
      seedColor: palette.primary,
      brightness: brightness,
    );

    final surfaceOverride = isDark ? palette.darkSurface : palette.lightSurface;
    final backgroundOverride = isDark
        ? palette.darkBackground
        : palette.lightBackground;

    final colorScheme = generated.copyWith(
      primary: palette.primary,
      secondary: palette.secondary ?? generated.secondary,
      tertiary: palette.tertiary ?? generated.tertiary,
      surface: surfaceOverride ?? generated.surface,
    );

    final semantic = isDark ? palette.darkSemantic : palette.lightSemantic;
    final textTheme = StyleTypography.buildTextTheme(
      onSurface: colorScheme.onSurface,
      onSurfaceMuted: colorScheme.onSurfaceVariant,
      displayFont: displayFont,
      bodyFont: bodyFont,
    );

    final allExtensions = _mergeExtensions(semantic, tokens, extraExtensions);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: backgroundOverride ?? colorScheme.surface,
      textTheme: textTheme,
      fontFamily: bodyFont,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: backgroundOverride ?? colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: surfaceOverride ?? colorScheme.surfaceContainerLow,
        shape: tokens.radius.roundedShape(
          radius: tokens.radius.lg,
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          minimumSize: const Size(0, StyleSpacing.buttonHeightLg),
          padding: tokens.spacing.buttonInsets,
          shape: tokens.radius.roundedShape(radius: tokens.radius.md),
          textStyle: textTheme.labelLarge,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, StyleSpacing.buttonHeightLg),
          padding: tokens.spacing.buttonInsets,
          shape: tokens.radius.roundedShape(radius: tokens.radius.md),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, StyleSpacing.buttonHeightLg),
          padding: tokens.spacing.buttonInsets,
          shape: tokens.radius.roundedShape(radius: tokens.radius.md),
          side: BorderSide(color: colorScheme.outline),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceOverride ?? colorScheme.surfaceContainerLowest,
        contentPadding: EdgeInsets.symmetric(
          horizontal: tokens.spacing.lg,
          vertical: tokens.spacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: tokens.radius.borderMd,
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: tokens.radius.borderMd,
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: tokens.radius.borderMd,
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: tokens.radius.borderMd,
          borderSide: BorderSide(color: colorScheme.error),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      extensions: allExtensions,
    );
  }

  static List<ThemeExtension<dynamic>> _mergeExtensions(
    SemanticColors semantic,
    StyleTokens tokens,
    List<ThemeExtension<dynamic>> extra,
  ) => [semantic, tokens, ...extra];
}
