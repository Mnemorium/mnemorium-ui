# Overview

Folder structure for the Mnemorium Flutter app.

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
