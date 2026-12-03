{
  pkgs,
  lib,
  config,
  inputs,
  multiverse,
  ...
}:

let
  # The Flutter SDK comes from nixpkgs-unstable (see the android module below)
  # and is linked against that channel's GTK. Building the runner against the
  # devenv-nixpkgs GTK links two pango/glib closures into one binary, so take
  # the desktop stack from the same channel as the SDK.
  unstable = inputs."nixpkgs-unstable".legacyPackages.${pkgs.stdenv.hostPlatform.system};

  # fastforge publishes prebuilt Linux binaries and is not in nixpkgs, so pin
  # the upstream archives here. The linux workflow downloads the same releases;
  # bump the version and the digests in both places together.
  releaseTarget = if pkgs.stdenv.hostPlatform.system == "aarch64-linux" then "aarch64" else "x86_64";

  fastforgeVersion = "0.7.0";

  fastforgeHash =
    {
      x86_64 = "sha256-0xwDaCyEFqejVLdOSKUoAjHOsiHOR4gltV1wU1xMIzs=";
      aarch64 = "sha256-kiD2sLdj0nOeF5iILnibL2VeeNieK0l/GeUxuPfMb7g=";
    }
    .${releaseTarget};

  # The Flutter security ruleset, pinned to the same upstream commit as the
  # `semgrep` job in .github/workflows/flutter.yml. Bump both together so the
  # pre-commit hook and CI judge a commit with the same rules.
  semgrepDartRuleset = "https://raw.githubusercontent.com/convisolabs/semgrep_rules/bc863fea9d608299ec05cfbc0c36c7a33b50d31f/flutter_baseline.yaml";

  appimagetoolVersion = "1.9.1";

  appimagetoolHash =
    {
      x86_64 = "sha256-7UzoTw2cr/ZvULzKb/bzWq5UzoE1QIs/ozq/w8s4TrA=";
      aarch64 = "sha256-8IN+dEigweTmUKk7s+hYAlRuYGVO8odXb0bHHBJqkVg=";
    }
    .${releaseTarget};

  fastforge = pkgs.stdenvNoCC.mkDerivation {
    pname = "fastforge";
    version = fastforgeVersion;
    src = pkgs.fetchurl {
      url = "https://github.com/fastforgedev/fastforge/releases/download/v${fastforgeVersion}/fastforge-${fastforgeVersion}-${releaseTarget}-unknown-linux-gnu.tar.gz";
      hash = fastforgeHash;
    };
    nativeBuildInputs = [ pkgs.autoPatchelfHook ];
    buildInputs = [ pkgs.stdenv.cc.cc.lib ];
    installPhase = ''
      runHook preInstall
      install -Dm755 fastforge $out/bin/fastforge
      runHook postInstall
    '';
  };

  # The upstream appimagetool is itself an AppImage. The wrapper sets
  # APPIMAGE_EXTRACT_AND_RUN so it starts without FUSE, and on NixOS.
  appimagetool = pkgs.stdenvNoCC.mkDerivation {
    pname = "appimagetool";
    version = appimagetoolVersion;
    src = pkgs.fetchurl {
      url = "https://github.com/AppImage/appimagetool/releases/download/${appimagetoolVersion}/appimagetool-${releaseTarget}.AppImage";
      hash = appimagetoolHash;
    };
    nativeBuildInputs = [ pkgs.makeWrapper ];
    dontUnpack = true;
    installPhase = ''
      runHook preInstall
      install -Dm755 "$src" "$out/libexec/appimagetool.AppImage"
      makeWrapper "$out/libexec/appimagetool.AppImage" "$out/bin/appimagetool" \
        --set-default APPIMAGE_EXTRACT_AND_RUN 1
      runHook postInstall
    '';
  };
