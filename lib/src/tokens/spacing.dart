import 'package:flutter/widgets.dart';

/// 4pt-based spacing, padding, and sizing design tokens.
@immutable
class StyleSpacing {
  /// Creates a [StyleSpacing] scale anchored at [unit] (defaults to `4.0`).
  const new({this.unit = 4.0});

  /// Creates a [StyleSpacing] interpolated between [a] and [b] by [t].
  factory lerp(StyleSpacing a, StyleSpacing b, double t) =>
      StyleSpacing(unit: a.unit + (b.unit - a.unit) * t);

  /// Standard 4pt spacing scale.
  static const StyleSpacing standard = StyleSpacing();

  // Compile-time constant 4pt tokens for `const` widgets and EdgeInsets.

  /// Zero spacing (`0.0`).
  static const double space0 = 0.0;

  /// Extra-extra-small constant spacing (`2.0`).
  static const double space2 = 2.0;

  /// Extra-small constant spacing (`4.0`).
  static const double space4 = 4.0;

  /// Small constant spacing (`8.0`).
  static const double space8 = 8.0;

  /// Medium constant spacing (`12.0`).
  static const double space12 = 12.0;

  /// Large constant spacing (`16.0`).
  static const double space16 = 16.0;

  /// Extra-large constant spacing (`20.0`).
  static const double space20 = 20.0;

  /// Extra-extra-large constant spacing (`24.0`).
  static const double space24 = 24.0;

  /// Huge constant spacing (`32.0`).
  static const double space32 = 32.0;

  /// Massive constant spacing (`40.0`).
  static const double space40 = 40.0;

  /// Section constant spacing (`48.0`).
  static const double space48 = 48.0;

  /// Base spacing unit.
  final double unit;

  /// `2.0` on the default 4pt scale.
  double get xxs => unit * 0.5;

  /// `4.0` on the default 4pt scale.
  double get xs => unit;

  /// `8.0` on the default 4pt scale.
  double get sm => unit * 2;

  /// `12.0` on the default 4pt scale.
  double get md => unit * 3;

  /// `16.0` on the default 4pt scale.
  double get lg => unit * 4;

  /// `20.0` on the default 4pt scale.
  double get xl => unit * 5;

  /// `24.0` on the default 4pt scale.
  double get xxl => unit * 6;

  /// `32.0` on the default 4pt scale.
  double get huge => unit * 8;

  /// Default horizontal/vertical padding for cards.
  double get cardPadding => lg;

  /// Default outer padding for screens.
  double get screenPadding => xl;

  /// Default vertical gap between major sections.
  double get sectionSpacing => xxl;

  /// Default horizontal padding for buttons.
  double get buttonPaddingHorizontal => xxl;

  /// Default vertical padding for buttons.
  double get buttonPaddingVertical => md;

  /// Default `EdgeInsets` for cards.
  EdgeInsets get cardInsets => EdgeInsets.all(cardPadding);

  /// Default symmetric screen `EdgeInsets`.
  EdgeInsets get screenInsets =>
      EdgeInsets.symmetric(horizontal: screenPadding);

  /// Default `EdgeInsets` for buttons.
  EdgeInsets get buttonInsets => EdgeInsets.symmetric(
    horizontal: buttonPaddingHorizontal,
    vertical: buttonPaddingVertical,
  );

  // Common fixed layout sizes aligned across production apps.

  /// Extra-small icon size (`16.0`).
  static const double iconXs = 16.0;

  /// Small icon size (`20.0`).
  static const double iconSm = 20.0;

  /// Medium icon size (`24.0`).
  static const double iconMd = 24.0;

  /// Large icon size (`28.0`).
  static const double iconLg = 28.0;

  /// Extra-large icon size (`32.0`).
  static const double iconXl = 32.0;

  /// Small avatar diameter (`40.0`).
  static const double avatarSm = 40.0;

  /// Medium avatar diameter (`56.0`).
  static const double avatarMd = 56.0;

  /// Large avatar diameter (`72.0`).
  static const double avatarLg = 72.0;

  /// Small button height (`32.0`).
  static const double buttonHeightSm = 32.0;

  /// Medium button height (`40.0`).
  static const double buttonHeightMd = 40.0;

  /// Large button height (`48.0`).
  static const double buttonHeightLg = 48.0;

  /// Extra-large button height (`56.0`).
  static const double buttonHeightXl = 56.0;

  /// Standard text input height (`48.0`).
  static const double inputHeightMd = 48.0;

  /// Tall text input height (`56.0`).
  static const double inputHeightLg = 56.0;

  /// `SizedBox` vertical spacer (`4.0`).
  static const SizedBox vXs = SizedBox(height: 4.0);

  /// `SizedBox` vertical spacer (`8.0`).
  static const SizedBox vSm = SizedBox(height: 8.0);

  /// `SizedBox` vertical spacer (`12.0`).
  static const SizedBox vMd = SizedBox(height: 12.0);

  /// `SizedBox` vertical spacer (`16.0`).
  static const SizedBox vLg = SizedBox(height: 16.0);

  /// `SizedBox` vertical spacer (`20.0`).
  static const SizedBox vXl = SizedBox(height: 20.0);

  /// `SizedBox` vertical spacer (`24.0`).
  static const SizedBox vXxl = SizedBox(height: 24.0);

  /// `SizedBox` vertical spacer (`32.0`).
  static const SizedBox vHuge = SizedBox(height: 32.0);

  /// `SizedBox` horizontal spacer (`4.0`).
  static const SizedBox hXs = SizedBox(width: 4.0);

  /// `SizedBox` horizontal spacer (`8.0`).
  static const SizedBox hSm = SizedBox(width: 8.0);

  /// `SizedBox` horizontal spacer (`12.0`).
  static const SizedBox hMd = SizedBox(width: 12.0);

  /// `SizedBox` horizontal spacer (`16.0`).
  static const SizedBox hLg = SizedBox(width: 16.0);

  /// `SizedBox` horizontal spacer (`20.0`).
  static const SizedBox hXl = SizedBox(width: 20.0);

  /// `SizedBox` horizontal spacer (`24.0`).
  static const SizedBox hXxl = SizedBox(width: 24.0);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is StyleSpacing && unit == other.unit;

  @override
  int get hashCode => unit.hashCode;
}
