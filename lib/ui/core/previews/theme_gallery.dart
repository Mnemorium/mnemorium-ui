import 'package:flutter/material.dart';

import '../themes/themes.dart';
import 'preview_theme.dart';

// ---------------------------------------------------------------------------
// Foundations gallery
// ---------------------------------------------------------------------------
//
// Preview-only widget that renders every design token group so the theme can
// be inspected without running the app. Nothing in the app imports this file.
//
// Each group gets its own preview so the previewer grid stays readable and
// changes to one token layer can be reviewed in isolation.

@MnemoriumPreview(group: 'Foundations', name: 'Colours', size: Size(1240, 1020))
Widget coloursPreview() => const _ColoursGallery();

@MnemoriumPreview(
  group: 'Foundations',
  name: 'Typography',
  size: Size(900, 1320),
)
Widget typographyPreview() => const _TypographyGallery();

@MnemoriumPreview(
  group: 'Foundations',
  name: 'Gradients',
  size: Size(1240, 900),
)
Widget gradientsPreview() => const _GradientsGallery();

@MnemoriumPreview(group: 'Foundations', name: 'Shadows', size: Size(1000, 720))
Widget shadowsPreview() => const _ShadowsGallery();

@MnemoriumPreview(
  group: 'Foundations',
  name: 'Spacing, radii & sizes',
  size: Size(1000, 860),
)
Widget dimensPreview() => const _DimensGallery();

// ---------------------------------------------------------------------------
// Shared gallery chrome
// ---------------------------------------------------------------------------

Widget _page(
  BuildContext context,
  String title,
  List<Widget> children, {
  String? description,
}) {
  final text = context.text;
  final muted = context.semanticColors.mutedForeground;

  return Material(
    color: context.colors.surface,
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(Dimens.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: text.headlineMedium),
          if (description != null) ...[
            const SizedBox(height: Dimens.space2),
            Text(description, style: text.bodyMedium?.copyWith(color: muted)),
          ],
          const SizedBox(height: Dimens.space8),
          ...children,
        ],
      ),
    ),
  );
}

Widget _section(BuildContext context, String title, List<Widget> children) {
  return Padding(
    padding: const EdgeInsets.only(bottom: Dimens.space8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.text.titleLarge),
        const SizedBox(height: Dimens.space2),
        Divider(color: context.colors.outlineVariant, height: 1),
        const SizedBox(height: Dimens.space5),
        ...children,
      ],
    ),
  );
}

String _hex(Color color) =>
    '#${color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}';

// ---------------------------------------------------------------------------
// Colours
// ---------------------------------------------------------------------------

class _ColoursGallery extends StatelessWidget {
  const _ColoursGallery();

