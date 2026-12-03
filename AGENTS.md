# AGENTS.md

## What this repository is

- `mnemorium-ui` is the Flutter client for [Mnemorium](https://github.com/Mnemorium/mnemorium), a self-hosted media
  server designed for home use. The server, API and media library live in that other repository; only the client is
  here.
- The client targets **Android, Linux, Windows and Web**.
- The API models under `lib/data/generated_api/` are generated from the backend contract pinned in `backend/`; see
  [docs/development/ApiContract.md](docs/development/ApiContract.md). Do not edit them by hand.

## Development environment

- Shell tool calls automatically run inside this repository's devenv environment (`.opencode/plugins/devenv-shell.ts`
  activates and caches `devenv shell`). `flutter`, `devenv`, `ast-grep`, `ls_lint`, `yq` and the other task tools

## Commands

```sh
# Daily loop
flutter pub get
dart format $(git ls-files '*.dart')     # CI fails on unformatted files
flutter analyze --fatal-infos --fatal-warnings
flutter test                             # whole suite
flutter test test/theme_test.dart        # one file
flutter test test/theme_test.dart --plain-name 'app renders the placeholder home on the dark theme'
script/check_coverage.sh                 # tests + per-layer coverage gate

# Backend contract (docs/development/ApiContract.md)
script/sync_api_contract.sh sync --tag v0.40.8   # pin the released document + regenerate the models
script/sync_api_contract.sh check                # prove the committed models match the pin

# Run the app
flutter run -d chrome                    # Web
flutter run -d linux                     # Linux desktop
flutter run -d windows                   # Windows desktop (run on Windows)
flutter run -d <device-id>               # Android; list with `flutter devices`

# Release builds
flutter build web --release
flutter build apk --release
flutter build linux --release
flutter build windows --release

# Release artifacts (docs/development/Release.md)
fastforge workflow run -f .fastforge/workflows/linux.yml     # AppImage, DEB and RPM for the host
fastforge workflow run -f .fastforge/workflows/android.yml   # release APK
fastforge workflow run -f .fastforge/workflows/web.yml       # web zip; add --input tag=vX.Y.Z to push the image
script/checksums.sh "dist/$(script/version.sh get)"          # .sha256 beside every artifact
devenv tasks run build:linux                                 # the Linux formats the host can build
devenv tasks run build:android
devenv tasks run build:web
script/version.sh get|set|check                              # pubspec version helper used by the CD
```

Devenv task equivalents (used by pre-commit/CI):

```sh
devenv tasks run lint:flutter    # flutter analyze --fatal-infos --fatal-warnings
devenv tasks run lint:rules      # script/rule_enforcer.sh check
devenv tasks run lint:yaml
devenv tasks run lint:md
devenv tasks run lint:shell
devenv tasks run fmt:md
devenv tasks run test:coverage
devenv tasks run build:web
```

Pre-commit runs nixfmt, shellcheck/shfmt, dart format, ls-lint, markdownlint, prettier, yamllint, the rulebook checks,
betterleaks, semgrep on the changed Dart sources, GitHub workflows and Dockerfile, hadolint on the Dockerfile,
`flutter analyze`, `flutter test --coverage` and a release web build. Run the relevant checks before committing. PR
titles must use a conventional type: `feat`, `fix`, `refactor`, `perf`, `docs`, `test`, `build`, `ci` or `chore`.
