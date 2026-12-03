# Mnemorium UI — architecture scaffold

Folder structure for the Mnemorium Flutter app, following the [Flutter app architecture case study][case-study]
([MVVM][mvvm] + repository/service layers, dependency injection with `package:provider`, navigation with `go_router`).

Most files under `lib/`, `test/` and `testing/` are **placeholders**: they contain only comments describing what belongs
there. Replace each comment with real code as the feature is built.

Already real code (do not treat as placeholders):

- `lib/main.dart` — entry point (`runApp(const MnemoriumApp())`).
- `lib/app.dart` — root widget (`MnemoriumApp`, `MaterialApp` + themes).
- `lib/ui/core/themes/` — the complete design system (colours, dimens, typography, gradients, shadows, semantic colours,
  themes).
- `lib/config/assets.dart` — typed asset path constants.
- `lib/data/model/api/` — models generated from the pinned backend contract (do not edit by hand).

`lib/main_development.dart` and `lib/main_staging.dart` are stubs that show the eventual flavor wiring;
`lib/ui/feature_1/` is the example feature. Rename `feature_1` to your real feature (`auth`, `profile`, `search`, ...)
and keep exactly one view model and one view per feature.

[case-study]: https://docs.flutter.dev/app-architecture/case-study
[mvvm]: https://docs.flutter.dev/app-architecture/case-study/ui-layer

## Tree

```text
lib/
├── main.dart                     # entry point, keep real
├── app.dart                      # MnemoriumApp (MaterialApp), keep real
├── main_development.dart         # `flutter run -t lib/main_development.dart` (stub)
├── main_staging.dart             # `flutter run -t lib/main_staging.dart` (stub)
│
├── config/
│   ├── assets.dart               # typed asset path constants
│   └── dependencies.dart         # composition root: providersLocal / providersRemote
│
├── domain/                       # business types, framework-free
│   ├── models/
│   │   └── model_name.dart
│   ├── repositories/             # repository CONTRACTS (abstract)
│   │   └── repository_name.dart
│   └── use_cases/                # OPTIONAL — add only when logic is shared; see https://docs.flutter.dev/app-architecture/guide#optional-domain-layer
│       └── use_case_class.dart
│
├── data/                         # organised by TYPE (shared across features)
│   ├── model/
│   │   └── api/                  # generated from backend/openapi.json
│   ├── repositories/             # implementations of the domain contracts
│   │   └── repository_class.dart
│   └── services/
│       └── service_class.dart    # one wrapper per external system
│
├── ui/                           # organised by FEATURE
│   ├── core/                     # shared design system
│   │   ├── previews/             # Widget Previewer infrastructure (lib-only)
│   │   │   ├── preview_theme.dart    # @MnemoriumPreview + PreviewThemeData
│   │   │   ├── preview_wrappers.dart # provider-injecting wrappers
│   │   │   ├── preview_fixtures.dart # sample data for previews
│   │   │   └── theme_gallery.dart    # foundations gallery previews
│   │   ├── themes/               # keep real (tokens + ThemeData)
│   │   │   └── themes.dart
│   │   └── ui/
│   │       └── shared_widget.dart
│   └── feature_1/
│       ├── view_models/
│       │   └── feature_1_view_model.dart
│       └── widgets/
│           ├── feature_1_view.dart
│           └── other_widget.dart
│
├── routing/
│   ├── router.dart               # GoRouter factory + redirects
│   └── routes.dart               # Routes path constants
│
└── utils/
    ├── result.dart               # Result<T> / Ok / Error
    └── command.dart              # Command0 / Command1 (async UI actions)

test/                             # mirrors lib/
├── data/
├── domain/
├── ui/
└── utils/

testing/                          # mocks/utilities shared by tests
├── fakes/
└── models/
```

## Layer rules

Dependencies point **inwards only**:

```text
ui (views, view models, routing)
        ↓
domain (models, repository contracts, optional use cases)
        ↑
data (repositories, services, DTOs)   →   utils (Result, Command)
```

- `ui` may import `domain` (models **and repository contracts**), `routing`, `utils` and `config`. It must never import
  `data/services`, concrete repositories or DTOs.
- `domain` imports only `domain` and `utils`. No Flutter, no I/O, **no `data/`** — which is why repository contracts
  live in `domain/repositories/`.
- `data` imports `domain` and `utils`, and implements the contracts from `domain/repositories/`. No widgets, no
  `BuildContext`.
- `utils` and `config` are dependency-free wiring helpers. `config/assets.dart` is the only place asset paths may be
  written.

Error handling crosses every boundary as `Future<Result<T>>`; raw exceptions stay inside the data layer.

## Rules of thumb

1. **One view + one view model per feature.** The view model owns UI state and exposes `Command`s; the view only renders
   and calls them.
2. **`data/` is organised by type, `ui/` by feature.** Repositories and services are shared; views and view models are
   not.
3. **Contracts in `domain`, implementations in `data`.** Register `RepositoryRemote as RepositoryContract` in
   `config/dependencies.dart` and read the contract everywhere else.
