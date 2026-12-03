# Release

The client ships a GitHub release for each merge to `main` whose conventional commits call for one. semantic-release
derives the version from those commits, bumps `pubspec.yaml`, writes `CHANGELOG.md`, then tags and publishes the
release. The Linux packages (AppImage, DEB and RPM), the Windows installer and the universal Android APK are built from
that tag after the release is published and attached to it; the web client is packaged as a multi-arch image and pushed
to Docker Hub instead. F-Droid builds its own signed copy from the same tag through a metadata recipe. This page covers
the pipeline, the bootstrap, the permissions and the recovery.

## Files

| Path                                         | Role                                                                              |
| -------------------------------------------- | --------------------------------------------------------------------------------- |
| `.github/workflows/cd.yml`                   | Runs semantic-release and publishes the tag and the release.                      |
| `.github/workflows/linux.yml`                | Builds the Linux packages for a published release and attaches them.              |
| `.github/workflows/windows.yml`              | Builds the Windows installer for a published release and attaches it.             |
| `.github/workflows/android.yml`              | Builds the Android APK for a published release and attaches it.                   |
| `.github/workflows/web.yml`                  | Builds and pushes the multi-arch web image for a published release.               |
| `.github/workflows/docker.yml`               | Lints the Dockerfile on pull requests.                                            |
| `Dockerfile`                                 | Builds the web bundle and serves it from nginx; self-contained.                   |
| `.dockerignore`                              | Limits the image context to the sources `flutter build web` reads.                |
| `docker/nginx.conf`                          | Cache policy, SPA fallback and `/healthz` for the web image.                      |
| `.releaserc.json`                            | The semantic-release plugins and the pubspec bump command.                        |
| `script/version.sh`                          | `get`, `set` and `check` the pubspec version; the CD and the package jobs use it. |
| `script/build_appimage.sh`                   | Packages, flattens, verifies and checksums one AppImage.                          |
| `script/build_deb.sh`                        | Packages, flattens, verifies and checksums one `.deb`.                            |
| `script/build_rpm.sh`                        | Packages, flattens, verifies and checksums one `.rpm`.                            |
| `script/build_windows.ps1`                   | Packages, flattens, verifies and checksums the Windows installer.                 |
| `script/build_android.sh`                    | Builds, signs, flattens, verifies and checksums the Android APK.                  |
| `script/release_notes.sh`                    | Writes the F-Droid changelog for the version the CD is cutting.                   |
| `script/fdroid_recipe.sh`                    | Generates the F-Droid metadata for a release tag.                                 |
| `fastlane/metadata/android/en-US/`           | Listing text, icon and per-version changelogs (F-Droid; later Play).              |
| `android/app/build.gradle.kts`               | Android application id and the release signing configuration.                     |
| `.fastforge/config.yaml`                     | fastforge's project metadata: app id, display name, icon, license, maintainer.    |
| `.fastforge/packaging/windows/exe/setup.iss` | The Inno Setup script: per-user install, shortcuts, license page.                 |
| `.fastforge/packaging/windows/exe/files/`    | The setup icon staged into the installer.                                         |
| `linux/packaging/appimage/make_config.yaml`  | The AppImage desktop entry: categories, keywords, generic name.                   |
| `linux/packaging/deb/make_config.yaml`       | The DEB control and desktop entry fields.                                         |
| `linux/packaging/rpm/make_config.yaml`       | The RPM spec and desktop entry fields.                                            |
| `assets/branding/mnemorium.svg`              | The package icon, named `io.github.mnemorium.ui.svg` in the bundles.              |
| `windows/runner/resources/app_icon.ico`      | The application icon, compiled into `mnemorium-ui.exe`.                           |

## Triggers

`cd.yml` runs on every push to `main` and on `workflow_dispatch`. Releases are serialised with a `release` concurrency
group and `cancel-in-progress: false`, so two merges cannot race to bump the version.

`linux.yml`, `windows.yml`, `android.yml` and `web.yml` run on `release: published` and on `workflow_dispatch` with a
`tag` input. `web.yml` requires the tag and pushes the image to Docker Hub; it attaches no release asset. `android.yml`
also accepts a dispatch without a tag: it then builds the selected ref and keeps the APK as a workflow artifact, which
is how the rename and the signing are tested before a version is cut. **The release event only fires when the release
was created by an actor other than `GITHUB_TOKEN`**, so `cd.yml` runs semantic-release on a GitHub App token. A release
created by hand in the UI also fires it; a release created by another workflow's `GITHUB_TOKEN` does not.

The release workflows must exist on `main` before the first release. GitHub loads a `release`-triggered workflow from
the default branch, not from the tag.

## Versioning

