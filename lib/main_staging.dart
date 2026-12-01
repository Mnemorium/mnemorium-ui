// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with the staging entry point.
// ---------------------------------------------------------------------------
//
// WHERE: lib/main_staging.dart
// RUN WITH: flutter run -t lib/main_staging.dart
//
// WHAT BELONGS HERE
//   - `void main()` for the staging flavor.
//   - Logging setup, if staging logs differently from development.
//   - The `runApp(...)` call, choosing this flavor's dependency list:
//
//       runApp(MultiProvider(
//         providers: providersRemote,
//         child: const MnemoriumApp(), // lib/app.dart
//       ));
//
// WHY A SEPARATE FILE
//   - Keeps the choice of backend (remote API host, auth implementation,
//     storage) out of feature code. Everything downstream only sees the
//     interfaces declared in config/dependencies.dart.
