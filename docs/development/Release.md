# Release

The client ships a GitHub release for each merge to `main` whose conventional commits call for one. semantic-release
derives the version from those commits, bumps `pubspec.yaml`, writes `CHANGELOG.md`, then tags and publishes the
release. The Linux packages (AppImage, DEB and RPM), the Windows installer, the universal Android APK and the web bundle
are built from that tag after the release is published and attached to it; the web job also builds a multi-arch image
and pushes it to Docker Hub. Every artifact is produced by a fastforge workflow under `.fastforge/workflows/`, and the
GitHub workflows under `.github/workflows/` are thin wrappers around them. This page covers the pipeline, the bootstrap,
the permissions and the recovery.

## Files

| Path                                         | Role                                                                              |
| -------------------------------------------- | --------------------------------------------------------------------------------- |
| `.github/workflows/cd.yml`                   | Runs semantic-release and publishes the tag and the release.                      |
| `.github/workflows/linux.yml`                | Supplies the tag and toolchain, then runs the Linux workflow.                     |
| `.github/workflows/windows.yml`              | Supplies the tag and toolchain, then runs the Windows workflow.                   |
| `.github/workflows/android.yml`              | Supplies the tag, SDK, Gradle and keystore, then runs the Android workflow.       |
| `.github/workflows/web.yml`                  | Supplies the tag, Flutter, fastforge, QEMU and Docker credentials, then runs web. |
| `.github/workflows/docker.yml`               | Lints and scans the runtime Dockerfile on pull requests.                          |
| `.fastforge/workflows/linux.yml`             | Packages the AppImage, DEB and RPM, checksums and uploads them.                   |
| `.fastforge/workflows/windows.yml`           | Stages the VC++ runtime, packages the installer, checksums and uploads it.        |
| `.fastforge/workflows/android.yml`           | Packages and analyses the APK, checksums and uploads it.                          |
| `.fastforge/workflows/web.yml`               | Packages the web zip, checksums it, pushes the image and uploads the zip.         |
| `.fastforge/packaging/linux/`                | Raw desktop entry, metainfo, DEB control and RPM spec.                            |
| `.fastforge/packaging/linux/shared/files/`   | The license installed by the AppImage, DEB and RPM.                               |
| `.fastforge/packaging/windows/exe/setup.iss` | The Inno Setup script: per-user install, shortcuts, license page.                 |
| `.fastforge/packaging/windows/exe/files/`    | The setup icon staged into the installer.                                         |
| `.fastforge/publishers/docker/Dockerfile`    | Runtime-only nginx image built from the packaged web zip.                         |
| `.fastforge/publishers/docker/nginx.conf`    | Cache policy, SPA fallback and `/healthz` for the web image.                      |
| `.fastforge/publishers/docker/publish.sh`    | fastforge `custom` publisher that builds and pushes the multi-arch image.         |
| `.releaserc.json`                            | The semantic-release plugins and the pubspec bump command.                        |
| `script/version.sh`                          | `get`, `set` and `check` the pubspec version; the CD and the workflows use it.    |
| `script/checksums.sh`                        | Writes a `sha256sum`-compatible `.sha256` beside every artifact.                  |
| `.fastforge/config.yaml`                     | fastforge's project metadata: app id, package name, icon, license, maintainer.    |
| `android/app/build.gradle.kts`               | Android application id and the release signing configuration.                     |
| `assets/branding/mnemorium.svg`              | The package icon, named `io.github.mnemorium.ui.svg` in the bundles.              |
| `windows/runner/resources/app_icon.ico`      | The application icon, compiled into `mnemorium-ui.exe`.                           |

## Triggers

`cd.yml` runs on every push to `main` and on `workflow_dispatch`. Releases are serialised with a `release` concurrency
group and `cancel-in-progress: false`, so two merges cannot race to bump the version.

`linux.yml`, `windows.yml`, `android.yml` and `web.yml` run on `release: published` and on `workflow_dispatch` with a
`tag` input. Each wrapper checks the tag against `pubspec.yaml`, installs its toolchain and then calls its fastforge
workflow with the event and the tag:

```sh
fastforge workflow run --no-version-check \
  --file .fastforge/workflows/linux.yml \
  --event release \
  --input tag=v0.1.0 \
  --input arch=amd64
```