The release tag is authoritative. The CD writes `version: X.Y.Z+<run number>` to `pubspec.yaml`, where the run number
keeps Flutter's Android `versionCode` monotonic, then tags `vX.Y.Z`. The package workflows check out `refs/tags/vX.Y.Z`
and run `script/version.sh check vX.Y.Z`, which compares only the `X.Y.Z` part and fails when the tag was cut from a
commit that skipped the bump. `--build-number` only names the build; it never lands in the repository.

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

## The Windows job

`windows.yml` builds one x64 installer on `windows-2025`. The Windows Flutter SDK is x64 only, so an arm64 build needs a
`windows-11-arm` runner and `FLUTTER_HOST_ARCH=arm64`; that leg is not built yet.

The runner image provides Visual Studio 2022 with the C++ workload and Inno Setup 6, so the job installs only the
Flutter SDK (`3.50.1`, through `subosito/flutter-action`) and the pinned `fastforge` release, verifying its SHA-256.
`script/build_windows.ps1` runs `flutter pub get`; copies the Visual C++ runtime DLLs from the Visual Studio
redistributable into `.fastforge/packaging/windows/shared/files/` and the repository `LICENSE` into
`.fastforge/packaging/windows/exe/files/` for the length of the build; runs
`fastforge package --platform windows --targets exe` with the tag version as `build-name` and the pubspec build number
as `build-number`; and flattens the result to `dist/mnemorium-ui-X.Y.Z-windows-x64-setup.exe`. It removes both copies
afterwards, so neither is committed. Bundling the DLLs lets the app start on a machine without the Visual C++
redistributable; staging the license keeps it in one place.

`.fastforge/packaging/windows/exe/setup.iss` is rendered with fastforge's packaging variables. The installer is
per-user: it installs under `%LOCALAPPDATA%\Programs\Mnemorium` without elevation, adds a Start-menu shortcut, offers a
desktop icon and shows the MIT license. `mnemorium-ui.exe` is named explicitly rather than through fastforge's
`EXECUTABLE_NAME`, which prefers the pubspec name (`ui.exe`) and would have to fall back to the bundle's only
executable.