  @override
  Widget build(BuildContext context) {
    final scheme = context.colors;
    final semantic = context.semanticColors;

    final schemeSwatches = <(String, Color)>[
      ('primary', scheme.primary),
      ('onPrimary', scheme.onPrimary),
      ('primaryContainer', scheme.primaryContainer),
      ('onPrimaryContainer', scheme.onPrimaryContainer),
      ('secondary', scheme.secondary),
      ('onSecondary', scheme.onSecondary),
      ('secondaryContainer', scheme.secondaryContainer),
      ('onSecondaryContainer', scheme.onSecondaryContainer),
      ('tertiary', scheme.tertiary),
      ('onTertiary', scheme.onTertiary),
      ('error', scheme.error),
      ('onError', scheme.onError),
      ('errorContainer', scheme.errorContainer),
      ('onErrorContainer', scheme.onErrorContainer),
      ('surface', scheme.surface),
      ('onSurface', scheme.onSurface),
      ('surfaceContainerLowest', scheme.surfaceContainerLowest),
      ('surfaceContainerLow', scheme.surfaceContainerLow),
      ('surfaceContainer', scheme.surfaceContainer),
      ('surfaceContainerHigh', scheme.surfaceContainerHigh),
      ('surfaceContainerHighest', scheme.surfaceContainerHighest),
      ('onSurfaceVariant', scheme.onSurfaceVariant),
      ('outline', scheme.outline),
      ('outlineVariant', scheme.outlineVariant),
      ('inverseSurface', scheme.inverseSurface),
      ('onInverseSurface', scheme.onInverseSurface),
      ('inversePrimary', scheme.inversePrimary),
      ('shadow', scheme.shadow),
    ];

    final semanticSwatches = <(String, Color)>[
      ('muted', semantic.muted),
      ('mutedForeground', semantic.mutedForeground),
      ('borderStrong', semantic.borderStrong),
      ('input', semantic.input),
      ('ring', semantic.ring),
      ('overlay', semantic.overlay),
      ('success', semantic.success),
      ('onSuccess', semantic.onSuccess),
      ('successContainer', semantic.successContainer),
      ('onSuccessContainer', semantic.onSuccessContainer),
      ('warning', semantic.warning),
      ('onWarning', semantic.onWarning),
      ('warningContainer', semantic.warningContainer),
      ('onWarningContainer', semantic.onWarningContainer),
    ];

    return _page(
      context,
      'Colours',
      [
        _section(context, 'ColorScheme', [_swatches(context, schemeSwatches)]),
        _section(context, 'Semantic', [_swatches(context, semanticSwatches)]),
        _section(context, 'Chart', [
          _swatches(context, [
            for (var i = 0; i < semantic.chart.length; i++)
              ('chart-${i + 1}', semantic.chart[i]),
          ]),
        ]),
        _section(context, 'Artwork', [
          _swatches(context, [
            for (var i = 0; i < semantic.artwork.length; i++)
              ('artwork-${i + 1}', semantic.artwork[i]),
          ]),
        ]),
      ],
      description:
          'Figma Theme/Light and Theme/Dark collections, read through '
          'Theme.of(context). Toggle the previewer brightness to compare modes.',
    );
  }

  Widget _swatches(BuildContext context, List<(String, Color)> swatches) {
    return Wrap(
      spacing: Dimens.space5,
      runSpacing: Dimens.space5,
      children: [
        for (final (name, color) in swatches) _Swatch(name: name, color: color),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.name, required this.color});

  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final text = context.text;

    return SizedBox(
      width: 168,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 64,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(Dimens.radiusMd),
              border: Border.all(color: context.colors.outlineVariant),
            ),
          ),
          const SizedBox(height: Dimens.space2),
          Text(name, style: text.labelMedium),
          Text(
            _hex(color),
            style: text.labelSmall?.copyWith(
              color: context.semanticColors.mutedForeground,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Typography
// ---------------------------------------------------------------------------

class _TypographyGallery extends StatelessWidget {
  const _TypographyGallery();

  @override
  Widget build(BuildContext context) {
    final text = context.text;
    final muted = context.semanticColors.mutedForeground;

    final styles = <(String, TextStyle?)>[
      ('displayLarge · 64/68 · Bold', text.displayLarge),
      ('displayMedium · 48/52 · Bold', text.displayMedium),
      ('displaySmall · 36/42 · SemiBold', text.displaySmall),
      ('headlineLarge · 30/38 · SemiBold', text.headlineLarge),
      ('headlineMedium · 24/32 · SemiBold', text.headlineMedium),
      ('headlineSmall · 20/28 · Medium', text.headlineSmall),
      ('titleLarge · 18/26 · Medium', text.titleLarge),
      ('titleMedium · 15/22 · Medium', text.titleMedium),
      ('bodyLarge · 16/26 · Regular', text.bodyLarge),
      ('bodyMedium · 14/22 · Regular', text.bodyMedium),
      ('bodySmall · 13/20 · Regular', text.bodySmall),
      ('labelLarge · 14/20 · Medium', text.labelLarge),
      ('labelMedium · 12/16 · Medium', text.labelMedium),
      ('labelSmall · 12/16 · Regular', text.labelSmall),
      ('overline · 11/16 · SemiBold', context.overline),
    ];

    return _page(
      context,
      'Typography',
      [
        for (final (name, style) in styles)
          Padding(
            padding: const EdgeInsets.only(bottom: Dimens.space5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: text.labelSmall?.copyWith(color: muted)),
                const SizedBox(height: Dimens.space1),
                Text('Mnemorium — The quick brown fox 128', style: style),
              ],
            ),
          ),
      ],
      description:
          'Geist ramp from Figma 01 · Foundations, mapped onto Material '
          'text slots. Line heights are multipliers and tracking is in px.',
    );
  }
}

// ---------------------------------------------------------------------------
// Gradients
// ---------------------------------------------------------------------------

class _GradientsGallery extends StatelessWidget {
  const _GradientsGallery();