`android.yml` also accepts a dispatch without a tag: it then builds the selected ref and keeps the APK as a workflow
artifact, which is how the rename and the signing are tested before a version is cut. **The release event only fires
when the release was created by an actor other than `GITHUB_TOKEN`**, so `cd.yml` runs semantic-release on a GitHub App
token. A release created by hand in the UI also fires it; a release created by another workflow's `GITHUB_TOKEN` does
not.

The release workflows must exist on `main` before the first release. GitHub loads a `release`-triggered workflow from
the default branch, not from the tag.

## Versioning

The release tag is authoritative. The CD writes `version: X.Y.Z+<run number>` to `pubspec.yaml`, where the run number
keeps Flutter's Android `versionCode` monotonic, then tags `vX.Y.Z`. The package workflows check out `refs/tags/vX.Y.Z`
and run `script/version.sh check vX.Y.Z`, which compares only the `X.Y.Z` part and fails when the tag was cut from a
commit that skipped the bump. `--build-number` only names the build; it never lands in the repository.

fastforge reads the same `pubspec.yaml`, so no workflow passes a version flag. Artifacts land in `dist/<version>/`,
where `<version>` is what `script/version.sh get` prints (`X.Y.Z+N`), and the artifact names use `{{build_name}}`
(`X.Y.Z`). Inside a workflow, the version is always read with `script/version.sh get`; the tag is only used for the
release upload and the image tag.

semantic-release starts at `1.0.0` when it finds no reachable tag, so the repository carries a seed tag `v0.0.1` and no
release for it:

1. Before merging the change that adds `cd.yml`, tag the current `main` HEAD: `git tag -a v0.0.1 -m "Release baseline"`
   and push the tag. Do not create a GitHub release for it.
2. Merge the change as `chore(ci): …`. The first CD run sees `v0.0.1` and the non-releasing commit, and cuts nothing.
3. The first `feat` or `fix` merged afterwards cuts `0.0.2` or `0.1.0` and triggers the package builds.

A `feat` merge before the seed tag exists would make semantic-release cut `1.0.0`; the seed is what keeps the series in
0.x. There is no v0.0.1 release and no v0.0.1 package.

## The release job

`cd.yml` mints an app token, checks out `main` with full history (blobless), installs Node, and runs pinned
semantic-release packages. The plugins are the backend's set minus Docker: commit analysis and notes on
`conventionalcommits`, `CHANGELOG.md`, the pubspec bump, a release commit with `[skip ci]`, and the GitHub release. The
release commit touches only `CHANGELOG.md` and `pubspec.yaml`. Docker is not part of semantic-release here: `web.yml`
builds the image from the tag and pushes it after the release is published.

Breaking changes (`feat!:`, `BREAKING CHANGE:`) still bump the major version, so describe them in the commit body.

## Artifact names

| Platform | Name                                    | Example                                   |
| -------- | --------------------------------------- | ----------------------------------------- |
| Linux    | `mnemorium-ui-X.Y.Z-linux-<arch>.<ext>` | `mnemorium-ui-0.1.0-linux-amd64.AppImage` |
| Windows  | `mnemorium-ui-X.Y.Z-windows-setup.exe`  | `mnemorium-ui-0.1.0-windows-setup.exe`    |
| Android  | `mnemorium-ui-X.Y.Z-android.apk`        | `mnemorium-ui-0.1.0-android.apk`          |
| Web      | `mnemorium-ui-X.Y.Z-web.zip`            | `mnemorium-ui-0.1.0-web.zip`              |

`script/checksums.sh` writes `<artifact>.sha256` beside every file in `dist/<version>/`, in `sha256sum -c` format. The
architecture token is `amd64` or `arm64` rather than `x86_64`/`aarch64`, so all three Linux formats agree with the DEB
naming.

## The Linux job

`.fastforge/workflows/linux.yml` builds the AppImage, DEB and RPM in one `fastforge package` invocation from a single
Flutter bundle. `linux.yml` runs it once per architecture:

| Arch    | Runner             | Flutter                                           |
| ------- | ------------------ | ------------------------------------------------- |
| `amd64` | `ubuntu-24.04`     | `subosito/flutter-action`, version `3.50.1`       |
| `arm64` | `ubuntu-24.04-arm` | a shallow `git clone` of `flutter/flutter@3.50.1` |

