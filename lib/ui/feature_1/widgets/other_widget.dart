// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with a feature-local widget.
// ---------------------------------------------------------------------------
//
// WHERE: lib/ui/feature_1/widgets/other_widget.dart
// LAYER: UI (MVVM) — private to feature_1
//
// WHAT BELONGS HERE
//   - Widgets that belong to this feature and only this feature: list rows,
//     headers, form sections, cards, empty states.
//   - Small presentational pieces extracted from the screen to keep
//     `feature_1_screen.dart` readable.
//   - One public widget per file, named after the widget
//     (`feature_1_list_item.dart`, `feature_1_header.dart`, ...).
//
// WHAT DOES NOT BELONG HERE
//   - Anything another feature also needs — promote it to `ui/core/ui/`.
//   - Repository/service/view-model construction.
//   - Business rules or data fetching.
//   - Its own `Scaffold`; only the screen owns one.
//
// RULES
//   - Receive everything through the constructor: data in, callbacks out.
//   - Prefer `const` constructors and `StatelessWidget` unless local UI state
//     is genuinely needed.
//   - Never import another feature's internals; share through
//     `ui/core/` or the domain layer instead.
