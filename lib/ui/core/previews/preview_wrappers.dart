// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Add preview-only wrappers here as features land.
// ---------------------------------------------------------------------------
//
// WHERE: lib/ui/core/previews/preview_wrappers.dart
// LAYER: UI — preview infrastructure (never imported by app code)
//
// WHAT BELONGS HERE
//   - Public top-level `Widget Function(Widget)` wrappers for the `wrapper:`
//     argument of `@MnemoriumPreview`.
//   - Dependency injection for screens: a preview has no `MultiProvider` from
//     `main_*.dart`, so a wrapper supplies fake repositories via
//     `package:provider`:
//
//       Widget feature1PreviewWrapper(Widget child) {
//         return MultiProvider(
//           providers: [
//             Provider<DestinationRepository>.value(
//               value: FakeDestinationRepository(),
//             ),
//           ],
//           child: child,
//         );
//       }
//
//   - Scaffolding a screen needs but the previewer does not provide, such as
//     `Localizations`, a `ScaffoldMessenger` or inherited app state.
//
// WHAT DOES NOT BELONG HERE
//   - Theming — that is `preview_theme.dart` (`PreviewThemeData`), not a
//     wrapper.
//   - App-wide providers or real repositories; previews must never hit a
//     network or disk.
//   - Widgets owned by a feature; keep feature-specific wrappers in
//     `lib/ui/<feature>/previews/` and only promote truly shared ones here.
//
// RULES
//   - Wrappers must be public top-level functions: annotation arguments cannot
//     reference private functions.
//   - Build a fresh fake graph per preview; never reuse mutable singletons.
//   - Fakes used by wrappers live in `lib/` (see `preview_fixtures.dart`), not
//     in `testing/`, because the previewer only indexes the package's lib.