`flutter-action` reads `releases_linux.json`, which has no arm64 SDK entry, so arm64 clones the SDK and lets it
bootstrap the arm64 Dart SDK and engine artifacts. Both legs install the desktop dependencies (`libgtk-3-dev`, clang,
cmake, ninja), the packaging tools (`dpkg-dev`, `rpm`, `patchelf`) and the pinned `fastforge`/`appimagetool` releases,
verifying each SHA-256.

The workflow calls one fastforge command with the architecture as `--channel`, so the resulting names carry it:

```sh
fastforge package \
  --platform linux \
  --targets appimage,deb,rpm \
  --channel amd64 \
  --artifact-name 'mnemorium-ui-{{build_name}}-{{platform}}-{{channel}}.{{ext}}' \
  --no-version-check
```

The Linux metadata lives under `.fastforge/packaging/linux/` as raw files rendered with fastforge's packaging variables:
the shared desktop entry and AppStream metainfo, a Debian `control`, an RPM spec, and a `files/` overlay that installs
the MIT license. The DEB `control` keeps `Depends: ${shlibs:Depends}`, so `dpkg-shlibdeps` resolves the real system
libraries; fastforge makes that resolution mandatory, which means the DEB target only builds on a Debian-derived host
with `dpkg-dev` installed. The other two formats build anywhere.

fastforge stages the bundle under `/opt/mnemorium-ui` and installs `/usr/bin/mnemorium-ui` plus the desktop entry and
icons under `/usr/share` for the DEB and RPM; the AppImage keeps them at its root. The artifacts are uploaded with
`gh release upload --clobber` behind a `gh release view` guard, so a re-run replaces a partial or stale asset and a
manual run cannot publish into nothing.

**Compatibility floor.** The runners are Ubuntu 24.04, so the binary needs glibc 2.39: Ubuntu 24.04+, Debian 13+, and
Fedora 40+ or another RPM distribution with that glibc. Ubuntu 22.04 and Debian 12 are not supported. The AppImage
target also needs FUSE on the user's machine (standard on desktops); `--appimage-extract-and-run` is the fallback
without FUSE.

## The Windows job

`windows.yml` builds one x64 installer on `windows-2025`. The Windows Flutter SDK is x64 only, so an arm64 build needs a
`windows-11-arm` runner and `FLUTTER_HOST_ARCH=arm64`; that leg is not built yet.

The runner image provides Visual Studio 2022 with the C++ workload, Inno Setup 6, Flutter (`3.50.1`, through
`subosito/flutter-action`) and the pinned `fastforge` release, whose SHA-256 the wrapper verifies.
`.fastforge/workflows/windows.yml` then:

1. copies the Visual C++ runtime DLLs from the Visual Studio redistributable into
   `.fastforge/packaging/windows/shared/files/` and the repository `LICENSE` into
   `.fastforge/packaging/windows/exe/files/` for the length of the build;
2. runs `fastforge package --platform windows --targets exe`, which renders `setup.iss` and stages the overlays;
3. removes both copies afterwards, so neither is committed.

Bundling the DLLs lets the app start on a machine without the Visual C++ redistributable; staging the license keeps it
in one place, because Inno resolves `LicenseFile` against the rendered script's directory.

`.fastforge/packaging/windows/exe/setup.iss` is rendered with fastforge's packaging variables. The installer is
per-user: it installs under `%LOCALAPPDATA%\Programs\Mnemorium` without elevation, adds a Start-menu shortcut, offers a
desktop icon and shows the MIT license. `mnemorium-ui.exe` is named explicitly rather than through fastforge's
`EXECUTABLE_NAME`, which prefers the pubspec name (`ui.exe`) and would have to fall back to the bundle's only
executable.

