import "package:material_ui/material_ui.dart";

/// Mnemorium color tokens.
///
/// Extracted from the Figma file `itxrHqIolKjJGBU7TzVVXn`
/// (`mnemorium-ui`) → page `01 · Foundations`.
///
/// The Figma file keeps two layers, and so does this file:
///
/// * The primitives mirror the Figma **Primitives** variable collection
///   (`n/`, `a/`, `t/`, `m/`, `r/`, `b/`, `p/`).
/// * [lightColorScheme] / [darkColorScheme] mirror the Figma **Theme**
///   collection, which aliases those primitives for the `Light` and `Dark`
///   modes.
///
/// Widgets should read `Theme.of(context).colorScheme` or the theme
/// extensions. Reach for the primitives only when extending the palette.
abstract final class AppColors {
  // ── Neutrals (Figma `n/*`) ─────────────────────────────────────────────
  static const Color neutral0 = Color(0xFFFFFFFF); // n/0
  static const Color neutral25 = Color(0xFFFBFBFD); // n/25
  static const Color neutral50 = Color(0xFFF6F6F9); // n/50
  static const Color neutral100 = Color(0xFFEFEFF3); // n/100
  static const Color neutral150 = Color(0xFFE7E7EE); // n/150
  static const Color neutral200 = Color(0xFFDDDDE6); // n/200
  static const Color neutral300 = Color(0xFFC6C6D2); // n/300
  static const Color neutral400 = Color(0xFFA2A2B2); // n/400
  static const Color neutral500 = Color(0xFF7A7A8C); // n/500
  static const Color neutral600 = Color(0xFF52525F); // n/600
  static const Color neutral700 = Color(0xFF3B3B45); // n/700
  static const Color neutral750 = Color(0xFF2C2C34); // n/750
  static const Color neutral800 = Color(0xFF1F1F25); // n/800
  static const Color neutral850 = Color(0xFF17171C); // n/850
  static const Color neutral875 = Color(0xFF131317); // n/875
  static const Color neutral900 = Color(0xFF0E0E12); // n/900
  static const Color neutral950 = Color(0xFF08080A); // n/950
  static const Color neutral1000 = Color(0xFF000000); // n/1000

  // ── Accent violet (Figma `a/*`) ────────────────────────────────────────
  static const Color accent50 = Color(0xFFF2F0FF); // a/50
  static const Color accent100 = Color(0xFFE5E0FF); // a/100
  static const Color accent200 = Color(0xFFCCC2FF); // a/200
  static const Color accent300 = Color(0xFFB0A2FF); // a/300
  static const Color accent400 = Color(0xFF9480FF); // a/400
  static const Color accent500 = Color(0xFF7C63FF); // a/500
  static const Color accent600 = Color(0xFF6A4FEB); // a/600
  static const Color accent700 = Color(0xFF5636C9); // a/700
  static const Color accent800 = Color(0xFF40279B); // a/800

  // ── Teal / success (Figma `t/*`) ───────────────────────────────────────
  static const Color teal300 = Color(0xFF7BE8D8); // t/300
  static const Color teal400 = Color(0xFF3DD9C0); // t/400
  static const Color teal500 = Color(0xFF14B8A6); // t/500
  static const Color teal600 = Color(0xFF0E9384); // t/600

  // ── Amber / warning (Figma `m/*`) ──────────────────────────────────────
  static const Color amber300 = Color(0xFFFFD79A); // m/300
  static const Color amber400 = Color(0xFFFFC55C); // m/400
  static const Color amber500 = Color(0xFFF5A524); // m/500
  static const Color amber600 = Color(0xFFD9860F); // m/600

  // ── Red / destructive (Figma `r/*`) ────────────────────────────────────
  static const Color red300 = Color(0xFFFF9B9B); // r/300
  static const Color red400 = Color(0xFFFF6B6B); // r/400
  static const Color red500 = Color(0xFFE5484D); // r/500
  static const Color red600 = Color(0xFFCC3A3F); // r/600

