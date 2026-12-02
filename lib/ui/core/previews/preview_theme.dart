/// Theme wiring for the widget previews.
library;

import "package:flutter/widget_previews.dart";
import "package:material_ui/material_ui.dart";
import "package:ui/ui/core/themes/theme.dart";

/// Applies Mnemorium's Material themes to widget previews.
///
/// The previewer wraps every preview in its own `MaterialApp` built from plain
/// [ThemeData], which has none of Mnemorium's [ThemeExtension]s. Without this,
/// widgets that use `context.semanticColors`, `context.gradients` or the Geist
/// typography would either look wrong or throw on the force-unwrapped
/// extensions.
///
/// The previewer's light/dark toggle is exposed through
/// `MediaQuery.platformBrightnessOf`, so one implementation covers both modes.
final class MnemoriumPreviewThemeData extends PreviewThemeData {
  const new();

  @override
  Widget apply(BuildContext context, Widget child) {
    final bool isDark =
        MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    return Theme(
      data: isDark ? AppTheme.darkTheme : AppTheme.lightTheme,
      child: child,
    );
  }
}

/// Public callback used by [MnemoriumPreview].
///
/// Annotation arguments must reference public, static/top-level functions, so
/// this wrapper exists instead of a private helper.
PreviewThemeData mnemoriumPreviewTheme() => const MnemoriumPreviewThemeData();

/// Shortcut annotation: `@Preview` with Mnemorium theming baked in.
///
/// Use this instead of `@Preview` for every Mnemorium widget so previews get
/// the real colour scheme, Geist typography, gradients, shadows and semantic
/// colours without repeating `theme: mnemoriumPreviewTheme`.
final class MnemoriumPreview extends Preview {
  const new({
    super.group = "Mnemorium",
    super.name,
    super.size,
    super.textScaleFactor,
    super.wrapper,
    super.brightness,
    super.localizations,
  }) : super(theme: mnemoriumPreviewTheme);
}