  @override
  Widget build(BuildContext context) {
    final gradients = context.gradients;

    return _page(
      context,
      'Gradients',
      [
        _section(context, 'Interface', [
          Wrap(
            spacing: Dimens.space5,
            runSpacing: Dimens.space5,
            children: [
              _GradientTile(name: 'hero', gradient: gradients.hero),
              _GradientTile(name: 'brand', gradient: gradients.brand),
              _GradientTile(name: 'avatar', gradient: gradients.avatar),
            ],
          ),
        ]),
        _section(context, 'Scrims', [
          Wrap(
            spacing: Dimens.space5,
            runSpacing: Dimens.space5,
            children: [
              _GradientTile(
                name: 'scrim',
                gradient: gradients.scrim,
                underlay: gradients.brand,
              ),
              _GradientTile(
                name: 'posterScrim',
                gradient: gradients.posterScrim,
                underlay: gradients.hero,
              ),
              _GradientTile(
                name: 'posterScrimSoft',
                gradient: gradients.posterScrimSoft,
                underlay: gradients.hero,
              ),
            ],
          ),
        ]),
        _section(context, 'Artwork palette', [
          Wrap(
            spacing: Dimens.space5,
            runSpacing: Dimens.space5,
            children: [
              for (var i = 0; i < gradients.artwork.length; i++)
                _GradientTile(
                  name: 'artwork-${i + 1}',
                  gradient: gradients.artwork[i],
                ),
            ],
          ),
        ]),
      ],
      description:
          'Paint styles sampled from the Figma screens. Scrims are shown over '
          'a hero/brand gradient so their alpha ramp is visible.',
    );
  }
}

class _GradientTile extends StatelessWidget {
  const _GradientTile({
    required this.name,
    required this.gradient,
    this.underlay,
  });

  final String name;
  final Gradient? gradient;
  final Gradient? underlay;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(Dimens.radiusLg);

    return SizedBox(
      width: 340,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              gradient: underlay,
              borderRadius: radius,
              border: Border.all(color: context.colors.outlineVariant),
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: radius,
              ),
            ),
          ),
          const SizedBox(height: Dimens.space2),
          Text(name, style: context.text.labelMedium),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shadows
// ---------------------------------------------------------------------------

class _ShadowsGallery extends StatelessWidget {
  const _ShadowsGallery();

  @override
  Widget build(BuildContext context) {
    return _page(
      context,
      'Shadows',
      [
        Wrap(
          spacing: Dimens.space8,
          runSpacing: Dimens.space8,
          children: const [
            _ShadowTile(name: 'Shadow/SM', shadows: AppShadows.sm),
            _ShadowTile(name: 'Shadow/MD', shadows: AppShadows.md),
            _ShadowTile(name: 'Shadow/LG', shadows: AppShadows.lg),
            _ShadowTile(name: 'Shadow/XL', shadows: AppShadows.xl),
            _ShadowTile(name: 'Glow/Accent', shadows: AppShadows.accentGlow),
          ],
        ),
      ],
      description:
          'Figma effect styles. Flutter has no global shadow theme, so widgets '
          'pass these lists to BoxDecoration or Material.',
    );
  }
}

class _ShadowTile extends StatelessWidget {
  const _ShadowTile({required this.name, required this.shadows});

  final String name;
  final List<BoxShadow> shadows;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 96,
            decoration: BoxDecoration(
              color: context.colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(Dimens.radiusLg),
              boxShadow: shadows,
            ),
          ),
          const SizedBox(height: Dimens.space5),
          Text(name, style: context.text.labelMedium),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Spacing, radii & sizes
