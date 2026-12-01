import 'package:flutter/material.dart';

import 'colors.dart';

/// Gradient tokens sampled from the Mnemorium screens.
///
/// The Figma file exposes these as paint styles on the screen frames rather
/// than as variables, so they live in a [ThemeExtension] instead of
/// [ColorScheme].
///
/// Gradient stops marked "canvas" (`#2B1B4E`, `#0B1F3A`, `#3A1E07`,
/// `#062B2A`, `#3A0E20`) are the exact values used by the landing/poster
/// artwork in the file.
@immutable
class AppGradients extends ThemeExtension<AppGradients> {
  const AppGradients({
    required this.hero,
    required this.scrim,
    required this.posterScrim,
    required this.posterScrimSoft,
    required this.brand,
    required this.avatar,
    required this.artwork,
  });

  /// Hero banner on Home — `#2B1B4E → #7C63FF`.
  final LinearGradient hero;

  /// Text-protection scrim over a hero banner.
  final LinearGradient scrim;

  /// Text-protection scrim over a wide 16:9 card.
  final LinearGradient posterScrim;

  /// Lighter scrim used on tall poster cards.
  final LinearGradient posterScrimSoft;

  /// Brand mark — `#7C63FF → #3DD9C0`.
  final LinearGradient brand;

  /// Avatar fallback — `#6A4FEB → #E0519F`.
  final LinearGradient avatar;

  /// Rotating poster palette; index by content id so a title keeps its
  /// colour between screens.
  final List<LinearGradient> artwork;

  /// Picks an artwork gradient, wrapping around the palette.
  LinearGradient artworkAt(int index) => artwork[index % artwork.length];

  static const light = _shared;
  static const dark = _shared;

  static const _shared = AppGradients(
    hero: LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xFF2B1B4E), AppColors.accent500],
    ),
    scrim: LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [Color(0xE005050A), Color(0x0005050A)],
    ),
    posterScrim: LinearGradient(
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
      colors: [Color(0xE605050A), Color(0x0005050A)],
    ),
    posterScrimSoft: LinearGradient(
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
      colors: [Color(0xCC05050A), Color(0x0005050A)],
    ),
    brand: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.accent500, AppColors.teal400],
    ),
    avatar: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.accent600, AppColors.pink500],
    ),
    artwork: [
      // Violet — Dune: Part Two
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF2B1B4E), AppColors.accent500],
      ),
      // Blue — S02E04 · The Long Goodbye
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF0B1F3A), AppColors.blue500],
      ),
      // Amber — Blade Runner 2049
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF3A1E07), AppColors.amber500],
      ),
      // Teal — The Batman
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF062B2A), AppColors.teal500],
      ),
      // Pink — Poor Things
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF3A0E20), AppColors.pink500],
      ),
    ],
  );

  @override
  AppGradients copyWith({
    LinearGradient? hero,
    LinearGradient? scrim,
    LinearGradient? posterScrim,
    LinearGradient? posterScrimSoft,
    LinearGradient? brand,
    LinearGradient? avatar,
    List<LinearGradient>? artwork,
  }) {
    return AppGradients(
      hero: hero ?? this.hero,
      scrim: scrim ?? this.scrim,
      posterScrim: posterScrim ?? this.posterScrim,
      posterScrimSoft: posterScrimSoft ?? this.posterScrimSoft,
      brand: brand ?? this.brand,
      avatar: avatar ?? this.avatar,
      artwork: artwork ?? this.artwork,
    );
  }

  @override
  AppGradients lerp(covariant ThemeExtension<AppGradients>? other, double t) {
    if (other is! AppGradients) {
      return this;
    }
    final length = artwork.length < other.artwork.length
        ? artwork.length
        : other.artwork.length;
    return AppGradients(
      hero: LinearGradient.lerp(hero, other.hero, t)!,
      scrim: LinearGradient.lerp(scrim, other.scrim, t)!,
      posterScrim: LinearGradient.lerp(posterScrim, other.posterScrim, t)!,
      posterScrimSoft: LinearGradient.lerp(
        posterScrimSoft,
        other.posterScrimSoft,
        t,
      )!,
      brand: LinearGradient.lerp(brand, other.brand, t)!,
      avatar: LinearGradient.lerp(avatar, other.avatar, t)!,
      artwork: List<LinearGradient>.generate(
        length,
        (index) =>
            LinearGradient.lerp(artwork[index], other.artwork[index], t)!,
        growable: false,
      ),
    );
  }
}