4. **Entry points pick the environment.** Only `main_development.dart` / `main_staging.dart` choose `providersLocal` /
   `providersRemote`.
5. **Nothing is constructed twice.** Widgets never `new` a repository, service or use case; they read it from
   `BuildContext` or receive it via constructor.
6. **`ui/core/` only grows when a second feature needs something.** Do not pre-emptively generalise.
7. **No raw strings for routes or assets.** Use `Routes` and `Assets`. An asset constant and its `flutter: assets:`
   entry in `pubspec.yaml` are added in the same change.

## Widget previews

Previews use Flutter's Widget Previewer (`@Preview` from `package:flutter/widget_previews.dart`) and the project
shorthand `@MnemoriumPreview` from `ui/core/previews/preview_theme.dart`. Run them with:

```sh
flutter widget-preview start
```

`@MnemoriumPreview` applies `AppTheme.lightTheme` / `AppTheme.darkTheme`, so previews get Geist typography and the
`AppSemanticColors` / `AppGradients` extensions. Plain `@Preview` would render with Flutter's default `ThemeData` and
any force-unwrapped extension would throw.

Placement rules:

- **Presentational widgets:** previews at the bottom of the widget's own file. This keeps "filter previews by selected
  file" useful.
- **Views:** a sibling `lib/ui/<feature>/previews/<feature>_view_preview.dart`. Views need fake repositories and
  provider setup, which should not leak into the view file.
- **Reusable preview helpers:** only in `ui/core/previews/`.
- **Never preview:** view models, `data/`, `domain/`, `routing/`, `utils/`, or `main_*.dart` entry points.

Conventions:

```dart
@MnemoriumPreview(
  group: 'Feature 1',
  name: 'Feature 1 view — populated',
  size: Size(390, 844), // phone-sized for views
)
Widget feature1ViewPreview() => Feature1View(viewModel: ...);
```

- One preview per **visual state** (`loading`, `error`, `empty`, populated), not per constructor argument combination.
- `group` is the feature or `Foundations` / `Core`; `name` is `<widget> — <state>`.
- Previews must be public top-level functions or public static methods, and `wrapper` / `theme` callbacks must be public
  top-level functions.
- Fixtures for previews live under `lib/` (`preview_fixtures.dart`), because the previewer only indexes the package's
  `lib/`. Do not import `testing/` from a preview.
- The previewer runs on Flutter Web: avoid `dart:io`, `dart:ffi` and native plugins in previewed widgets.
- `.widget_preview/` is generated, gitignored cache; do not edit it by hand.

## Adding a feature (checklist)

1. `lib/ui/<feature>/view_models/<feature>_view_model.dart` — extends `ChangeNotifier`, takes repository contracts via
   constructor, exposes commands.
2. `lib/ui/<feature>/widgets/<feature>_view.dart` — receives the view model, handles loading/error/data, navigates via
   `Routes`.
3. `lib/ui/<feature>/widgets/` — feature-local widgets only, each with a `@MnemoriumPreview` per visual state at the
   bottom of its file.
4. `lib/ui/<feature>/previews/` — view previews that inject fake repositories with a wrapper from
   `ui/core/previews/preview_wrappers.dart`.
5. Any new repository starts as a contract in `lib/domain/repositories/<name>_repository.dart`; its implementation goes
   in `lib/data/repositories/` and is registered in `lib/config/dependencies.dart` under **both** environment lists.
6. New paths go in `lib/routing/routes.dart`; new `GoRoute`s in `lib/routing/router.dart`.
7. New assets go under `assets/`, get a constant in `lib/config/assets.dart` and a matching `flutter: assets:` entry in
   `pubspec.yaml`.
8. Tests mirror the path: `test/ui/<feature>/...`, `test/domain/...`, with reusable fakes in `testing/fakes/`. Previews
   are not tests; keep both.

## Specifications (OpenSpec)

Behaviour is planned and specified with [OpenSpec][openspec] before it is implemented. `openspec/specs/` holds the
current specification, grouped by functional area; `openspec/changes/` holds in-flight changes and
`openspec/changes/archive/` their history. Project-wide constraints and the requirement/scenario identifier rules live
in `openspec/config.yaml`.

Install the CLI once per devenv state:

```sh
devenv tasks run setup:openspec
```

Then use the `openspec` CLI or the workflows in `.agents/skills/` (`/openspec-propose`, `/openspec-apply-change`,
`/openspec-verify-change`, `/openspec-archive-change`, …) to create, apply, verify and archive a change. A change starts
with a proposal and a delta spec, never with code.

[openspec]: https://github.com/Fission-AI/OpenSpec

## Dependencies

`pubspec.yaml` already depends on:

- `provider` — dependency injection / composition root.
- `go_router` — declarative routing.

`freezed`, `json_serializable` and `go_router_builder` are added when the first model, payload or typed route needs
them.

## Optional additions

These are present in the Compass sample but intentionally left out of this minimal tree:

- `lib/ui/core/localization/` — `AppLocalization` delegate and message lookup.
- `lib/utils/image_error_listener.dart`, `lib/utils/date_format_*.dart` — small shared helpers, added only when a second
  feature needs them.