// ---------------------------------------------------------------------------

class _DimensGallery extends StatelessWidget {
  const _DimensGallery();

  @override
  Widget build(BuildContext context) {
    const spaces = <double>[
      Dimens.space1,
      Dimens.space2,
      Dimens.space3,
      Dimens.space4,
      Dimens.space5,
      Dimens.space6,
      Dimens.space7,
      Dimens.space8,
      Dimens.space9,
      Dimens.space10,
      Dimens.space11,
      Dimens.space12,
      Dimens.space13,
      Dimens.space14,
    ];

    const radii = <double>[
      Dimens.radiusXs,
      Dimens.radiusSm,
      Dimens.radiusMd,
      Dimens.radiusLg,
      Dimens.radiusXl,
      Dimens.radius2xl,
      Dimens.radiusFull,
    ];

    const sizes = <(String, double)>[
      ('topbar', Dimens.topbar),
      ('row', Dimens.row),
      ('rowCompact', Dimens.rowCompact),
      ('controlSm', Dimens.controlSm),
      ('controlMd', Dimens.controlMd),
      ('controlLg', Dimens.controlLg),
      ('iconSm', Dimens.iconSm),
      ('iconMd', Dimens.iconMd),
      ('iconLg', Dimens.iconLg),
      ('avatar', Dimens.avatar),
      ('sidebar', Dimens.sidebar),
      ('sidebarCollapsed', Dimens.sidebarCollapsed),
    ];

    return _page(
      context,
      'Spacing, radii & sizes',
      [
        _section(context, 'Spacing (space/*)', [
          for (final value in spaces) _SpaceRow(value: value),
        ]),
        _section(context, 'Radii (radius/*)', [
          Wrap(
            spacing: Dimens.space5,
            runSpacing: Dimens.space5,
            children: [for (final radius in radii) _RadiusTile(radius: radius)],
          ),
        ]),
        _section(context, 'Sizes (size/*)', [
          Wrap(
            spacing: Dimens.space5,
            runSpacing: Dimens.space5,
            children: [
              for (final (name, value) in sizes)
                _SizeChip(name: name, value: value),
            ],
          ),
        ]),
      ],
      description:
          'Scale variables from Figma. Responsive screen padding and profile '
          'picture size come from Dimens.of(context).',
    );
  }
}

class _SpaceRow extends StatelessWidget {
  const _SpaceRow({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    final text = context.text;
    final muted = context.semanticColors.mutedForeground;

    return Padding(
      padding: const EdgeInsets.only(bottom: Dimens.space2),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            child: Text(
              value.toStringAsFixed(0),
              style: text.labelSmall?.copyWith(color: muted),
            ),
          ),
          Container(
            width: value,
            height: 12,
            decoration: BoxDecoration(
              color: context.colors.primary,
              borderRadius: BorderRadius.circular(Dimens.radiusXs),
            ),
          ),
        ],
      ),
    );
  }
}

class _RadiusTile extends StatelessWidget {
  const _RadiusTile({required this.radius});

  final double radius;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 88,
          height: 72,
          decoration: BoxDecoration(
            color: context.colors.secondaryContainer,
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        const SizedBox(height: Dimens.space2),
        Text(
          radius >= Dimens.radiusFull ? 'full' : radius.toStringAsFixed(0),
          style: context.text.labelSmall,
        ),
      ],
    );
  }
}

class _SizeChip extends StatelessWidget {
  const _SizeChip({required this.name, required this.value});

  final String name;
  final double value;

  @override
  Widget build(BuildContext context) {
    final text = context.text;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Dimens.space4,
        vertical: Dimens.space3,
      ),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(Dimens.radiusMd),
        border: Border.all(color: context.colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: text.labelMedium),
          Text(
            value.toStringAsFixed(0),
            style: text.labelSmall?.copyWith(
              color: context.semanticColors.mutedForeground,
            ),
          ),
        ],
      ),
    );
  }
}
