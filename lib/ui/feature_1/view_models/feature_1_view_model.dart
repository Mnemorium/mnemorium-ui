// ---------------------------------------------------------------------------
// PLACEHOLDER — no code yet. Replace this comment with the feature's view model.
// ---------------------------------------------------------------------------
//
// WHERE: lib/ui/feature_1/view_models/feature_1_view_model.dart
// LAYER: UI (MVVM) — one view model per feature
//
// WHAT BELONGS HERE
//   - `class Feature1ViewModel extends ChangeNotifier`.
//   - The screen's state as private fields with public getters:
//       `bool get isLoading`, `List<Item> get items`, `String? get error`.
//   - User actions exposed as `Command0` / `Command1`:
//
//       late final Command0 load = Command0(_load);
//       late final Command1<void, int> delete = Command1(_delete);
//
//   - Calls to repositories (and use cases, when they exist), with the result
//     handled via `switch (result) { case Ok(): ... case Error(): ... }`.
//   - `notifyListeners()` after state actually changes.
//
// WHAT DOES NOT BELONG HERE
//   - `BuildContext`, widgets, `Navigator`, `go_router`, `SnackBar`.
//   - Localization strings.
//   - Direct `ApiClient` / `SharedPreferences` / HTTP access.
//   - Constructing repositories — receive them through the constructor.
//
// RULES
//   - One view model per view, owned by that view (or its `*_screen_container`)
//     and disposed there.
//   - No widget imports at all: the `flutter/foundation.dart` import is enough.
//   - Must be unit-testable with fake repositories, without pumping widgets.
//   - Do not expose mutable collections; return unmodifiable copies.
