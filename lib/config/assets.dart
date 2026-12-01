// Copyright 2024 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

/// Typed access to bundled asset paths.
///
/// Every path declared under `flutter: assets:` in `pubspec.yaml` gets a
/// constant here, so production code never hard-codes an asset string.
///
/// Fonts are the exception: they are declared under `flutter: fonts:` and
/// loaded by family name (`AppTextStyles.fontFamily`), not by path.
abstract final class Assets {
  // Add one constant per asset, mirroring `pubspec.yaml` in the same change:
  // static const destinations = 'assets/data/destinations.json';
}