  // ── Blue (Figma `b/*`) ─────────────────────────────────────────────────
  static const Color blue400 = Color(0xFF6FA8FF); // b/400
  static const Color blue500 = Color(0xFF3E8BFF); // b/500
  static const Color blue600 = Color(0xFF2563EB); // b/600

  // ── Pink (Figma `p/*`) ─────────────────────────────────────────────────
  static const Color pink300 = Color(0xFFF5A3D0); // p/300
  static const Color pink500 = Color(0xFFE0519F); // p/500

  /// Chart palette for data visualisation (Figma `chart-1…5`).
  static const List<Color> lightChart = <Color>[
    accent600,
    teal500,
    amber500,
    blue500,
    pink500,
  ];

  /// Chart palette for data visualisation in dark mode.
  static const List<Color> darkChart = <Color>[
    accent300,
    teal400,
    amber300,
    blue400,
    pink300,
  ];

  /// Artwork seed colours (Figma `artwork-1…5`), used to derive poster
  /// gradients and placeholder art.
  static const List<Color> lightArtwork = <Color>[
    accent700,
    teal600,
    amber600,
    neutral700,
    pink500,
  ];

  /// Artwork seed colours for dark mode.
  static const List<Color> darkArtwork = <Color>[
    accent600,
    teal500,
    amber500,
    neutral700,
    red500,
  ];

  /// Figma `Theme/Light`.
  ///
  /// Built explicitly instead of with `ColorScheme.fromSeed` so every
  /// design token survives untouched.
  static final ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: accent600,
    onPrimary: neutral0,
    primaryContainer: accent100,
    onPrimaryContainer: accent800,
    secondary: neutral100,
    onSecondary: neutral800,
    secondaryContainer: accent50,
    onSecondaryContainer: accent700,
    tertiary: teal500,
    onTertiary: neutral0,
    tertiaryContainer: teal300,
    onTertiaryContainer: teal600,
    error: red500,
    onError: neutral0,
    errorContainer: Color.alphaBlend(red500.withValues(alpha: 0.14), neutral0),
    onErrorContainer: red600,
    surface: neutral50,
    onSurface: neutral900,
    surfaceDim: neutral100,
    surfaceBright: neutral0,
    surfaceContainerLowest: neutral0,
    surfaceContainerLow: neutral0,
    surfaceContainer: neutral50,
    surfaceContainerHigh: neutral100,
    surfaceContainerHighest: neutral150,
    onSurfaceVariant: neutral500,
    outline: neutral300,
    outlineVariant: neutral150,
    shadow: neutral1000,
    scrim: neutral950,
    inverseSurface: neutral850,
    onInverseSurface: neutral50,
    inversePrimary: accent300,
    surfaceTint: accent600,
  );

  /// Figma `Theme/Dark`.
  static final ColorScheme darkColorScheme = const ColorScheme(
    brightness: Brightness.dark,
    primary: accent300,
    onPrimary: neutral950,
    primaryContainer: accent800,
    onPrimaryContainer: accent100,
    secondary: neutral750,
    onSecondary: neutral50,
    secondaryContainer: neutral750,
    onSecondaryContainer: accent200,
    tertiary: teal400,
    onTertiary: neutral950,
    tertiaryContainer: teal600,
    onTertiaryContainer: teal300,
    error: red400,
    onError: neutral950,
    errorContainer: red600,
    onErrorContainer: red300,
    surface: neutral950,
    onSurface: neutral25,
    surfaceDim: neutral950,
    surfaceBright: neutral800,
    surfaceContainerLowest: neutral950,
    surfaceContainerLow: neutral875,
    surfaceContainer: neutral850,
    surfaceContainerHigh: neutral800,
    surfaceContainerHighest: neutral750,
    onSurfaceVariant: neutral400,
    outline: neutral700,
    outlineVariant: neutral800,
    shadow: neutral1000,
    scrim: neutral1000,
    inverseSurface: neutral50,
    onInverseSurface: neutral900,
    inversePrimary: accent600,
    surfaceTint: accent300,
  );
}
