// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import '../convert.dart';

/// The define for the patch public key, encoded with
/// [encodeShorebirdPublicKey].
const kShorebirdPublicKey = 'ShorebirdPublicKey';

/// The define for the release version baked into the generated (bundled)
/// shorebird.yaml as `release_version`. Set only for add-to-app module builds
/// (aar, ios-framework), where the module's version, not the host app's,
/// names the release.
const kShorebirdReleaseVersion = 'ShorebirdReleaseVersion';

/// The define for the cap on the iOS DD table in bytes. Absent means no DD
/// pass.
const kShorebirdDdMaxBytes = 'ShorebirdDdMaxBytes';

/// The define for the app ID baked into the generated (bundled) shorebird.yaml
/// in place of the checked-in shorebird.yaml's. Set only for add-to-app module
/// builds (aar, ios-framework) released with a Shorebird `--flavor`.
const kShorebirdAppId = 'ShorebirdAppId';

/// The define for the directory holding the release's supplement, set only
/// when the shorebird CLI builds a patch. An Android patch build reads the
/// release's object order from `<abi>/App.ref.link` in it, so the patch's
/// snapshot objects keep their release ids.
const kShorebirdReleaseSupplementDir = 'ShorebirdReleaseSupplementDir';

/// Encodes the patch public key for [kShorebirdPublicKey].
///
/// The key is base64, and an xcconfig reads `//` as the start of a comment,
/// so the base64 that `encodeDartDefines` uses could truncate it. Base64url
/// has no `/`.
String encodeShorebirdPublicKey(String key) => base64Url.encode(utf8.encode(key));

/// The patch public key in [environmentDefines], or null if it is unset.
String? decodeShorebirdPublicKey(Map<String, String> environmentDefines) {
  final String? encoded = environmentDefines[kShorebirdPublicKey];
  if (encoded == null || encoded.isEmpty) {
    return null;
  }
  return utf8.decode(base64Url.decode(encoded));
}

/// The release version in [environmentDefines], or null if it is unset.
String? shorebirdReleaseVersion(Map<String, String> environmentDefines) {
  final String? version = environmentDefines[kShorebirdReleaseVersion];
  if (version == null || version.isEmpty) {
    return null;
  }
  return version;
}

/// The app ID override in [environmentDefines], or null if it is unset.
String? shorebirdAppId(Map<String, String> environmentDefines) {
  final String? appId = environmentDefines[kShorebirdAppId];
  if (appId == null || appId.isEmpty) {
    return null;
  }
  return appId;
}

/// The release supplement directory in [environmentDefines], or null if it is
/// unset.
String? shorebirdReleaseSupplementDir(Map<String, String> environmentDefines) {
  final String? dir = environmentDefines[kShorebirdReleaseSupplementDir];
  if (dir == null || dir.isEmpty) {
    return null;
  }
  return dir;
}

/// The environment variable that turns on the snapshot-ordering gen_snapshot
/// flags (`--print_ref_order_to`, `--base_ref_order`,
/// `--print_stack_map_order_to`). Off by default: our Dart's gen_snapshot does
/// not know them yet, so passing them would fail every iOS and Android AOT
/// build. Set it to `1` or `true` once the Dart in use supports them.
const kShorebirdSnapshotOrderEnv = 'SHOREBIRD_SNAPSHOT_ORDER';

/// Whether the snapshot-ordering flags are on in [environment].
bool shorebirdSnapshotOrderEnabled(Map<String, String> environment) {
  final String? value = environment[kShorebirdSnapshotOrderEnv];
  return value == '1' || value == 'true';
}
