// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with the feature's screen.
// ---------------------------------------------------------------------------
//
// WHERE: lib/ui/feature_1/widgets/feature_1_screen.dart
// LAYER: UI (MVVM) — the single top-level view of this feature
//
// WHAT BELONGS HERE
//   - `Feature1Screen`, the root widget of the feature.
//   - Receives its `Feature1ViewModel` through the constructor. If it must
//     create and dispose the view model, add a sibling
//     `feature_1_screen_container.dart` that does so (as compass_app does for
//     the home screen) instead of constructing it inside `build`.
//   - `Scaffold`, app bar, body layout, and feature-local composition.
//   - `ListenableBuilder` (or `ListenableBuilder` + `AnimatedBuilder`) around
//     the view model and its commands to render loading / error / data states.
//   - `initState` / `didUpdateWidget` / `dispose` listener registration when
//     the screen reacts to a command result.
//   - Navigation through `go_router` (`context.go(Routes.x)`), never by
//     manipulating repositories.
//
// WHAT DOES NOT BELONG HERE
//   - Business logic, data fetching, API calls.
//   - State that outlives the screen (that belongs in a repository).
//   - Widgets reused by other features (move those to `ui/core/ui/`).
//   - Hard-coded colours, sizes or user-facing strings.
//
// RULES
//   - Widgets stay dumb: read from the view model, call commands, render.
//   - Handle every `Result` branch; show `ErrorIndicator` on failure and a
//     retry action wired to the command's `execute`.
//   - Use stable `Key`s for things tests need to find (e.g. buttons).
