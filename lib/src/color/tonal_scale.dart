import 'package:flutter/painting.dart';

/// Programmatic shade, tint, and WCAG contrast utilities derived from a single
/// base [Color] — eliminating hand-typed `primaryShade1..10` / `tint1..10` lists.
final class TonalScale {
  /// Creates a [TonalScale] anchored at [base].
  const new(this.base);

  /// The anchor brand or accent color.
  final Color base;

  /// Blends [base] toward black by [amount] (`0.0` to `1.0`).
  Color shade(double amount) => _mix(base, const Color(0xFF000000), amount);

  /// Blends [base] toward white by [amount] (`0.0` to `1.0`).
  Color tint(double amount) => _mix(base, const Color(0xFFFFFFFF), amount);

  /// Returns a darker shade at step `1..10` (10%..100% toward black).
  Color shadeStep(int step) {
    assert(step >= 1 && step <= 10, 'step must be between 1 and 10');
    return shade(step / 10.0);
  }

  /// Returns a lighter tint at step `1..10` (10%..100% toward white).
  Color tintStep(int step) {
    assert(step >= 1 && step <= 10, 'step must be between 1 and 10');
    return tint(step / 10.0);
  }

  /// Ten progressively darker shades (`10%` through `100%`).
  List<Color> get shades => List<Color>.generate(
    10,
    (index) => shadeStep(index + 1),
    growable: false,
  );

  /// Ten progressively lighter tints (`10%` through `100%`).
  List<Color> get tints =>
      List<Color>.generate(10, (index) => tintStep(index + 1), growable: false);

  /// Generates a 3-stop diagonal [LinearGradient] derived from [base].
  LinearGradient get gradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[shade(0.15), base, tint(0.2)],
    stops: const <double>[0.0, 0.5, 1.0],
  );

  /// Computes the WCAG 2.1 contrast ratio between [a] and [b] (`1.0`..`21.0`).
  static double contrastRatio(Color a, Color b) {
    final l1 = a.computeLuminance();
    final l2 = b.computeLuminance();
    final lighter = l1 > l2 ? l1 : l2;
    final darker = l1 > l2 ? l2 : l1;
    return (lighter + 0.05) / (darker + 0.05);
  }

  /// Picks whichever of [light] or [dark] yields the higher contrast ratio
  /// against [background].
  static Color onColorFor(
    Color background, {
    Color light = const Color(0xFFFFFFFF),
    Color dark = const Color(0xFF111827),
  }) {
    final lightContrast = contrastRatio(background, light);
    final darkContrast = contrastRatio(background, dark);
    return lightContrast >= darkContrast ? light : dark;
  }

  static Color _mix(Color from, Color to, double t) {
    final clamped = t.clamp(0.0, 1.0);
    return Color.lerp(from, to, clamped) ?? from;
  }
}

/// Convenience color manipulation helpers on [Color].
extension StylishColorExtension on Color {
  /// Returns a [TonalScale] anchored at this color.
  TonalScale get tonalScale => TonalScale(this);

  /// Returns a darker version mixed toward black by [amount] (`0.0`..`1.0`).
  Color shade(double amount) => TonalScale(this).shade(amount);

  /// Returns a lighter version mixed toward white by [amount] (`0.0`..`1.0`).
  Color tint(double amount) => TonalScale(this).tint(amount);

  /// Picks a high-contrast foreground color for this background.
  Color get onColor => TonalScale.onColorFor(this);
}
