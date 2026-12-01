import "package:material_ui/material_ui.dart";

/// Mnemorium type ramp.
///
/// Mirrors the Figma text styles on page `01 · Foundations` using the
/// **Geist** family (Regular, Medium, SemiBold, Bold).
///
/// Two conversions are applied on purpose:
///
/// * Figma line heights are absolute pixels, Flutter wants a multiplier of
///   the font size — hence `height: lineHeight / fontSize`.
/// * Figma letter spacing is a percentage of the font size, Flutter wants
///   logical pixels — hence `letterSpacing: percent / 100 * fontSize`.
///   Copying `-2.5` from Figma straight into `letterSpacing` would tighten
///   Display/2XL by 2.5px instead of 1.6px.
abstract final class AppTextStyles {
  static const String fontFamily = "Geist";

  /// Figma `Display/2XL` … `Caption`, mapped onto the Material slots.
  static const TextTheme textTheme = TextTheme(
    // Display/2XL — 64/68, Bold, -2.5%
    displayLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 64,
      height: 68 / 64,
      fontWeight: FontWeight.w700,
      letterSpacing: -1.6,
    ),
    // Display/XL — 48/52, Bold, -2%
    displayMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 48,
      height: 52 / 48,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.96,
    ),
    // Display/LG — 36/42, SemiBold, -1.5%
    displaySmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 36,
      height: 42 / 36,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.54,
    ),
    // Heading/H1 — 30/38, SemiBold, -1.2%
    headlineLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 30,
      height: 38 / 30,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.36,
    ),
    // Heading/H2 — 24/32, SemiBold, -1%
    headlineMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 24,
      height: 32 / 24,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.24,
    ),
    // Heading/H3 — 20/28, Medium, -0.6%
    headlineSmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 20,
      height: 28 / 20,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.12,
    ),
    // Heading/H4 — 18/26, Medium, -0.4%
    titleLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 18,
      height: 26 / 18,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.072,
    ),
    // Label/LG — 15/22, Medium, -0.1%
    titleMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 15,
      height: 22 / 15,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.015,
    ),
    // Body/LG — 16/26, Regular
    bodyLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16,
      height: 26 / 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
    ),
    // Body/MD — 14/22, Regular
    bodyMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14,
      height: 22 / 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
    ),
    // Body/SM — 13/20, Regular
    bodySmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 13,
      height: 20 / 13,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
    ),
    // Label/MD — 14/20, Medium, -0.1%
    labelLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.014,
    ),
    // Label/SM — 12/16, Medium
    labelMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0,
    ),
    // Caption — 12/16, Regular
    labelSmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
    ),
  );

  /// Figma `Overline` — 11/16, SemiBold, +8%, uppercase.
  ///
  /// Material has no `overline` slot, so this is applied explicitly.
  static const TextStyle overline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    height: 16 / 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.88,
  );
}