**Unsigned for now.** The installer carries no Authenticode signature, so Windows SmartScreen warns on first run.
Signing with SignPath Foundation is tracked in [#4](https://github.com/Mnemorium/mnemorium-ui/issues/4); until it lands,
the installer is published like the Linux packages, with a checksum.

## The Android job

`android.yml` builds one **universal** APK on `ubuntu-24.04`: JDK 17, Android platform 36 with build-tools 36.0.0,
Flutter 3.50.1 and the Gradle cache. `.fastforge/workflows/android.yml` runs
`fastforge package --platform android --targets apk`, analyses the APK with `fastforge analyze`, writes the checksums
and uploads the result. Gradle signs the APK directly from `android/key.properties`; there is no second `apksigner`
pass, no build-tools 34.0.0 pin and no certificate cross-check any more.

The universal APK is deliberate: a split-per-ABI build adds `1000 * ABI` to every `versionCode`, so a user who installs
a split can never be offered a later universal build. One APK keeps a single `versionCode` — the pubspec build number,
which the CD sets to `GITHUB_RUN_NUMBER` — across GitHub and, later, Play. It carries the three Flutter ABIs and is
therefore larger than a split build.

**Signing.** The keystore is not in the repository. The workflow decodes `ANDROID_KEYSTORE_BASE64` into
`$RUNNER_TEMP/mnemorium-release.jks` and writes the gitignored `android/key.properties` from
`ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` and the same password as the key password (PKCS12 uses one). Without
`key.properties`, Gradle falls back to the debug key so `flutter run --release` still works locally; a missing secret
therefore means a debug-signed APK, which must never be published. The key is the app's identity: losing it means no
further updates, and leaking it means anyone can sign an update that users install. Keep offline copies beside the
password.

The NDK is Flutter's `flutter.ndkVersion`, `28.2.13676358`, and `minSdk` is Flutter's 24; `targetSdk` is 36.

**Testing without a release.** Run the workflow manually with an empty `tag`: it builds the dispatched ref and uploads
`mnemorium-ui-X.Y.Z-apk` as a workflow artifact. Nothing is published, so this is the way to check the rename, the icon
and the signing on a device.

## The Web job

`web.yml` builds the web bundle and the multi-arch image for one release. Unlike the other artifacts it produces two
things: the zip is attached to the release, and the image is pushed to Docker Hub.

The wrapper runs on `ubuntu-24.04` with QEMU and buildx, logs in to Docker Hub with the organization secrets
`DOCKER_HUB_LOGIN` and `DOCKER_HUB_TOKEN`, and installs Flutter and fastforge. `.fastforge/workflows/web.yml` then runs:

```sh
fastforge package --platform web --targets zip \
  --artifact-name 'mnemorium-ui-{{build_name}}-{{platform}}.{{ext}}' \
  --hook-pre 'cp LICENSE build/web/' \
  --flutter-build-args 'no-web-resources-cdn,web-content-hash,base-href=/'
```

The hook runs after `flutter build web` and before the zip is written, so `LICENSE` is inside the bundle and the image
can copy it from there. The publisher is a fastforge `custom` target:

```sh
fastforge publish --path "dist/<version>/*-web.zip" --targets custom \
  --publish-arg command=.fastforge/publishers/docker/publish.sh \
  --app-version "<version>"
```

`publish.sh` unzips the bundle into a temporary directory, copies `nginx.conf` beside it, and runs one
`docker buildx build --platform linux/amd64,linux/arm64 --push`, tagging `<version>` (the `+N` build metadata stripped)
and `latest`. The Dockerfile is passed with `-f` from outside the build context, so the context only carries the bundle
and `nginx.conf`. The wrapper then verifies the manifest: both tags resolve to the same digest and the manifest lists
exactly `amd64` and `arm64`.

| Property  | Value                                                                   |
| --------- | ----------------------------------------------------------------------- |
| Image     | `wpelletier/mnemorium-ui`                                               |
| Tags      | `X.Y.Z` and `latest`                                                    |
| Platforms | `linux/amd64`, `linux/arm64`                                            |
| Runtime   | `nginxinc/nginx-unprivileged:1.29-alpine`, uid 101, port 8080           |
| Base      | The zip fastforge built; the image runs no Flutter build and has no SDK |

`--no-web-resources-cdn` bundles CanvasKit and the fonts, so the app never calls `gstatic.com`; `--web-content-hash`
names the entrypoint and the files under `assets/` with a content hash. `.fastforge/publishers/docker/nginx.conf` sends
`index.html`, `flutter_bootstrap.js`, `flutter.js`, `flutter_service_worker.js`, `manifest.json`, `version.json` and
`precache_manifest.json` with `no-cache`, serves `assets/` and `main.dart.<hash>.js` as immutable, and gives the
unhashed `canvaskit/` files a one-day cache. `/healthz` is the container healthcheck.

The runtime is the unprivileged nginx image: it listens on 8080 as uid 101, so the container needs neither root nor a
capability, and the Dockerfile passes the hadolint and semgrep checks without suppressions. `docker.yml` runs both on
the Dockerfile for pull requests that touch `.fastforge/publishers/docker/`, and never builds or publishes the image.

There is no runtime server configuration yet: the image serves the bundle as built, and the API-client change owns how a
deployment points at its backend. Until then the image shows the same placeholder application as the desktop builds.

## Identity

The Linux packages are the first place the placeholder identity became visible, so `linux/` was renamed in the same
change:

| Setting                 | Value                            |
| ----------------------- | -------------------------------- |
| `APPLICATION_ID`        | `io.github.mnemorium.ui`         |
| `BINARY_NAME`           | `mnemorium-ui`                   |
| Desktop file            | `io.github.mnemorium.ui.desktop` |
| Window title            | `Mnemorium`                      |
| Android `applicationId` | `io.github.mnemorium.ui`         |
| Android `namespace`     | `io.github.mnemorium.ui`         |

The Android application id is permanent once published, and the signing key is frozen with it, so both were settled
before the first APK was attached to a release. The Dart package stays `ui`, so imports are unchanged, but
`.fastforge/config.yaml` sets `package_name: mnemorium-ui` so the DEB and RPM keep that name rather than the pubspec's.

The runner calls `g_set_prgname(APPLICATION_ID)`, so the window reports the same app id as the desktop entry; the raw
desktop file still sets `StartupWMClass=io.github.mnemorium.ui` explicitly, and GNOME, KDE and other docks match on it.
The AppImage keeps `io.github.mnemorium.ui.desktop` at its root; the DEB and RPM install it under
`/usr/share/applications`. The icon is a generated monogram placeholder; replace `assets/branding/mnemorium.svg` with
the brand asset when one exists.

The Windows runner uses the same binary name and window title, and `windows/runner/Runner.rc` carries `Mnemorium` as the
publisher and product name. The installer's `AppId` is the same `io.github.mnemorium.ui`. Both the application icon
(`windows/runner/resources/app_icon.ico`) and the setup icon (`.fastforge/packaging/windows/exe/files/setup.ico`) are
generated from the brand SVG and committed, so a build needs no image tooling:

```sh
magick -background none assets/branding/mnemorium.svg \
    -define icon:auto-resize=256,128,64,48,32,16 path/to/icon.ico
```

## Permissions

The release app is installed on this repository with **Contents: Read and write** (the only repository permission) and
the two secrets `APP_CLIENT_ID` and `APP_PRIVATE_KEY`. If a ruleset protects `main`, the app installation must be in the
bypass list: semantic-release pushes the release commit and tags directly. The app does not need Issues, Pull requests
or Workflows permissions; the release commit never touches a workflow file.

All four package workflows upload release assets, so all four use the job's `GITHUB_TOKEN` with
`permissions: contents: write`. They do not use the app. `web.yml` also logs in to Docker Hub with the organization
secrets `DOCKER_HUB_LOGIN` and `DOCKER_HUB_TOKEN`.

The Android job additionally reads the repository secrets `ANDROID_KEYSTORE_BASE64` and `ANDROID_KEYSTORE_PASSWORD`, and
the variable `ANDROID_KEY_ALIAS` (`mnemorium`). The alias is public: it is only an entry name in the keystore.

## Recovery

A failed CD run is safe to re-run: semantic-release picks the commits since the last tag, and the `[skip ci]` release
commit cannot loop. A tag may exist without a release if the failure happened after the tag step; delete the tag only if
the release does not exist, then re-run.

A failed Linux run leaves the release without one of its packages or with only one architecture. Re-run the wrapper for
the tag:

```sh
gh workflow run linux.yml --repo Mnemorium/mnemorium-ui -f tag=v0.1.0
```

To verify a download:

```sh
sha256sum -c mnemorium-ui-0.1.0-linux-amd64.AppImage.sha256
sha256sum -c mnemorium-ui-0.1.0-linux-amd64.deb.sha256
sha256sum -c mnemorium-ui-0.1.0-linux-amd64.rpm.sha256
```

A failed Windows run leaves the release without its installer. Re-run it the same way and check the download:

```sh
gh workflow run windows.yml --repo Mnemorium/mnemorium-ui -f tag=v0.1.0
sha256sum -c mnemorium-ui-0.1.0-windows-setup.exe.sha256
```

A failed Android run leaves the release without its APK. Re-run it the same way and check the download:

```sh
gh workflow run android.yml --repo Mnemorium/mnemorium-ui -f tag=v0.1.0
sha256sum -c mnemorium-ui-0.1.0-android.apk.sha256
```

A failed web run leaves the release without its zip, without its image, or with an incomplete manifest. Re-run it for
the tag:

```sh
gh workflow run web.yml --repo Mnemorium/mnemorium-ui -f tag=v0.1.0
docker buildx imagetools inspect wpelletier/mnemorium-ui:0.1.0
```

`imagetools inspect` lists the platforms in the published manifest. The zip and its checksum are on the release.

Every workflow calls `gh release view` before `gh release upload`, so a re-run fails loudly when the release is missing
instead of creating or editing anything. Concurrent first uploads to a fresh release can occasionally return a 422; the
`--clobber` re-run is the recovery.

If the release exists but the asset is missing, check that the release is published (not a draft) and that the release
was created by the app token; a release created with `GITHUB_TOKEN` never triggers the package workflows.

## Local builds

The dev shell provides fastforge, appimagetool, dpkg, rpm, patchelf and the Linux desktop dependencies. The workflows
are the entry point:

```sh
devenv tasks run build:linux
fastforge workflow run --no-version-check --file .fastforge/workflows/linux.yml --input arch=amd64
```

`build:linux` passes the host architecture and the formats the host can build. The DEB target needs `dpkg-shlibdeps`;
the task drops `deb` when that tool is missing and keeps `appimage,rpm`. To choose explicitly:

```sh
fastforge workflow run --no-version-check --file .fastforge/workflows/linux.yml \
  --input arch=amd64 --input targets=appimage,rpm
```

Each workflow writes `dist/<version>/` and `script/checksums.sh` writes the `.sha256` files; with no `tag` input the
release upload is skipped. The versions and digests in `devenv.nix` and `.github/workflows/linux.yml` are a single pin:
bump them together. fastforge packages a Flutter bundle built for the host architecture, so an arm64 package is built on
an arm64 host.

A local build links the GTK/glib closure from the development shell, which lives in the Nix store; the result is for a
smoke test on the build machine, not for distribution. The release assets are built on Ubuntu 24.04 against that
distro's GTK, and they are the only artifacts to publish.

The Windows workflow only runs on Windows, because its toolchain does not exist elsewhere:

```powershell
fastforge workflow run --no-version-check --file .fastforge/workflows/windows.yml
```

It needs `flutter`, `fastforge` and Inno Setup 6 on `PATH` (or in `INNO_SETUP_PATH`), plus Visual Studio with the C++
workload, which supplies both the compiler and the runtime DLLs. The `fastforge` version in `devenv.nix`, `linux.yml`
and `windows.yml` is one pin: bump all three together.

The Android workflow needs a JDK, `ANDROID_HOME` with platform 36, and a local `android/key.properties` pointing at the
release keystore (the file is gitignored):

```properties
storeFile=/absolute/path/to/mnemorium-release.jks
storePassword=…
keyAlias=mnemorium
keyPassword=…
```

```sh
fastforge workflow run --no-version-check --file .fastforge/workflows/android.yml
```

The web workflow builds the zip locally. It skips the Docker push because the `tag` input is empty:

```sh
fastforge workflow run --no-version-check --file .fastforge/workflows/web.yml
```

To build the image by hand, use the same publisher after packaging:

```sh
APP_VERSION="$(script/version.sh get)"
fastforge publish --path "dist/${APP_VERSION}"/*-web.zip --targets custom \
  --publish-arg command=.fastforge/publishers/docker/publish.sh \
  --app-version "${APP_VERSION}"
docker run --rm -p 8080:8080 wpelletier/mnemorium-ui:latest
```
