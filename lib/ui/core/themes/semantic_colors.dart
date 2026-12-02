/// Mnemorium semantic colour tokens.
library;

import "package:material_ui/material_ui.dart";

import "package:ui/ui/core/themes/colors.dart";

/// Semantic tokens that Material's [ColorScheme] cannot express.
///
/// The Figma **Theme** collection has a few roles with no Material slot —
/// success, warning, `muted-foreground`, `border-strong`, `input`, `ring`,
/// `overlay` — plus the chart and artwork palettes. They travel with
/// [ThemeData] as a [ThemeExtension] so widgets can stay brightness-agnostic.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const new({
    required this.muted,
    required this.mutedForeground,
    required this.borderStrong,
    required this.input,
    required this.ring,
    required this.overlay,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.chart,
    required this.artwork,
  });

  /// Figma `muted` — secondary surface behind controls.
  final Color muted;

  /// Figma `muted-foreground` — secondary text and icons.
  final Color mutedForeground;

  /// Figma `border-strong` — emphasised outlines.
  final Color borderStrong;

  /// Figma `input` — default input outline.
  final Color input;

  /// Figma `ring` — focus ring.
  final Color ring;

  /// Figma `overlay` — scrim base colour; apply opacity at the call site.
  final Color overlay;

  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;

  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;

  /// Figma `chart-1…5`.
  final List<Color> chart;

  /// Figma `artwork-1…5` seed colours.
  final List<Color> artwork;

  static final AppSemanticColors light = AppSemanticColors(
    muted: AppColors.neutral100,
    mutedForeground: AppColors.neutral500,
    borderStrong: AppColors.neutral300,
    input: AppColors.neutral200,
    ring: AppColors.accent500,
    overlay: AppColors.neutral950,
    success: AppColors.teal600,
    onSuccess: AppColors.neutral0,
    successContainer: Color.alphaBlend(
      AppColors.teal500.withValues(alpha: 0.16),
      AppColors.neutral0,
    ),
    onSuccessContainer: AppColors.teal600,
    warning: AppColors.amber600,
    onWarning: AppColors.neutral950,
    warningContainer: Color.alphaBlend(
      AppColors.amber500.withValues(alpha: 0.18),
      AppColors.neutral0,
    ),
    onWarningContainer: AppColors.amber600,
    chart: AppColors.lightChart,
    artwork: AppColors.lightArtwork,
  );

  static final AppSemanticColors dark = AppSemanticColors(
    muted: AppColors.neutral800,
    mutedForeground: AppColors.neutral400,
    borderStrong: AppColors.neutral700,
    input: AppColors.neutral750,
    ring: AppColors.accent300,
    overlay: AppColors.neutral1000,
    success: AppColors.teal400,
    onSuccess: AppColors.neutral950,
    successContainer: Color.alphaBlend(
      AppColors.teal400.withValues(alpha: 0.18),
      AppColors.neutral950,
    ),
    onSuccessContainer: AppColors.teal300,
    warning: AppColors.amber400,
    onWarning: AppColors.neutral950,
    warningContainer: Color.alphaBlend(
      AppColors.amber400.withValues(alpha: 0.18),
      AppColors.neutral950,
    ),
    onWarningContainer: AppColors.amber400,
    chart: AppColors.darkChart,
    artwork: AppColors.darkArtwork,
  );

  @override
  AppSemanticColors copyWith({
    Color? muted,
    Color? mutedForeground,
    Color? borderStrong,
    Color? input,
    Color? ring,
    Color? overlay,
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
    List<Color>? chart,
    List<Color>? artwork,
  }) => AppSemanticColors(
    muted: muted ?? this.muted,
    mutedForeground: mutedForeground ?? this.mutedForeground,
    borderStrong: borderStrong ?? this.borderStrong,
    input: input ?? this.input,
    ring: ring ?? this.ring,
    overlay: overlay ?? this.overlay,
    success: success ?? this.success,
    onSuccess: onSuccess ?? this.onSuccess,
    successContainer: successContainer ?? this.successContainer,
    onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
    warning: warning ?? this.warning,
    onWarning: onWarning ?? this.onWarning,
    warningContainer: warningContainer ?? this.warningContainer,
    onWarningContainer: onWarningContainer ?? this.onWarningContainer,
    chart: chart ?? this.chart,
    artwork: artwork ?? this.artwork,
  );

  @override
  AppSemanticColors lerp(
    covariant ThemeExtension<AppSemanticColors>? other,
    double t,
  ) {
    if (other is! AppSemanticColors) {
      return this;
    }
    return AppSemanticColors(
      muted: Color.lerp(muted, other.muted, t)!,
      mutedForeground: Color.lerp(mutedForeground, other.mutedForeground, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      input: Color.lerp(input, other.input, t)!,
      ring: Color.lerp(ring, other.ring, t)!,
      overlay: Color.lerp(overlay, other.overlay, t)!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
      chart: _lerpColors(chart, other.chart, t),
      artwork: _lerpColors(artwork, other.artwork, t),
    );
  }

  static List<Color> _lerpColors(List<Color> a, List<Color> b, double t) {
    final int length = a.length < b.length ? a.length : b.length;
    return List<Color>.generate(
      length,
      (int index) => Color.lerp(a[index], b[index], t)!,
      growable: false,
    );
  }
}
