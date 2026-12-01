// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with the route constants.
// ---------------------------------------------------------------------------
//
// WHERE: lib/routing/routes.dart
// LAYER: cross-cutting (navigation)
//
// WHAT BELONGS HERE
//   - A single source of truth for every route path:
//
//       abstract final class Routes {
//         static const home = '/';
//         static const login = '/login';
//         static const search = '/$searchRelative';
//         static const searchRelative = 'search';
//         static String detail(int id) => '/detail/$id';
//       }
//
//   - Absolute constants for top-level destinations and relative constants for
//     nested routes.
//   - Small path builders for routes with parameters (`bookingWithId(int id)`).
//
// WHAT DOES NOT BELONG HERE
//   - `GoRoute` definitions (those are in `router.dart`).
//   - Widgets, view models, business logic.
//   - Raw string literals duplicated across the app.
//
// RULES
//   - No production code may hard-code a route string; import `Routes`.
//   - Paths are part of the public surface (deep links, tests, analytics) — treat
//     renames as breaking changes.
