import 'package:flutter/animation.dart';
import 'package:flutter/foundation.dart';

/// Standard animation duration tokens.
@immutable
class StyleDurations {
  /// Creates a [StyleDurations] token set.
  const new({
    this.micro = const Duration(milliseconds: 120),
    this.fast = const Duration(milliseconds: 150),
    this.quick = const Duration(milliseconds: 180),
    this.normal = const Duration(milliseconds: 220),
    this.medium = const Duration(milliseconds: 250),
    this.slow = const Duration(milliseconds: 360),
    this.theme = const Duration(milliseconds: 280),
  });

  /// Default duration tokens.
  static const StyleDurations standard = StyleDurations();

  /// Micro-feedback transitions (press, hover, tick).
  final Duration micro;

  /// Fast state transitions.
  final Duration fast;

  /// Quick chip/toggle transitions.
  final Duration quick;

  /// Standard UI transition duration.
  final Duration normal;

  /// Medium emphasis transitions (sheets, cards).
  final Duration medium;

  /// Slower expressive transitions.
  final Duration slow;

  /// Theme switch transition duration.
  final Duration theme;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StyleDurations &&
          micro == other.micro &&
          fast == other.fast &&
          quick == other.quick &&
          normal == other.normal &&
          medium == other.medium &&
          slow == other.slow &&
          theme == other.theme;

  @override
  int get hashCode =>
      Object.hash(micro, fast, quick, normal, medium, slow, theme);
}

/// Standard animation curve tokens.
@immutable
class StyleCurves {
  /// Creates a [StyleCurves] token set.
  const new({
    this.standard = Curves.easeOutCubic,
    this.enter = Curves.easeOut,
    this.exit = Curves.easeInCubic,
    this.ballistic = Curves.fastLinearToSlowEaseIn,
    this.decelerate = Curves.easeOutQuart,
    this.spring = Curves.easeOutBack,
    this.elastic = Curves.elasticOut,
  });

  /// Default curve tokens.
  static const StyleCurves standardSet = StyleCurves();

  /// Default smooth snap-out curve.
  final Curve standard;

  /// Curve for elements entering view.
  final Curve enter;

  /// Curve for elements leaving view.
  final Curve exit;

  /// High-initial-velocity deceleration curve.
  final Curve ballistic;

  /// Smooth long deceleration curve.
  final Curve decelerate;

  /// Subtle overshoot spring curve.
  final Curve spring;

  /// Elastic settle curve.
  final Curve elastic;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StyleCurves &&
          standard == other.standard &&
          enter == other.enter &&
          exit == other.exit &&
          ballistic == other.ballistic &&
          decelerate == other.decelerate &&
          spring == other.spring &&
          elastic == other.elastic;

  @override
  int get hashCode => Object.hash(
    standard,
    enter,
    exit,
    ballistic,
    decelerate,
    spring,
    elastic,
  );
}
