# Release

The client ships a GitHub release for each merge to `main` whose conventional commits call for one. semantic-release
derives the version from those commits, bumps `pubspec.yaml`, writes `CHANGELOG.md`, then tags and publishes the
release. The Linux packages (AppImage, DEB and RPM) are built from that tag after the release is published and attached
to it. This page covers the pipeline, the bootstrap, the permissions and the recovery.

## Files

| Path                                        | Role                                                                           |
| ------------------------------------------- | ------------------------------------------------------------------------------ |
| `.github/workflows/cd.yml`                  | Runs semantic-release and publishes the tag and the release.                   |
| `.github/workflows/linux.yml`               | Builds the Linux packages for a published release and attaches them.           |
| `.releaserc.json`                           | The semantic-release plugins and the pubspec bump command.                     |
| `script/version.sh`                         | `get`, `set` and `check` the pubspec version; the CD and `linux.yml` use it.   |
| `script/build_appimage.sh`                  | Packages, flattens, verifies and checksums one AppImage.                       |
| `script/build_deb.sh`                       | Packages, flattens, verifies and checksums one `.deb`.                         |
| `script/build_rpm.sh`                       | Packages, flattens, verifies and checksums one `.rpm`.                         |
| `.fastforge/config.yaml`                    | fastforge's project metadata: app id, display name, icon, license, maintainer. |
| `linux/packaging/appimage/make_config.yaml` | The AppImage desktop entry: categories, keywords, generic name.                |
| `linux/packaging/deb/make_config.yaml`      | The DEB control and desktop entry fields.                                      |
| `linux/packaging/rpm/make_config.yaml`      | The RPM spec and desktop entry fields.                                         |
| `assets/branding/mnemorium.svg`             | The package icon, named `io.github.mnemorium.ui.svg` in the bundles.           |

## Triggers

`cd.yml` runs on every push to `main` and on `workflow_dispatch`. Releases are serialised with a `release` concurrency
group and `cancel-in-progress: false`, so two merges cannot race to bump the version.

`linux.yml` runs on `release: published` and on `workflow_dispatch` with a `tag` input. **The release event only fires
when the release was created by an actor other than `GITHUB_TOKEN`**, so `cd.yml` runs semantic-release on a GitHub App
token. A release created by hand in the UI also fires it; a release created by another workflow's `GITHUB_TOKEN` does
not.

`linux.yml` must exist on `main` before the first release. GitHub loads a `release`-triggered workflow from the default
branch, not from the tag.

## Versioning

The release tag is authoritative. The CD writes `version: X.Y.Z+<run number>` to `pubspec.yaml`, where the run number
keeps Flutter's Android `versionCode` monotonic, then tags `vX.Y.Z`. `linux.yml` checks out `refs/tags/vX.Y.Z` and runs
`script/version.sh check vX.Y.Z`, which compares only the `X.Y.Z` part and fails when the tag was cut from a commit that
skipped the bump. `--build-number` only names the build; it never lands in the repository.

semantic-release starts at `1.0.0` when it finds no reachable tag, so the repository carries a seed tag `v0.0.1` and no
release for it:

1. Before merging the change that adds `cd.yml`, tag the current `main` HEAD: `git tag -a v0.0.1 -m "Release baseline"`
   and push the tag. Do not create a GitHub release for it.
2. Merge the change as `chore(ci): …`. The first CD run sees `v0.0.1` and the non-releasing commit, and cuts nothing.
3. The first `feat` or `fix` merged afterwards cuts `0.0.2` or `0.1.0` and triggers the Linux package builds.

A `feat` merge before the seed tag exists would make semantic-release cut `1.0.0`; the seed is what keeps the series in
0.x. There is no v0.0.1 release and no v0.0.1 package.

## The release job

`cd.yml` mints an app token, checks out `main` with full history (blobless), installs Node, and runs pinned
semantic-release packages. The plugins are the backend's set minus Docker: commit analysis and notes on
`conventionalcommits`, `CHANGELOG.md`, the pubspec bump, a release commit with `[skip ci]`, and the GitHub release. The
release commit touches only `CHANGELOG.md` and `pubspec.yaml`.

Breaking changes (`feat!:`, `BREAKING CHANGE:`) still bump the major version, so describe them in the commit body.

## The Linux job

One matrix leg per architecture, and each leg builds the same three formats:

| Arch      | Runner             | Flutter                                           |
| --------- | ------------------ | ------------------------------------------------- |
| `x86_64`  | `ubuntu-24.04`     | `subosito/flutter-action`, version `3.50.1`       |
| `aarch64` | `ubuntu-24.04-arm` | a shallow `git clone` of `flutter/flutter@3.50.1` |

`flutter-action` reads `releases_linux.json`, which has no arm64 SDK entry, so arm64 clones the SDK and lets it
bootstrap the arm64 Dart SDK and engine artifacts. Both legs install the desktop dependencies (`libgtk-3-dev`, clang,
cmake, ninja), the packaging tools (`dpkg-dev`, `rpm`, `patchelf`) and the pinned `fastforge`/`appimagetool` releases,
verifying each SHA-256.

Each script is standalone and runs `flutter pub get`, then `fastforge package --platform linux --targets <format>` with
the tag version as `build-name` and the pubspec build number as `build-number`:

| Script                     | Format   | Host tools                   | Artifact                                    |
| -------------------------- | -------- | ---------------------------- | ------------------------------------------- |
| `script/build_appimage.sh` | AppImage | `appimagetool`               | `mnemorium-ui-X.Y.Z-<arch>.AppImage`        |
| `script/build_deb.sh`      | DEB      | `dpkg-deb`, `dpkg-shlibdeps` | `mnemorium-ui_X.Y.Z_<deb arch>.deb`         |
| `script/build_rpm.sh`      | RPM      | `rpmbuild`, `patchelf`       | `mnemorium-ui-X.Y.Z-<build>.<rpm arch>.rpm` |

The package architecture comes from the host: `x86_64`/`aarch64` for the AppImage and RPM, `amd64`/`arm64` for the DEB.
fastforge stages the bundle under `/opt/mnemorium-ui` and installs `/usr/bin/mnemorium-ui` plus the desktop entry and
icons under `/usr/share` for the DEB and RPM; the AppImage keeps them at its root. Every script verifies what it built
(`dpkg-deb --contents`, `rpm -qlp`, or an AppImage extraction) and writes a `sha256sum`-compatible `.sha256` beside the
artifact.

The DEB `Version` and the RPM `Release` carry the pubspec build number (`X.Y.Z+<build>` and `<build>`); the DEB file
stem uses the base version. The DEB depends on `libgtk-3-0` by default and adds the libraries `dpkg-shlibdeps` resolves;
RPM takes its `Requires` from the binaries. All files are uploaded with `gh release upload --clobber`, so a re-run
replaces a partial or stale asset. The step fails if the release does not exist; a manual run cannot publish into
nothing.

**Compatibility floor.** The runners are Ubuntu 24.04, so the binary needs glibc 2.39: Ubuntu 24.04+, Debian 13+, and
Fedora 40+ or another RPM distribution with that glibc. Ubuntu 22.04 and Debian 12 are not supported. The AppImage
target also needs FUSE on the user's machine (standard on desktops); `--appimage-extract-and-run` is the fallback
without FUSE.

## Identity

The Linux packages are the first place the placeholder identity became visible, so `linux/` was renamed in the same
change:

| Setting          | Value                            |
| ---------------- | -------------------------------- |
| `APPLICATION_ID` | `io.github.mnemorium.ui`         |
| `BINARY_NAME`    | `mnemorium-ui`                   |
| Desktop file     | `io.github.mnemorium.ui.desktop` |
| Window title     | `Mnemorium`                      |

The Dart package stays `ui`, so imports are unchanged. The runner calls `g_set_prgname(APPLICATION_ID)`, so the window
reports the same app id as the desktop entry and docks match them without an extra `StartupWMClass` line. The AppImage
keeps `io.github.mnemorium.ui.desktop` at its root; the DEB and RPM install it under `/usr/share/applications`. The icon
is a generated monogram placeholder; replace `assets/branding/mnemorium.svg` with the brand asset when one exists.

## Permissions

The release app is installed on this repository with **Contents: Read and write** (the only repository permission) and
the two secrets `APP_CLIENT_ID` and `APP_PRIVATE_KEY`. If a ruleset protects `main`, the app installation must be in the
bypass list: semantic-release pushes the release commit and tags directly. The app does not need Issues, Pull requests
or Workflows permissions; the release commit never touches a workflow file.

`linux.yml` uses the job's `GITHUB_TOKEN` with `permissions: contents: write` to upload assets; it does not use the app.

## Recovery

A failed CD run is safe to re-run: semantic-release picks the commits since the last tag, and the `[skip ci]` release
commit cannot loop. A tag may exist without a release if the failure happened after the tag step; delete the tag only if
the release does not exist, then re-run.

A failed Linux run leaves the release without one of its packages or with only one architecture. Re-run it for the tag:

```sh
gh workflow run linux.yml --repo Mnemorium/mnemorium-ui -f tag=v0.1.0
```

To verify a download:

```sh
sha256sum -c mnemorium-ui-0.1.0-x86_64.AppImage.sha256
sha256sum -c mnemorium-ui_0.1.0_amd64.deb.sha256
sha256sum -c mnemorium-ui-0.1.0-1.x86_64.rpm.sha256
```

If the release exists but the asset is missing, check that the release is published (not a draft) and that the release
was created by the app token; a release created with `GITHUB_TOKEN` never triggers `linux.yml`.

## Local builds

The dev shell provides fastforge, appimagetool, dpkg, rpm, patchelf and the Linux desktop dependencies:

```sh
devenv tasks run build:appimage
devenv tasks run build:deb
devenv tasks run build:rpm
script/build_appimage.sh --version 0.1.0 --output dist
script/build_deb.sh --version 0.1.0 --output dist
script/build_rpm.sh --version 0.1.0 --output dist
```

Each script needs `fastforge` and `flutter` on `PATH`, plus its format's tools: `appimagetool` for the AppImage,
`dpkg-deb` for the DEB, and `rpmbuild` with `patchelf` for the RPM. The versions and digests in `devenv.nix` and
`.github/workflows/linux.yml` are a single pin: bump them together. `fastforge` packages a Flutter bundle built for the
host architecture, so an arm64 package is built on an arm64 host.

A local build links the GTK/glib closure from the development shell, which lives in the Nix store; the result is for a
smoke test on the build machine, not for distribution. The release assets are built on Ubuntu 24.04 against that
distro's GTK, and they are the only artifacts to publish.
