import 'package:flutter/material.dart';

/// Mnemorium dimensions and responsive layout tokens.
///
/// Mirrors the Figma **Scale** variable collection
/// (`space/*`, `radius/*`, `size/*`) plus a small responsive layer that
/// follows the Compass sample's `Dimens.of(context)` pattern.
abstract final class Dimens {
  const Dimens();

  // ── Spacing (Figma `space/*`) ──────────────────────────────────────────
  static const double space0 = 0;
  static const double space1 = 2;
  static const double space2 = 4;
  static const double space3 = 8;
  static const double space4 = 12;
  static const double space5 = 16;
  static const double space6 = 20;
  static const double space7 = 24;
  static const double space8 = 32;
  static const double space9 = 40;
  static const double space10 = 48;
  static const double space11 = 64;
  static const double space12 = 80;
  static const double space13 = 96;
  static const double space14 = 128;

  /// Vertical rhythm used when stacking sections.
  static const double sectionGap = space9;

  // ── Radius (Figma `radius/*`) ──────────────────────────────────────────
  static const double radiusXs = 4;
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radius2xl = 28;
  static const double radiusFull = 999;

  // ── Fixed sizes (Figma `size/*`) ───────────────────────────────────────
  static const double sidebar = 264;
  static const double sidebarCollapsed = 80;
  static const double topbar = 72;
  static const double row = 56;
  static const double rowCompact = 44;
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 24;
  static const double avatar = 36;
  static const double controlSm = 32;
  static const double controlMd = 40;
  static const double controlLg = 48;

  // ── Breakpoints ────────────────────────────────────────────────────────
  static const double compactBreakpoint = 600;
  static const double expandedBreakpoint = 1024;

  // ── Responsive layer ───────────────────────────────────────────────────
  static const double paddingHorizontal = 20;
  static const double paddingVertical = 24;

  /// Horizontal padding between screen content and the screen edge.
  double get paddingScreenHorizontal;

  /// Vertical padding at the top and bottom of a screen.
  double get paddingScreenVertical;

  /// Size of the profile picture on the profile screen.
  double get profilePictureSize;

  static const Dimens mobile = _DimensMobile();
  static const Dimens tablet = _DimensTablet();
  static const Dimens desktop = _DimensDesktop();

  EdgeInsets get edgeInsetsScreenHorizontal =>
      EdgeInsets.symmetric(horizontal: paddingScreenHorizontal);

  EdgeInsets get edgeInsetsScreenSymmetric => EdgeInsets.symmetric(
    horizontal: paddingScreenHorizontal,
    vertical: paddingScreenVertical,
  );

  /// Picks the layout metrics for the current screen width.
  factory Dimens.of(BuildContext context) =>
      switch (MediaQuery.sizeOf(context).width) {
        < 600 => mobile,
        < 1024 => tablet,
        _ => desktop,
      };
}

/// Compact phones.
final class _DimensMobile extends Dimens {
  @override
  final double paddingScreenHorizontal = Dimens.paddingHorizontal;

  @override
  final double paddingScreenVertical = Dimens.paddingVertical;

  @override
  final double profilePictureSize = 64.0;

  const _DimensMobile();
}

/// Tablets and small windows.
final class _DimensTablet extends Dimens {
  @override
  final double paddingScreenHorizontal = 32.0;

  @override
  final double paddingScreenVertical = 32.0;

  @override
  final double profilePictureSize = 96.0;

  const _DimensTablet();
}

/// Desktop and web.
final class _DimensDesktop extends Dimens {
  @override
  final double paddingScreenHorizontal = 40.0;

  @override
  final double paddingScreenVertical = 48.0;

  @override
  final double profilePictureSize = 128.0;

  const _DimensDesktop();
}
