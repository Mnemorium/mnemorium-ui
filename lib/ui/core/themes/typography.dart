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
library;

import "package:material_ui/material_ui.dart";

abstract final class AppTextStyles {
  static const String fontFamily = "Geist";

  /// Figma `Display/2XL` … `Caption`, mapped onto the Material slots.
  static const TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 64,
      height: 68 / 64,
      fontWeight: FontWeight.w700,
      letterSpacing: -1.6,
    ),
    displayMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 48,
      height: 52 / 48,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.96,
    ),
    displaySmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 36,
      height: 42 / 36,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.54,
    ),
    headlineLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 30,
      height: 38 / 30,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.36,
    ),
    headlineMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 24,
      height: 32 / 24,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.24,
    ),
    headlineSmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 20,
      height: 28 / 20,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.12,
    ),
    titleLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 18,
      height: 26 / 18,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.072,
    ),
    titleMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 15,
      height: 22 / 15,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.015,
    ),
    bodyLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16,
      height: 26 / 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
    ),
    bodyMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14,
      height: 22 / 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
    ),
    bodySmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 13,
      height: 20 / 13,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
    ),
    labelLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.014,
    ),
    labelMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0,
    ),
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