The script verifies what it built: it installs the setup silently into a temporary directory, checks `mnemorium-ui.exe`,
the Flutter `data\` directory and the PE machine type (`0x8664`), then runs the uninstaller and checks that the
directory is gone. It writes a `sha256sum`-compatible `.sha256` beside the artifact.

**Unsigned for now.** The installer carries no Authenticode signature, so Windows SmartScreen warns on first run.
Signing with SignPath Foundation is tracked in [#4](https://github.com/Mnemorium/mnemorium-ui/issues/4); until it lands,
the installer is published like the Linux packages, with a checksum.

## The Android job

`android.yml` builds one **universal** APK on `ubuntu-24.04`: JDK 17, Android platform 36 with build-tools 34.0.0 and
36.0.0, Flutter 3.50.1 and the Gradle cache. `script/build_android.sh` runs `flutter pub get` and
`flutter build apk --release` with the tag version as `build-name` and the pubspec build number as `build-number`, then:

1. re-signs the APK with `apksigner` from **build-tools 34.0.0** — F-Droid's verification tooling cannot read the
   signature blocks written by 35+, so the release must be signed by 34;
2. checks the package id (`io.github.mnemorium.ui`), `versionCode`, `versionName`, the `arm64-v8a`, `armeabi-v7a` and
   `x86_64` libraries, the signing certificate against `ANDROID_CERT_SHA256`, and 16 KB page alignment;
3. writes `mnemorium-ui-X.Y.Z.apk` and its `.sha256` next to it.

The universal APK is deliberate: a split-per-ABI build adds `1000 * ABI` to every `versionCode`, so a user who installs
a split can never be offered a later universal build. One APK keeps a single `versionCode` — the pubspec build number,
which the CD sets to `GITHUB_RUN_NUMBER` — across GitHub, F-Droid and, later, Play. It carries the three Flutter ABIs
and is therefore larger than a split build.

**Signing.** The keystore is not in the repository. The workflow decodes `ANDROID_KEYSTORE_BASE64` into
`$RUNNER_TEMP/mnemorium-release.jks` and writes the gitignored `android/key.properties` from
`ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` and the same password as the key password (PKCS12 uses one). Without
`key.properties`, Gradle falls back to the debug key so `flutter run --release` still works locally, but the script then
refuses to publish: it compares the APK certificate with `ANDROID_CERT_SHA256` (a repository variable) or, locally, with
the certificate in the keystore. The key is the app's identity: losing it means no further updates, and leaking it means
anyone can sign an update that users install. Keep offline copies beside the password.

The NDK is Flutter's `flutter.ndkVersion`, `28.2.13676358`, and `minSdk` is Flutter's 24; `targetSdk` is 36. Both are
recorded in the F-Droid recipe, which pins the same NDK.

**Testing without a release.** Run the workflow manually with an empty `tag`: it builds the dispatched ref, verifies the
signature and uploads `mnemorium-ui-X.Y.Z-apk` as a workflow artifact. Nothing is published, so this is the way to check
the rename, the icon and the signing on a device.

## The Web job

`web.yml` builds one multi-arch image and pushes it to Docker Hub; unlike the other three artifacts it attaches nothing
to the release. It runs on `release: published` and on `workflow_dispatch` with a required `tag`.

| Property  | Value                                                         |
| --------- | ------------------------------------------------------------- |
| Image     | `wpelletier/mnemorium-ui`                                     |
| Tags      | `X.Y.Z` and `latest`                                          |
| Platforms | `linux/amd64`, `linux/arm64`                                  |
| Runtime   | `nginxinc/nginx-unprivileged:1.29-alpine`, uid 101, port 8080 |

The `Dockerfile` is self-contained: the builder stage clones Flutter `3.50.1`, runs `flutter pub get` and
`flutter build web --release --no-web-resources-cdn --web-content-hash --base-href /`, with the tag version as
`--build-name` and the pubspec build number as `--build-number`. The final stage copies `build/web` into nginx, so
`docker build .` works with only Docker installed and the image builds from the tag anywhere Docker runs.
`FLUTTER_VERSION` in the Dockerfile is another pin: bump it with `linux.yml`, `android.yml` and `windows.yml`.

`--no-web-resources-cdn` bundles CanvasKit and the fonts, so the app never calls `gstatic.com`; `--web-content-hash`
names the entrypoint and the files under `assets/` with a content hash. `docker/nginx.conf` therefore sends
`index.html`, `flutter_bootstrap.js`, `flutter.js`, `flutter_service_worker.js`, `manifest.json`, `version.json` and
`precache_manifest.json` with `no-cache`, serves `assets/` and `main.dart.<hash>.js` as immutable, and gives the
unhashed `canvaskit/` files a one-day cache. `/healthz` is the container healthcheck.

The runtime is the unprivileged nginx image: it listens on 8080 as uid 101, so the container needs neither root nor a
capability, and the Dockerfile passes the hadolint and semgrep checks without suppressions.

`amd64` builds on `ubuntu-24.04` and `arm64` on `ubuntu-24.04-arm`. Each leg pushes a single-platform image by digest;
the merge job joins the two digests with `docker buildx imagetools create` and applies both tags. The workflow reads the
repository only (`permissions: contents: read`) and logs in to Docker Hub with the organization secrets
`DOCKER_HUB_LOGIN` and `DOCKER_HUB_TOKEN`. `docker.yml` is separate: it runs hadolint and semgrep on the `Dockerfile`
for pull requests that touch it, and never builds or publishes the image.

There is no runtime server configuration yet: the image serves the bundle as built, and the API-client change owns how a
deployment points at its backend. Until then the image shows the same placeholder application as the desktop builds.

## F-Droid

F-Droid builds from source on its own buildserver and needs a metadata file in its `fdroiddata` repository; there is no
publish API. `script/fdroid_recipe.sh --tag vX.Y.Z` generates `dist/io.github.mnemorium.ui.yml`, which is copied to the
`fdroiddata` fork as `metadata/io.github.mnemorium.ui.yml`:

```sh
ANDROID_CERT_SHA256="$(gh variable get ANDROID_CERT_SHA256)" \
  script/fdroid_recipe.sh --tag v0.1.0
