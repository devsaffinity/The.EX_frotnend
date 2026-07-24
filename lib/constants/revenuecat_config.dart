/// RevenueCat SDK configuration.
///
/// [apiKey] is the **public** SDK key (safe to ship in the client). This is the
/// RevenueCat Test Store key, which simulates purchases without App Store /
/// Play Store setup — swap it for the real `goog_…` (Android) / `appl_…` (iOS)
/// public key when going live. The secret `sk_…` key must NEVER live in the app.
class RevenueCatConfig {
  RevenueCatConfig._();

  static const String apiKey = 'test_KqONjXAjQUXgpuxBCpQDIIIksyM';

  /// Entitlement that unlocks the paid Content Library.
  ///
  /// NOTE: the dashboard identifier is currently `The․EX Pro`, where the "."
  /// is a non-ASCII look-alike (U+2024, ONE DOT LEADER) rather than a normal
  /// period — almost certainly a typo. Renaming it to a clean value (e.g.
  /// `premium`) in RevenueCat is recommended; the app unlocks on any active
  /// entitlement regardless, so this constant is advisory.
  static const String entitlementId = 'premium';

  static bool get isConfigured => apiKey.isNotEmpty;
}
