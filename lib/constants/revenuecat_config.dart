import 'dart:io';

import 'package:flutter/foundation.dart';

/// RevenueCat SDK configuration.
///
/// Only **public** SDK keys belong here (safe to ship in the client). The
/// secret `sk_…` key must NEVER live in the app — it grants full account
/// access and would be extractable from the binary.
///
/// Key selection:
/// - **Debug** builds use the RevenueCat **Test Store** key, which simulates
///   purchases without any store setup (used for local dev + the client's
///   Android test APK).
/// - **Release** builds (Play / App Store / TestFlight) use the real
///   production public keys: `goog_…` on Android, `appl_…` on iOS. RevenueCat
///   generates these when you add a Play Store / App Store app under
///   Project settings → Apps.
class RevenueCatConfig {
  RevenueCatConfig._();

  /// RevenueCat Test Store key (debug only — simulated purchases).
  static const String _testStoreKey = 'test_KqONjXAjQUXgpuxBCpQDIIIksyM';

  /// Production iOS public SDK key (`appl_…`) for the "The.EX (App Store)"
  /// app in RevenueCat. Used by release/TestFlight iOS builds.
  static const String _iosKey = 'appl_owjZDoLhqHcJkSHvKKuxUvbzxje';

  /// Production Android public SDK key (`goog_…`).
  static const String _androidKey = '';

  /// The key used to configure the SDK for the current build + platform.
  static String get apiKey {
    if (kDebugMode) {
      return _testStoreKey;
    }
    if (Platform.isIOS) {
      return _iosKey;
    }
    return _androidKey;
  }

  /// Entitlement that unlocks the paid Content Library. The app also unlocks
  /// on any active entitlement, so an exact match isn't required.
  static const String entitlementId = 'premium';

  static bool get isConfigured => apiKey.isNotEmpty;
}