```

The file carries the tag's commit, `versionName`, `versionCode`, `License: MIT`, `Categories: Multimedia`, an
`AllowedAPKSigningKeys` entry with the release certificate, and a `Builds` entry that:

- uses `srclibs: flutter@3.50.1`, pins `ndk: 28.2.13676358` and runs `pub get --enforce-lockfile`;
- moves the checkout to `/home/runner/work/mnemorium-ui/mnemorium-ui`, the path the GitHub runner builds at, because
  Flutter embeds absolute build paths and F-Droid compares the two builds;
- builds the universal APK and names the release asset as `binary:`, so F-Droid publishes **our** signed APK when its
  rebuild is identical — reproducible builds — instead of signing its own;
- sets `AutoUpdateMode: Version` with `UpdateCheckMode: Tags`, so later `vX.Y.Z` tags are picked up without another MR.

The changelog is `fastlane/metadata/android/en-US/changelogs/<versionCode>.txt`, written by `script/release_notes.sh`
from the top `CHANGELOG.md` section. It is capped at 500 characters and is part of the release commit, because F-Droid
reads metadata from the tagged commit; `default.txt` is the fallback. Submit after the first usable build exists:
F-Droid reviewers install and test what they package, and a placeholder app is a weak first listing.

**If the reproduction does not match**, F-Droid skips that version rather than publishing anything. The usual causes are
path or toolchain drift (JDK, build-tools, NDK) or a generated file the recipe does not pin. The fallback is to remove
`binary:` and `AllowedAPKSigningKeys` so F-Droid signs its own build, which is simple but permanent: F-Droid users then
cannot move to the GitHub APK without uninstalling. That is why the recipe is attempted first.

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

The Android application id is permanent on F-Droid and Play once published, and the signing key is frozen with it, so
both were settled before the first APK was attached to a release.

The Dart package stays `ui`, so imports are unchanged. The runner calls `g_set_prgname(APPLICATION_ID)`, so the window
reports the same app id as the desktop entry and docks match them without an extra `StartupWMClass` line. The AppImage
keeps `io.github.mnemorium.ui.desktop` at its root; the DEB and RPM install it under `/usr/share/applications`. The icon
is a generated monogram placeholder; replace `assets/branding/mnemorium.svg` with the brand asset when one exists.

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

`linux.yml`, `windows.yml` and `android.yml` use the job's `GITHUB_TOKEN` with `permissions: contents: write` to upload
assets; they do not use the app. `web.yml` reads the repository only (`permissions: contents: read`) because it attaches
no asset, and logs in to Docker Hub with the organization secrets `DOCKER_HUB_LOGIN` and `DOCKER_HUB_TOKEN`.

The Android job additionally reads the repository secrets `ANDROID_KEYSTORE_BASE64` and `ANDROID_KEYSTORE_PASSWORD`, and
the variables `ANDROID_KEY_ALIAS` (`mnemorium`) and `ANDROID_CERT_SHA256` (the certificate digest the APK must carry,
lower-case hex). The two variables are public: the alias is an entry name and the digest is printed by every APK.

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

A failed Windows run leaves the release without its installer. Re-run it the same way:

```sh
gh workflow run windows.yml --repo Mnemorium/mnemorium-ui -f tag=v0.1.0
```

and verify the download with:

```sh
sha256sum -c mnemorium-ui-0.1.0-windows-x64-setup.exe.sha256
```

A failed Android run leaves the release without its APK. Re-run it the same way and check the download:

```sh
gh workflow run android.yml --repo Mnemorium/mnemorium-ui -f tag=v0.1.0
sha256sum -c mnemorium-ui-0.1.0.apk.sha256
```

A failed web run leaves the release without its image, or with only one architecture merged. Re-run it for the tag:

```sh
gh workflow run web.yml --repo Mnemorium/mnemorium-ui -f tag=v0.1.0
```

`docker buildx imagetools inspect wpelletier/mnemorium-ui:0.1.0` lists the platforms in the published manifest.

F-Droid is not part of the release workflow: a failed reproduction or a rejected update is fixed by editing the
`fdroiddata` metadata, not by re-running the CD. The recipe for a given tag can be regenerated at any time with
`script/fdroid_recipe.sh`.

If the release exists but the asset is missing, check that the release is published (not a draft) and that the release
was created by the app token; a release created with `GITHUB_TOKEN` never triggers the package workflows.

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

The Windows script is separate because its toolchain only exists on Windows:

```powershell
.\script\build_windows.ps1 -Version 0.1.0 -Output dist
```

It needs `flutter`, `fastforge` and Inno Setup 6 on `PATH` (or in `INNO_SETUP_PATH`), plus Visual Studio with the C++
workload, which supplies both the compiler and the runtime DLLs. The `fastforge` version in `devenv.nix`, `linux.yml`
and `windows.yml` is one pin: bump all three together.

The Android script needs a JDK, `ANDROID_HOME` with platform 36, and a local `android/key.properties` pointing at the
release keystore (the file is gitignored):

```properties
storeFile=/absolute/path/to/mnemorium-release.jks
storePassword=…
keyAlias=mnemorium
keyPassword=…
```

```sh
script/build_android.sh --version 0.1.0 --output dist
```

`script/build_android.sh` re-signs with `apksigner` from **build-tools 34.0.0**, the version F-Droid can verify. The dev
shell installs build-tools 36 only, so a local run falls back to the newest `apksigner` with a warning and its APK is
not reproducible; install 34.0.0 with `sdkmanager` when testing the signature F-Droid will see. The script refuses an
APK whose certificate does not match `ANDROID_CERT_SHA256`, or the keystore when that variable is unset.

The web image builds anywhere Docker is installed; the builder clones Flutter itself, so no local SDK is needed:

```sh
docker build -t wpelletier/mnemorium-ui:dev .
docker run --rm -p 8080:8080 wpelletier/mnemorium-ui:dev
```

`--build-arg VERSION=0.1.0 --build-arg BUILD_NUMBER=1` names the build, and `http://localhost:8080/healthz` returns
`ok`.
