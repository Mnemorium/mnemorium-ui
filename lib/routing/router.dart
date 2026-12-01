// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with the router factory.
// ---------------------------------------------------------------------------
//
// WHERE: lib/routing/router.dart
// LAYER: cross-cutting (navigation)
//
// WHAT BELONGS HERE
//   - A `GoRouter` factory, usually `GoRouter router(AuthRepository auth)`,
//     consumed by `MaterialApp.router` in `main.dart`.
//   - Router-level configuration:
//       * `initialLocation`
//       * `debugLogDiagnostics` in debug builds
//       * `refreshListenable` (e.g. the auth repository, so login/logout
//         re-evaluates redirects)
//       * `redirect` guards (send unauthenticated users to /login)
//       * `errorBuilder` for unknown routes
//   - The route tree: each `GoRoute` maps a path from `Routes` to a screen and
//     constructs that screen's view model from `context.read<...>()`.
//   - Nested routes (`routes: [...]`) for sub-pages such as `booking/:id`.
//
// WHAT DOES NOT BELONG HERE
//   - Business logic, data fetching, data mapping.
//   - Screen implementations or widget trees.
//   - Repository construction — read existing providers from `BuildContext`.
//   - Path strings inline; use the constants in `routing/routes.dart`.
//
// RULES
//   - View models are created here (or in a screen container) and passed down,
//     so screens stay testable and never construct dependencies themselves.
//   - Redirects must be pure and fast; they run on every navigation.
//   - Keep route paths flat and predictable; deep links depend on them.
