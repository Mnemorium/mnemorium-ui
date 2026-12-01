// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with a shared widget.
// ---------------------------------------------------------------------------
//
// WHERE: lib/ui/core/ui/shared_widget.dart
// LAYER: UI — shared design system
//
// WHAT BELONGS HERE
//   - Presentational widgets reused by TWO OR MORE features:
//       * `ErrorIndicator`
//       * `BackButton`, `HomeButton`
//       * `TagChip`, `SearchBar`, `CustomCheckbox`
//       * branded buttons, empty states, skeleton loaders
//   - Small, purely visual helpers that depend only on theme tokens.
//
// WHAT DOES NOT BELONG HERE
//   - Feature-specific widgets (keep those in `ui/<feature>/widgets/`).
//   - Business logic, repository/view-model imports, `context.read<T>()` of
//     domain dependencies.
//   - Navigation decisions beyond invoking a callback the caller supplied.
//
// RULES
//   - Take data and callbacks through the constructor; do not reach into
//     inherited state for feature data.
//   - Read styling from `Theme.of(context)` / `ui/core/themes/`, never
//     hard-coded colors.
//   - Move a widget here only once a second feature needs it — not in advance.
//   - Files contain ONE public widget; tiny private helpers may live beside it.
