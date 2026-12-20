import 'package:material_ui/material_ui.dart';

/// Font-agnostic typography builders and numeric readability helpers.
abstract final class StyleTypography {
  /// Builds a consistent Material 3 [TextTheme] using optional [displayFont]
  /// and [bodyFont] family names (works with bundled fonts or `google_fonts`).
  static TextTheme buildTextTheme({
    required Color onSurface,
    required Color onSurfaceMuted,
    String? displayFont,
    String? bodyFont,
  }) {
    TextStyle display(
      double size,
      FontWeight weight, {
      double height = 1.2,
      double letterSpacing = -0.5,
      Color? color,
    }) => TextStyle(
      fontFamily: displayFont ?? bodyFont,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      color: color ?? onSurface,
    );

    TextStyle body(
      double size,
      FontWeight weight, {
      double height = 1.45,
      double letterSpacing = 0.0,
      Color? color,
    }) => TextStyle(
      fontFamily: bodyFont,
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      color: color ?? onSurface,
    );

    return TextTheme(
      displayLarge: display(
        56,
        FontWeight.w800,
        height: 1.05,
        letterSpacing: -2.0,
      ),
      displayMedium: display(
        40,
        FontWeight.w800,
        height: 1.1,
        letterSpacing: -1.2,
      ),
      displaySmall: display(
        32,
        FontWeight.w700,
        height: 1.15,
        letterSpacing: -0.8,
      ),
      headlineLarge: display(28, FontWeight.w700),
      headlineMedium: display(
        24,
        FontWeight.w700,
        height: 1.25,
        letterSpacing: -0.4,
      ),
      headlineSmall: display(
        20,
        FontWeight.w600,
        height: 1.3,
        letterSpacing: -0.2,
      ),
      titleLarge: display(
        18,
        FontWeight.w600,
        height: 1.3,
        letterSpacing: -0.1,
      ),
      titleMedium: body(16, FontWeight.w600, height: 1.35),
      titleSmall: body(14, FontWeight.w600, height: 1.35),
      bodyLarge: body(16, FontWeight.w400),
      bodyMedium: body(14, FontWeight.w400),
      bodySmall: body(12, FontWeight.w400, color: onSurfaceMuted),
      labelLarge: body(14, FontWeight.w600, letterSpacing: 0.2),
      labelMedium: body(12, FontWeight.w600, letterSpacing: 0.4),
      labelSmall: body(
        11,
        FontWeight.w500,
        letterSpacing: 0.5,
        color: onSurfaceMuted,
      ),
    );
  }
}

/// Concise readability & numeric formatting helpers on [TextStyle].
extension StyleTextStyleExtension on TextStyle {
  /// Enables tabular (fixed-width) numerals to prevent horizontal jitter in
  /// counters, timers, currencies, and telemetry readouts.
  TextStyle tabularFigures() =>
      _withFeatures(const <FontFeature>[FontFeature.tabularFigures()]);

  /// Enables slashed zero glyphs for disambiguating `0` and `O`.
  TextStyle slashedZero() =>
      _withFeatures(const <FontFeature>[FontFeature.slashedZero()]);

  /// Combines tabular numerals and slashed zeros for numeric readouts.
  TextStyle numericReadout() => _withFeatures(const <FontFeature>[
    FontFeature.tabularFigures(),
    FontFeature.slashedZero(),
  ]);

  /// Returns a copy with [color] applied.
  TextStyle withColor(Color color) => copyWith(color: color);

  /// Returns a copy with [FontWeight.w500].
  TextStyle get medium => copyWith(fontWeight: FontWeight.w500);

  /// Returns a copy with [FontWeight.w600].
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);

  /// Returns a copy with [FontWeight.w700].
  TextStyle get bold => copyWith(fontWeight: FontWeight.w700);

  TextStyle _withFeatures(List<FontFeature> added) {
    final existing = fontFeatures ?? const <FontFeature>[];
    return copyWith(fontFeatures: <FontFeature>[...existing, ...added]);
  }
}
