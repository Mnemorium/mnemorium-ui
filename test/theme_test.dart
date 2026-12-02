/// Tests for the Mnemorium design tokens and themes.
library;

import "package:flutter_test/flutter_test.dart";
import "package:material_ui/material_ui.dart";
import "package:ui/app.dart";
import "package:ui/ui/core/themes/themes.dart";

void main() {
  group("AppTheme tokens", () {
    test("light theme maps the Figma Theme/Light collection", () {
      final ThemeData theme = AppTheme.lightTheme;

      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.surface, AppColors.neutral50);
      expect(theme.colorScheme.onSurface, AppColors.neutral900);
      expect(theme.colorScheme.primary, AppColors.accent600);
      expect(theme.colorScheme.onPrimary, AppColors.neutral0);
      expect(theme.colorScheme.surfaceContainerLow, AppColors.neutral0);
      expect(theme.colorScheme.outline, AppColors.neutral300);
      expect(theme.scaffoldBackgroundColor, AppColors.neutral50);
    });

    test("dark theme maps the Figma Theme/Dark collection", () {
      final ThemeData theme = AppTheme.darkTheme;

      expect(theme.brightness, Brightness.dark);
      expect(theme.colorScheme.surface, AppColors.neutral950);
      expect(theme.colorScheme.onSurface, AppColors.neutral25);
      expect(theme.colorScheme.primary, AppColors.accent300);
      expect(theme.colorScheme.onPrimary, AppColors.neutral950);
      expect(theme.colorScheme.surfaceContainerLow, AppColors.neutral875);
      expect(theme.colorScheme.outline, AppColors.neutral700);
    });

    test("typography keeps Figma size, line height and tracking", () {
      final TextStyle display = AppTextStyles.textTheme.displayLarge!;
      expect(display.fontFamily, "Geist");
      expect(display.fontSize, 64);
      expect(display.height, closeTo(68 / 64, 1e-9));
      expect(display.letterSpacing, closeTo(-1.6, 1e-9));
      expect(display.fontWeight, FontWeight.w700);

      final TextStyle heading = AppTextStyles.textTheme.headlineMedium!;
      expect(heading.fontSize, 24);
      expect(heading.height, closeTo(32 / 24, 1e-9));
      expect(heading.letterSpacing, closeTo(-0.24, 1e-9));
      expect(heading.fontWeight, FontWeight.w600);

      final TextStyle caption = AppTextStyles.textTheme.labelSmall!;
      expect(caption.fontSize, 12);
      expect(caption.height, closeTo(16 / 12, 1e-9));

      // important: the Figma overline is +8% of an 11px font.
      expect(AppTextStyles.overline.letterSpacing, closeTo(0.88, 1e-9));
    });

    test("both themes register the custom extensions", () {
      for (final ThemeData theme in <ThemeData>[
        AppTheme.lightTheme,
        AppTheme.darkTheme,
      ]) {
        final AppGradients? gradients = theme.extension<AppGradients>();
        final AppSemanticColors? semantic = theme
            .extension<AppSemanticColors>();

        expect(gradients, isNotNull);
        expect(semantic, isNotNull);
        expect(gradients!.artwork, hasLength(5));
        expect(semantic!.chart, hasLength(5));
        expect(semantic.artwork, hasLength(5));
      }
    });

    test("theme extension lerp keeps the palettes", () {
      final AppSemanticColors lerped = AppSemanticColors.light.lerp(
        AppSemanticColors.dark,
        0.5,
      );

      expect(lerped.chart, hasLength(5));
      expect(lerped.artwork, hasLength(5));
      expect(lerped.success, isNot(AppSemanticColors.light.success));
    });
  });

  group("Dimens", () {
    testWidgets("resolves mobile, tablet and desktop metrics", (
      WidgetTester tester,
    ) async {
      Future<Dimens> dimensFor(double width) async {
        late Dimens result;
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(size: Size(width, 800)),
            child: Builder(
              builder: (BuildContext context) {
                result = Dimens.of(context);
                return const SizedBox.shrink();
              },
            ),
          ),
        );
        return result;
      }

      expect(await dimensFor(400), same(Dimens.mobile));
      expect(await dimensFor(800), same(Dimens.tablet));
      expect(await dimensFor(1200), same(Dimens.desktop));

      expect(Dimens.mobile.paddingScreenHorizontal, 20);
      expect(Dimens.desktop.paddingScreenHorizontal, 40);
    });
  });

  testWidgets("app renders the placeholder home on the dark theme", (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MnemoriumApp());
    await tester.pumpAndSettle();

    expect(find.text("Hello, world!"), findsOneWidget);

    final MaterialApp app = tester.widget<MaterialApp>(
      find.byType(MaterialApp),
    );
    expect(app.themeMode, ThemeMode.dark);
    expect(app.theme, AppTheme.lightTheme);
    expect(app.darkTheme, AppTheme.darkTheme);
  });
}