in
{

  languages.dart.enable = true;

  android = {
    enable = true;

    # Pull in Flutter through devenv's android module. This also sets
    # FLUTTER_ROOT/DART_ROOT to the Flutter SDK. Do NOT set FLUTTER_ROOT=""
    # manually: the Flutter wrapper only defaults it when it is unset, so an
    # empty value makes Flutter treat the project directory as the SDK root.
    flutter = {
      enable = true;
      # The main nixpkgs input still ships Flutter 3.47.x; pull the SDK from
      # nixos-unstable so the dev shell, CI and the lockfile agree.
      package = inputs."nixpkgs-unstable".legacyPackages.${pkgs.stdenv.hostPlatform.system}.flutter;
    };

    platforms.version = [ "36" ];
    buildTools.version = [ "36.0.0" ];

    cmdLineTools.version = "latest";

    emulator.enable = true;
    systemImages.enable = true;

    systemImageTypes = [
      "google_apis_playstore"
    ];

    abis = [
      "x86_64"
      "arm64-v8a"
    ];

    sources.enable = true;

    # Newer cmdline-tools list two extra licenses (Android XR + microXR) that
    # nixpkgs' androidenv doesn't accept by default. The nix store is read-only,
    # so `flutter doctor --android-licenses` cannot persist them. Ship the
    # license files in the SDK instead, otherwise doctor always warns.
    # NOTE: setting this option replaces the module default, so list the
    # standard licenses too.
    extraLicenses = [
      "android-sdk-preview-license"
      "android-googletv-license"
      "android-sdk-arm-dbt-license"
      "google-gdk-license"
      "intel-android-extra-license"
      "intel-android-sysimage-license"
      "mips-android-sysimage-license"
      "android-googlexr-license"
      "microxr-sysimage-license"
    ];
  };

  # Brave is Chromium based and works as Flutter's web device.
  env.CHROME_EXECUTABLE = "/usr/bin/brave";

  # npm global installs go to a user-writable prefix inside the devenv state
  # directory, so `npm install -g` never needs sudo and is not wiped by nix.
  env.NPM_CONFIG_PREFIX = "${config.devenv.state}/npm";

  enterShell = ''
    # The android module adds the NDK's libc++ to LD_LIBRARY_PATH. That copy
    # shadows the emulator's bundled libc++ and makes it fail with:
    #   libabseil_dll.so: undefined symbol: _ZNSt3__113__hash_memoryEPKvm
    # Put the emulator's own libraries first so it uses its matching libc++.
    export LD_LIBRARY_PATH="${config.env.ANDROID_HOME}/emulator/lib64:$LD_LIBRARY_PATH"

    # Task-installed CLIs (e.g. openspec) are runnable directly.
    export PATH="$NPM_CONFIG_PREFIX/bin:$PATH"
  '';

  # https://devenv.sh/packages/
  packages = [
    appimagetool
    fastforge
    pkgs.ast-grep
    pkgs.clang
    pkgs.cmake
    pkgs.dpkg
    pkgs.file
    pkgs.git
    pkgs.hadolint
    pkgs.jdk17
    pkgs.jq
    pkgs.ls-lint
    pkgs.markdownlint-cli2
    pkgs.ninja
    pkgs.nodejs
    pkgs.patchelf
    pkgs.pkg-config
    pkgs.rpm
    pkgs.shellcheck
    pkgs.shfmt
    pkgs.xz
    pkgs.yq
    # The rolling nixpkgs semgrep-core fails to build (patchelf aborts while
    # patching it), so take semgrep from the same channel as Flutter.
    unstable.semgrep
    unstable.gtk3
    multiverse.betterleaks."1.8.1"
    multiverse.nixfmt."1.5.0"
    multiverse.prettier."3.8.3"
    multiverse.yamllint."1.37.1"
  ];

  # Pre-commit hooks

  git-hooks.hooks = {
    # === commit message
    commitizen.enable = true;

    # === secrets
    betterleaks = {
      enable = true;
      name = "betterleaks";
      # The CI action scans git history; locally scan the staged diff. `--redact`
      # keeps a finding out of the terminal, as the CI action does.
      entry = "betterleaks git --staged --config .betterleaks.toml --redact --no-banner --no-color";
      language = "system";
      pass_filenames = false;
      always_run = true;
      fail_fast = true;
    };

    # === shell
    shellcheck.enable = true;
    shfmt = {
      enable = true;
      name = "shfmt";
      # Format the staged files and stage the result, so the pre-commit run
      # carries the formatted content instead of failing on the rewrite.
      entry = "script/shfmt_stage.sh";
      language = "system";
      pass_filenames = true;
      types = [ "shell" ];
      fail_fast = true;
    };

    # === nix (this file)
    nixfmt = {
      enable = true;
      package = multiverse.nixfmt."1.5.0";
      fail_fast = true;
    };

    # === file/dir names
    ls-lint = {
      enable = true;
      name = "ls-lint";
      entry = "ls_lint";
      language = "system";
      pass_filenames = false;
      fail_fast = true;
    };

    # === markdown
    markdownlint = {
      enable = true;
      package = pkgs.markdownlint-cli2;
      entry = "markdownlint-cli2 '**/*.md'";
      pass_filenames = false;
      files = "(.*\\.md$|^\\.markdownlint-cli2\\.jsonc$)";
      fail_fast = true;
    };

    prettier = {
      enable = true;
      name = "prettier";
      # Format the staged files and stage the result, so the pre-commit run
      # carries the formatted content instead of failing on the rewrite.
      entry = "script/prettier_stage.sh";
      language = "system";
      types = [ "file" ];
      pass_filenames = true;
      files = "(\\.md$|^\\.prettierrc$|(^|/)\\.prettierignore$|(^|/)\\.editorconfig$)";
      before = [ "markdownlint" ];
      fail_fast = true;
    };

    # === yaml
    yamllint = {
      enable = true;
      package = multiverse.yamllint."1.37.1";
      entry = "yamllint -c .yamllint .";
      pass_filenames = false;
      files = "(\\.(yaml|yml)$|^\\.yamllint$)";
      fail_fast = true;
    };

    # === rulebook
    rule-enforcer = {
      enable = true;
      name = "rulebook checks";
      entry = "script/rule_enforcer.sh check";
      language = "system";
      pass_filenames = false;
      files = "(\\.dart$|^docs/.*|^rule/.*|^rule_enforcer\\.yaml$|^sgconfig\\.yaml$|^script/rule_enforcer\\.sh$)";
      fail_fast = true;
    };

    # === github actions
    semgrep-github-actions = {
      enable = true;
      name = "semgrep GitHub Actions";
      # The registry ruleset used by the semgrep job in
      # .github/workflows/github-actions.yml.
      entry = "semgrep scan --config p/github-actions --error --metrics=off --disable-version-check";
      language = "system";
      pass_filenames = true;
      files = "^\\.github/workflows/.*\\.ya?ml$";
      fail_fast = true;
    };

    # === dart / flutter
    dart-format = {
      enable = true;
      name = "dart format";
      # Format the staged files and stage the result, so the commit carries the
      # formatted content instead of failing on the rewrite.
      entry = "script/dart_format_stage.sh";
      language = "system";
      pass_filenames = true;
      files = "\\.dart$";
      fail_fast = true;
    };

    semgrep-flutter = {
      enable = true;
      name = "semgrep Flutter";
      # git-hooks hands this hook only the staged Dart files whose names match
      # `files`, so a commit scans just the code it changes. The generated API
      # models are the generator's output, matching the CI job's --exclude.
      entry = "semgrep scan --config ${semgrepDartRuleset} --error --metrics=off --disable-version-check";
      language = "system";
      pass_filenames = true;
      files = "\\.dart$";
      excludes = [ "^lib/data/generated_api/" ];
      fail_fast = true;
    };

    flutter-analyze = {
      enable = true;
      name = "flutter analyze";
      entry = "flutter analyze --fatal-infos --fatal-warnings";
      language = "system";
      # The analyzer always runs on the whole package.
      pass_filenames = false;
      files = "(\\.dart$|^pubspec\\.(yaml|lock)$|^analysis_options\\.yaml$|^assets/.*)";
      fail_fast = true;
    };

    flutter-coverage = {
      enable = true;
      name = "flutter test --coverage";
      # TODO: drop --no-enforce once the baseline coverage is established; the
      # CI coverage job fails when a per-layer target is missed.
      entry = "script/check_coverage.sh --no-enforce";
      language = "system";
      # The suite always runs on the whole package.
      pass_filenames = false;
      files = "(\\.dart$|^pubspec\\.(yaml|lock)$|^analysis_options\\.yaml$|^assets/.*|^script/check_coverage\\.sh$)";
      fail_fast = true;
    };

    flutter-build = {
      enable = true;
      name = "flutter build web";
      entry = "flutter build web --release";
      language = "system";
      # The build always compiles the whole app.
      pass_filenames = false;
      files = "(\\.dart$|^pubspec\\.(yaml|lock)$|^analysis_options\\.yaml$|^web/.*|^assets/.*)";
      fail_fast = true;
    };

    # === docker
    hadolint = {
      enable = true;
      name = "hadolint";
      # Same threshold as the hadolint job in .github/workflows/docker.yml, so a
      # local commit and CI fail on the same warnings.
      entry = "hadolint --failure-threshold warning";
      language = "system";
      pass_filenames = true;
      files = "Dockerfile$";
      fail_fast = true;
    };

    semgrep-dockerfile = {
      enable = true;
      name = "semgrep Dockerfile";
      # The registry ruleset used by the semgrep job in
      # .github/workflows/docker.yml.
      entry = "semgrep scan --config p/dockerfile --error --metrics=off --disable-version-check";
      language = "system";
      pass_filenames = true;
      files = "Dockerfile$";
      fail_fast = true;
    };
  };

  # Tooling

  tasks."setup:openspec" = {
    exec = "npm install -g --prefix \"$NPM_CONFIG_PREFIX\" @fission-ai/openspec@latest";
    description = "Install the OpenSpec CLI globally into the devenv state prefix";
  };

  # Linting

  tasks."lint:flutter" = {
    exec = "flutter analyze --fatal-infos --fatal-warnings";
    description = "Lint the Flutter project with the analyzer";
  };

  tasks."lint:rules" = {
    exec = "script/rule_enforcer.sh check";
    description = "Run the comment rules declared in the rulebook";
  };

  tasks."lint:yaml" = {
    exec = "yamllint -c .yamllint .";
    description = "Lint YAML files";
  };

  tasks."lint:md" = {
    exec = "markdownlint-cli2 '**/*.md'";
    description = "Lint Markdown files";
  };

  tasks."lint:shell" = {
    exec = "find . -name '*.sh' -not -path './.devenv/*' -not -path './.dart_tool/*' -not -path './build/*' -exec shellcheck {} +";
    description = "Lint shell scripts";
  };

  # Formatting

  tasks."fmt:nix" = {
    exec = "nixfmt devenv.nix";
    description = "Format this file";
  };

  tasks."fmt:md" = {
    exec = "prettier --write '**/*.md'";
    description = "Format Markdown files";
  };

  tasks."fmt:shell" = {
    exec = "find . -name '*.sh' -not -path './.devenv/*' -not -path './.dart_tool/*' -not -path './build/*' -exec shfmt -w {} +";
    description = "Format shell scripts";
  };

  # Testing

  tasks."test:coverage" = {
    exec = "script/check_coverage.sh";
    description = "Run tests with coverage and enforce the per-layer targets";
  };

  # Build

  tasks."build:linux" = {
    exec = "fastforge workflow run --no-version-check --file .fastforge/workflows/linux.yml --input arch=$(uname -m | sed 's/x86_64/amd64/;s/aarch64/arm64/') --input targets=$(command -v dpkg-shlibdeps >/dev/null && echo appimage,deb,rpm || echo appimage,rpm)";
    description = "Package the Linux formats the host can build";
  };

  tasks."build:android" = {
    exec = "fastforge workflow run --no-version-check --file .fastforge/workflows/android.yml";
    description = "Package the release APK";
  };

  tasks."build:web" = {
    exec = "fastforge workflow run --no-version-check --file .fastforge/workflows/web.yml";
    description = "Package the web bundle";
  };
}
