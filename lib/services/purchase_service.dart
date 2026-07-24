import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:gathera/constants/revenuecat_config.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

/// Wraps the RevenueCat SDK: initialisation, entitlement state, and the
/// purchase / restore flows used to unlock the paid Content Library.
///
/// Registered once in `main()` via `Get.putAsync(() => PurchaseService().init())`
/// and resolved with `PurchaseService.to`.
class PurchaseService extends GetxService {
  static PurchaseService get to => Get.find<PurchaseService>();

  /// Whether the signed-in user currently owns the [RevenueCatConfig.entitlementId]
  /// entitlement (i.e. the Content Library is unlocked).
  final RxBool isPremium = false.obs;

  /// True once the SDK has finished configuring (or was skipped because no key).
  final RxBool isReady = false.obs;

  Future<PurchaseService> init() async {
    if (!RevenueCatConfig.isConfigured) {
      isReady.value = true;
      return this;
    }
    try {
      await Purchases.setLogLevel(LogLevel.debug);
      await Purchases.configure(
        PurchasesConfiguration(RevenueCatConfig.apiKey),
      );
      Purchases.addCustomerInfoUpdateListener(_applyCustomerInfo);
      final String? uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) {
        final LogInResult result = await Purchases.logIn(uid);
        _applyCustomerInfo(result.customerInfo);
      } else {
        _applyCustomerInfo(await Purchases.getCustomerInfo());
      }
    } catch (_) {
      // Leave isPremium false; the app still works, gated content stays locked.
    }
    isReady.value = true;
    return this;
  }

  void _applyCustomerInfo(CustomerInfo info) {
    final Map<String, EntitlementInfo> active = info.entitlements.active;
    // This project gates a single paid feature (Content Library) behind a
    // single entitlement, so any active entitlement unlocks it. This also
    // sidesteps the dashboard identifier currently containing a non-ASCII
    // period (U+2024) — see RevenueCatConfig.entitlementId.
    isPremium.value =
        active.containsKey(RevenueCatConfig.entitlementId) || active.isNotEmpty;
  }

  /// Associates RevenueCat with the Firebase user so entitlements follow the
  /// account across devices. Called after a successful login.
  Future<void> loginUser(String uid) async {
    if (!RevenueCatConfig.isConfigured || uid.isEmpty) {
      return;
    }
    try {
      final LogInResult result = await Purchases.logIn(uid);
      _applyCustomerInfo(result.customerInfo);
    } catch (_) {}
  }

  /// Resets RevenueCat to an anonymous user on sign-out.
  Future<void> logoutUser() async {
    isPremium.value = false;
    if (!RevenueCatConfig.isConfigured) {
      return;
    }
    try {
      _applyCustomerInfo(await Purchases.logOut());
    } catch (_) {}
  }

  /// The current offering's purchasable packages, or an empty list when none
  /// are configured / reachable.
  Future<List<Package>> fetchPackages() async {
    if (!RevenueCatConfig.isConfigured) {
      return <Package>[];
    }
    try {
      final Offerings offerings = await Purchases.getOfferings();
      return offerings.current?.availablePackages ?? <Package>[];
    } catch (_) {
      return <Package>[];
    }
  }

  /// Attempts to buy [package]. Returns true when the entitlement becomes
  /// active. Throws [PurchaseException] for real failures (not user cancels).
  Future<bool> purchase(Package package) async {
    if (!RevenueCatConfig.isConfigured) {
      return false;
    }
    try {
      final PurchaseResult result = await Purchases.purchase(
        PurchaseParams.package(package),
      );
      _applyCustomerInfo(result.customerInfo);
      return isPremium.value;
    } on PlatformException catch (e) {
      final PurchasesErrorCode code = PurchasesErrorHelper.getErrorCode(e);
      if (code == PurchasesErrorCode.purchaseCancelledError) {
        return false;
      }
      throw PurchaseException(_messageForCode(code));
    }
  }

  /// The store's subscription-management URL for the current user (used to
  /// cancel/manage the plan). Null on the Test Store or when unavailable.
  Future<String?> managementUrl() async {
    if (!RevenueCatConfig.isConfigured) {
      return null;
    }
    try {
      return (await Purchases.getCustomerInfo()).managementURL;
    } catch (_) {
      return null;
    }
  }

  /// Re-syncs previously bought entitlements. Returns true if premium is active.
  Future<bool> restore() async {
    if (!RevenueCatConfig.isConfigured) {
      return false;
    }
    try {
      _applyCustomerInfo(await Purchases.restorePurchases());
      return isPremium.value;
    } catch (_) {
      return false;
    }
  }

  String _messageForCode(PurchasesErrorCode code) {
    switch (code) {
      case PurchasesErrorCode.purchaseNotAllowedError:
        return 'Purchases are not allowed on this device.';
      case PurchasesErrorCode.paymentPendingError:
        return 'Your payment is pending. It will unlock once confirmed.';
      case PurchasesErrorCode.productNotAvailableForPurchaseError:
        return 'This plan is not available right now.';
      case PurchasesErrorCode.networkError:
        return 'Network error. Please check your connection and try again.';
      default:
        return 'Purchase could not be completed. Please try again.';
    }
  }
}

class PurchaseException implements Exception {
  final String message;
  const PurchaseException(this.message);

  @override
  String toString() => message;
}
