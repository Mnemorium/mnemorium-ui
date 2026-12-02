/// Mnemorium elevation tokens (page `01 · Foundations`, effect styles).
///
/// Flutter has no global shadow theme, so these are plain constants to be
/// passed to `BoxDecoration(boxShadow: ...)`, `Container`, or `Material`.
library;

import "package:material_ui/material_ui.dart";

abstract final class AppShadows {
  /// Figma `Shadow/SM` — control and chip elevation.
  static const List<BoxShadow> sm = <BoxShadow>[
    BoxShadow(color: Color(0x0F000000), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0D000000), blurRadius: 3, offset: Offset(0, 1)),
  ];

  /// Figma `Shadow/MD` — cards and popovers.
  static const List<BoxShadow> md = <BoxShadow>[
    BoxShadow(color: Color(0x14000000), blurRadius: 10, offset: Offset(0, 4)),
    BoxShadow(color: Color(0x0F000000), blurRadius: 4, offset: Offset(0, 2)),
  ];

  /// Figma `Shadow/LG` — dialogs and floating panels.
  static const List<BoxShadow> lg = <BoxShadow>[
    BoxShadow(color: Color(0x1F000000), blurRadius: 28, offset: Offset(0, 12)),
    BoxShadow(color: Color(0x14000000), blurRadius: 10, offset: Offset(0, 4)),
  ];

  /// Figma `Shadow/XL` — full-screen overlays and sheets.
  static const List<BoxShadow> xl = <BoxShadow>[
    BoxShadow(color: Color(0x38000000), blurRadius: 64, offset: Offset(0, 28)),
    BoxShadow(color: Color(0x24000000), blurRadius: 24, offset: Offset(0, 10)),
  ];

  /// Figma `Glow/Accent` — accent highlight behind primary actions.
  static const List<BoxShadow> accentGlow = <BoxShadow>[
    BoxShadow(color: Color(0x617C63FF), blurRadius: 32, offset: Offset(0, 8)),
  ];
}
