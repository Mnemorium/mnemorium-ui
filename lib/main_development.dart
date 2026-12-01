// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with the development entry
// point.
// ---------------------------------------------------------------------------
//
// WHERE: lib/main_development.dart
// RUN WITH: flutter run -t lib/main_development.dart
//
// WHAT BELONGS HERE
//   - `void main()` for the development flavor.
//   - Logging setup (e.g. `Logger.root.level = Level.ALL`).
//   - The `runApp(...)` call, choosing this flavor's dependency list:
//
//       runApp(MultiProvider(
//         providers: providersLocal,
//         child: const MnemoriumApp(), // lib/app.dart
//       ));
//
// WHY A SEPARATE FILE
//   - Each environment has its own entry point so the concrete implementations
//     (local/fake vs. HTTP, dev vs. staging hosts) are chosen at launch instead
//     of being branched on at runtime.
//   - This is one of the only places allowed to pick a `providers*` list.
