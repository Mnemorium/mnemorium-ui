{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{


 languages.dart.enable = true;

  android = {
    enable = true;

    # Pull in Flutter through devenv's android module. This also sets
    # FLUTTER_ROOT/DART_ROOT to the Flutter SDK. Do NOT set FLUTTER_ROOT=""
    # manually: the Flutter wrapper only defaults it when it is unset, so an
    # empty value makes Flutter treat the project directory as the SDK root.
    flutter.enable = true;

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
        pkgs.git 
        pkgs.jdk17
        pkgs.nodejs
    ];

  # Pre-commit hooks

  git-hooks.hooks = {
    # === dart / flutter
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

  # Build

  tasks."build:web" = {
    exec = "flutter build web --release";
    description = "Build the Flutter web bundle";
  };
}
