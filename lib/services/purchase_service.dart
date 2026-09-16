import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:gathera/constants/app_strings.dart';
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
    // Release builds require the real `premium` entitlement, so a
    // misconfigured dashboard fails closed rather than unlocking paid content.
    // Debug builds fall back to any active entitlement because Test Store
    // products may still be attached only to the legacy entitlement.
    isPremium.value =
        active.containsKey(RevenueCatConfig.entitlementId) ||
        (kDebugMode && active.isNotEmpty);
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

  /// The active subscription/entitlement for the current user, resolved into a
  /// UI-friendly snapshot (plan name, price, renewal date, auto-renew state).
  /// Returns null when nothing is active or the SDK isn't configured.
  Future<SubscriptionStatus?> subscriptionStatus() async {
    if (!RevenueCatConfig.isConfigured) {
      return null;
    }
    try {
      final CustomerInfo info = await Purchases.getCustomerInfo();
      final Map<String, EntitlementInfo> active = info.entitlements.active;
      if (active.isEmpty) {
        return null;
      }
      // Prefer the configured entitlement; otherwise take any active one.
      final EntitlementInfo ent =
          active[RevenueCatConfig.entitlementId] ?? active.values.first;

      // Try to enrich with store metadata (price + human label) by matching
      // the purchased product to a package in the current offering.
      String priceString = '';
      String planLabel = _labelFromProductId(ent.productIdentifier);
      String durationLabel = _durationFromProductId(ent.productIdentifier);
      try {
        final Offerings offerings = await Purchases.getOfferings();
        for (final Package p
            in offerings.current?.availablePackages ?? <Package>[]) {
          final String id = p.storeProduct.identifier;
          if (id == ent.productIdentifier ||
              ent.productIdentifier.startsWith(id) ||
              id.startsWith(ent.productIdentifier)) {
            priceString = p.storeProduct.priceString;
            planLabel = packageTitle(p);
            durationLabel = packageDuration(p);
            break;
          }
        }
      } catch (_) {
        // Offerings unreachable — fall back to the product-id derived labels.
      }

      return SubscriptionStatus(
        isActive: ent.isActive,
        productIdentifier: ent.productIdentifier,
        planLabel: planLabel,
        priceString: priceString,
        durationLabel: durationLabel,
        expirationDate: _parseDate(ent.expirationDate),
        willRenew: ent.willRenew,
        isLifetime: ent.expirationDate == null,
        isTrial: ent.periodType == PeriodType.trial,
        store: ent.store,
      );
    } catch (_) {
      return null;
    }
  }

  static DateTime? _parseDate(String? iso) {
    if (iso == null || iso.isEmpty) {
      return null;
    }
    return DateTime.tryParse(iso)?.toLocal();
  }

  static String _labelFromProductId(String id) {
    final String lower = id.toLowerCase();
    if (lower.contains('life')) {
      return 'Lifetime';
    }
    if (lower.contains('year') || lower.contains('annual')) {
      return 'Yearly';
    }
    if (lower.contains('quarter') || lower.contains('3month')) {
      return 'Quarterly';
    }
    if (lower.contains('week')) {
      return 'Weekly';
    }
    if (lower.contains('month')) {
      return 'Monthly';
    }
    return 'Premium';
  }

  static String _durationFromProductId(String id) {
    switch (_labelFromProductId(id)) {
      case 'Yearly':
        return '/ year';
      case 'Quarterly':
        return '/ quarter';
      case 'Weekly':
        return '/ week';
      case 'Monthly':
        return '/ month';
      default:
        return '';
    }
  }

  // --- Static display helpers (shared by paywall + onboarding) -------------

  /// A clean plan name for [package], preferring the store title and falling
  /// back to the package type (e.g. "Monthly", "Yearly", "Lifetime").
  static String packageTitle(Package package) {
    final String title = package.storeProduct.title;
    final int paren = title.indexOf('(');
    final String cleaned = paren > 0 ? title.substring(0, paren).trim() : title;
    if (cleaned.isNotEmpty) {
      return cleaned;
    }
    switch (package.packageType) {
      case PackageType.monthly:
        return 'Monthly';
      case PackageType.annual:
        return 'Yearly';
      case PackageType.weekly:
        return 'Weekly';
      case PackageType.threeMonth:
        return 'Quarterly';
      case PackageType.sixMonth:
        return '6 Months';
      case PackageType.lifetime:
        return 'Lifetime';
      default:
        return 'Premium';
    }
  }

  /// The per-period suffix for [package] (e.g. "/ month"). Empty for one-time
  /// (lifetime) products.
  static String packageDuration(Package package) {
    switch (package.packageType) {
      case PackageType.monthly:
        return '/ month';
      case PackageType.annual:
        return '/ year';
      case PackageType.weekly:
        return '/ week';
      case PackageType.threeMonth:
        return '/ quarter';
      case PackageType.sixMonth:
        return '/ 6 mo';
      case PackageType.lifetime:
        return '';
      default:
        return '';
    }
  }

  /// An optional highlight badge for [package] (annual plans read as the best
  /// value). Returns null when no badge applies.
  static String? packageBadge(Package package) {
    if (package.packageType == PackageType.annual) {
      return 'Best value';
    }
    if (package.packageType == PackageType.lifetime) {
      return 'One-time';
    }
    return null;
  }

  /// Human description of [package]'s introductory offer — e.g.
  /// "7 days free, then $24.99 / month". Null when the product has no offer.
  ///
  /// App Review requires the trial length *and* the price charged afterwards
  /// to be stated on the purchase screen. Deriving both from the store means
  /// the copy can never drift from what Apple actually charges.
  static String? packageOfferText(Package package) {
    final IntroductoryPrice? intro = package.storeProduct.introductoryPrice;
    if (intro == null) {
      return null;
    }
    final String period = _introPeriodLabel(intro);
    if (period.isEmpty) {
      return null;
    }
    final String duration = packageDuration(package);
    final String price = package.storeProduct.priceString;
    final String after = duration.isEmpty ? price : '$price $duration';
    if (intro.price == 0) {
      return '$period ${AppStrings.freeSuffix}, '
          '${AppStrings.thenPrefix} $after';
    }
    return '$period at ${intro.priceString}, '
        '${AppStrings.thenPrefix} $after';
  }

  /// Apple expresses a 7-day trial as "1 week", so weeks are rendered in days
  /// to match the wording customers expect.
  static String _introPeriodLabel(IntroductoryPrice intro) {
    final int n = intro.periodNumberOfUnits;
    switch (intro.periodUnit) {
      case PeriodUnit.day:
        return n == 1 ? '1 day' : '$n days';
      case PeriodUnit.week:
        return '${n * 7} days';
      case PeriodUnit.month:
        return n == 1 ? '1 month' : '$n months';
      case PeriodUnit.year:
        return n == 1 ? '1 year' : '$n years';
      case PeriodUnit.unknown:
        return '';
    }
  }

  /// Product identifiers the current user may still claim an intro offer for.
  ///
  /// Apple grants a trial once per subscription group, so advertising
  /// "7 days free" to someone who already used it would be misleading.
  /// `unknown` counts as eligible: the Test Store and Play cannot report a
  /// status, and suppressing the offer there would hide it during testing.
  Future<Set<String>> offerEligibleProductIds(List<Package> packages) async {
    if (!RevenueCatConfig.isConfigured || packages.isEmpty) {
      return <String>{};
    }
    try {
      final Map<String, IntroEligibility> result =
          await Purchases.checkTrialOrIntroductoryPriceEligibility(
            packages
                .map((Package p) => p.storeProduct.identifier)
                .toList(growable: false),
          );
      return result.entries
          .where(
            (MapEntry<String, IntroEligibility> e) =>
                e.value.status !=
                IntroEligibilityStatus.introEligibilityStatusIneligible,
          )
          .map((MapEntry<String, IntroEligibility> e) => e.key)
          .toSet();
    } catch (_) {
      // Eligibility is advisory; on failure let the store's own offer stand.
      return packages
          .map((Package p) => p.storeProduct.identifier)
          .toSet();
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
      case PurchasesErrorCode.productAlreadyPurchasedError:
        return 'You already own this subscription. Try Restore Purchases.';
      case PurchasesErrorCode.networkError:
        return 'Network error. Please check your connection and try again.';
      case PurchasesErrorCode.storeProblemError:
        return 'The app store had a problem. Please try again.';
      default:
        return 'Purchase could not be completed. Please try again.';
    }
  }
}

/// UI-friendly snapshot of the current user's active subscription.
class SubscriptionStatus {
  final bool isActive;
  final String productIdentifier;
  final String planLabel;
  final String priceString;
  final String durationLabel;
  final DateTime? expirationDate;
  final bool willRenew;
  final bool isLifetime;
  final bool isTrial;
  final Store store;

  const SubscriptionStatus({
    required this.isActive,
    required this.productIdentifier,
    required this.planLabel,
    required this.priceString,
    required this.durationLabel,
    required this.expirationDate,
    required this.willRenew,
    required this.isLifetime,
    required this.isTrial,
    required this.store,
  });
}

class PurchaseException implements Exception {
  final String message;
  const PurchaseException(this.message);

  @override
  String toString() => message;
}
