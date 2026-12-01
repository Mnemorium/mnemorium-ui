// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with the Command type.
// ---------------------------------------------------------------------------
//
// WHERE: lib/utils/command.dart
// LAYER: cross-cutting utility
//
// WHAT BELONGS HERE
//   - `Command0<T>` and `Command1<T, A>`: `ChangeNotifier`s that wrap an async
//     action returning `Future<Result<T>>`.
//   - State the UI can listen to:
//       * `bool get running`
//       * `bool get error`
//       * `bool get completed`
//       * `Result<T>? get result`
//       * `void clearResult()`
//   - A guard that prevents the action from running twice concurrently
//     (double taps, pull-to-refresh while loading).
//   - `execute()` / `execute(argument)` entry points.
//
// WHAT DOES NOT BELONG HERE
//   - Feature-specific actions — those live in the view model and are passed
//     into a `Command`.
//   - Widgets or `BuildContext`.
//   - Retry policy, logging of user-facing messages.
//
// WHY IT EXISTS
//   - It turns "call this async method" into a listenable object, so screens can
//     render loading/error/success declaratively and dispose listeners safely.
//
// RULES
//   - View models expose commands; screens `addListener`/`ListenableBuilder`
//     on them and call `clearResult()` once a result has been consumed.
//   - Only add a new utility here when a second feature needs it.
