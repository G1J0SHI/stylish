import 'package:material_ui/material_ui.dart';

/// App-agnostic semantic status colors delivered via [ThemeExtension].
///
/// Covers the common `success`, `warning`, `error`, and `info` color roles
/// (base, container, onColor, and onContainer) with proper `copyWith` and
/// `lerp` implementations.
@immutable
class SemanticColors extends ThemeExtension<SemanticColors> {
  /// Creates a [SemanticColors] extension.
  const new({
    required this.success,
    required this.successContainer,
    required this.onSuccess,
    required this.onSuccessContainer,
    required this.warning,
    required this.warningContainer,
    required this.onWarning,
    required this.onWarningContainer,
    required this.error,
    required this.errorContainer,
    required this.onError,
    required this.onErrorContainer,
    required this.info,
    required this.infoContainer,
    required this.onInfo,
    required this.onInfoContainer,
  });

  /// Default balanced palette for light themes.
  const new light()
    : success = const Color(0xFF16A34A),
      successContainer = const Color(0xFFE8F5E9),
      onSuccess = const Color(0xFFFFFFFF),
      onSuccessContainer = const Color(0xFF14532D),
      warning = const Color(0xFFD97706),
      warningContainer = const Color(0xFFFEF3C7),
      onWarning = const Color(0xFFFFFFFF),
      onWarningContainer = const Color(0xFF78350F),
      error = const Color(0xFFDC2626),
      errorContainer = const Color(0xFFFEE2E2),
      onError = const Color(0xFFFFFFFF),
      onErrorContainer = const Color(0xFF7F1D1D),
      info = const Color(0xFF0284C7),
      infoContainer = const Color(0xFFE0F2FE),
      onInfo = const Color(0xFFFFFFFF),
      onInfoContainer = const Color(0xFF0C4A6E);

  /// Default balanced palette for dark themes.
  const new dark()
    : success = const Color(0xFF4ADE80),
      successContainer = const Color(0xFF14532D),
      onSuccess = const Color(0xFF052E16),
      onSuccessContainer = const Color(0xFFBBF7D0),
      warning = const Color(0xFFFBBF24),
      warningContainer = const Color(0xFF78350F),
      onWarning = const Color(0xFF451A03),
      onWarningContainer = const Color(0xFFFEF3C7),
      error = const Color(0xFFF87171),
      errorContainer = const Color(0xFF7F1D1D),
      onError = const Color(0xFF450A0A),
      onErrorContainer = const Color(0xFFFECACA),
      info = const Color(0xFF38BDF8),
      infoContainer = const Color(0xFF0C4A6E),
      onInfo = const Color(0xFF082F49),
      onInfoContainer = const Color(0xFFBAE6FD);

  /// Positive/confirmed status color.
  final Color success;

  /// Soft surface tint for success banners, chips, or cards.
  final Color successContainer;

  /// Foreground color drawn on top of [success].
  final Color onSuccess;

  /// Foreground color drawn on top of [successContainer].
  final Color onSuccessContainer;

  /// Caution/pending status color.
  final Color warning;

  /// Soft surface tint for warning banners, chips, or cards.
  final Color warningContainer;

  /// Foreground color drawn on top of [warning].
  final Color onWarning;

  /// Foreground color drawn on top of [warningContainer].
  final Color onWarningContainer;

  /// Destructive/failure status color.
  final Color error;

  /// Soft surface tint for error banners, chips, or cards.
  final Color errorContainer;

  /// Foreground color drawn on top of [error].
  final Color onError;

  /// Foreground color drawn on top of [errorContainer].
  final Color onErrorContainer;

  /// Neutral informational status color.
  final Color info;

  /// Soft surface tint for info banners, chips, or cards.
  final Color infoContainer;

  /// Foreground color drawn on top of [info].
  final Color onInfo;

  /// Foreground color drawn on top of [infoContainer].
  final Color onInfoContainer;

  @override
  SemanticColors copyWith({
    Color? success,
    Color? successContainer,
    Color? onSuccess,
    Color? onSuccessContainer,
    Color? warning,
    Color? warningContainer,
    Color? onWarning,
    Color? onWarningContainer,
    Color? error,
    Color? errorContainer,
    Color? onError,
    Color? onErrorContainer,
    Color? info,
    Color? infoContainer,
    Color? onInfo,
    Color? onInfoContainer,
  }) {
    return SemanticColors(
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      onSuccess: onSuccess ?? this.onSuccess,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarning: onWarning ?? this.onWarning,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      error: error ?? this.error,
      errorContainer: errorContainer ?? this.errorContainer,
      onError: onError ?? this.onError,
      onErrorContainer: onErrorContainer ?? this.onErrorContainer,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
      onInfo: onInfo ?? this.onInfo,
      onInfoContainer: onInfoContainer ?? this.onInfoContainer,
    );
  }

  @override
  SemanticColors lerp(
    covariant ThemeExtension<SemanticColors>? other,
    double t,
  ) {
    if (other is! SemanticColors) {
      return this;
    }
    return SemanticColors(
      success: Color.lerp(success, other.success, t) ?? success,
      successContainer:
          Color.lerp(successContainer, other.successContainer, t) ??
          successContainer,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t) ?? onSuccess,
      onSuccessContainer:
          Color.lerp(onSuccessContainer, other.onSuccessContainer, t) ??
          onSuccessContainer,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      warningContainer:
          Color.lerp(warningContainer, other.warningContainer, t) ??
          warningContainer,
      onWarning: Color.lerp(onWarning, other.onWarning, t) ?? onWarning,
      onWarningContainer:
          Color.lerp(onWarningContainer, other.onWarningContainer, t) ??
          onWarningContainer,
      error: Color.lerp(error, other.error, t) ?? error,
      errorContainer:
          Color.lerp(errorContainer, other.errorContainer, t) ?? errorContainer,
      onError: Color.lerp(onError, other.onError, t) ?? onError,
      onErrorContainer:
          Color.lerp(onErrorContainer, other.onErrorContainer, t) ??
          onErrorContainer,
      info: Color.lerp(info, other.info, t) ?? info,
      infoContainer:
          Color.lerp(infoContainer, other.infoContainer, t) ?? infoContainer,
      onInfo: Color.lerp(onInfo, other.onInfo, t) ?? onInfo,
      onInfoContainer:
          Color.lerp(onInfoContainer, other.onInfoContainer, t) ??
          onInfoContainer,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SemanticColors &&
          success == other.success &&
          successContainer == other.successContainer &&
          onSuccess == other.onSuccess &&
          onSuccessContainer == other.onSuccessContainer &&
          warning == other.warning &&
          warningContainer == other.warningContainer &&
          onWarning == other.onWarning &&
          onWarningContainer == other.onWarningContainer &&
          error == other.error &&
          errorContainer == other.errorContainer &&
          onError == other.onError &&
          onErrorContainer == other.onErrorContainer &&
          info == other.info &&
          infoContainer == other.infoContainer &&
          onInfo == other.onInfo &&
          onInfoContainer == other.onInfoContainer;

  @override
  int get hashCode => Object.hash(
    success,
    successContainer,
    onSuccess,
    onSuccessContainer,
    warning,
    warningContainer,
    onWarning,
    onWarningContainer,
    error,
    errorContainer,
    onError,
    onErrorContainer,
    info,
    infoContainer,
    onInfo,
    onInfoContainer,
  );
}
