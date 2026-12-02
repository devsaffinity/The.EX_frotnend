import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class SubscriptionPlansController extends GetxController {
  final RxInt selectedPlanIndex = 0.obs;
  final RxBool isLoading = true.obs;
  final RxBool isRestoring = false.obs;

  /// Real, purchasable plans loaded from the current RevenueCat offering.
  final RxList<SubscriptionPlanModel> plans = <SubscriptionPlanModel>[].obs;

  /// Static marketing bullet points shown on each plan card.
  final List<String> features = const <String>[
    AppStrings.planFeatureCommunity,
    AppStrings.planFeatureLibrary,
    AppStrings.planFeatureCalls,
  ];

  @override
  void onInit() {
    super.onInit();
    // Reachable both from onboarding and from Profile → "Change Plan", so we
    // don't gate on premium here (onboarding already skips subscribed users in
    // AccessCodeController; a subscriber may legitimately open this to switch
    // plans).
    _load();
  }

  Future<void> _load() async {
    isLoading.value = true;
    final List<Package> packages = await PurchaseService.to.fetchPackages();
    // Only advertise an intro offer to users Apple would actually grant it to.
    final Set<String> eligible = await PurchaseService.to
        .offerEligibleProductIds(packages);
    plans.assignAll(
      packages
          .map(
            (Package p) => SubscriptionPlanModel(
              title: PurchaseService.packageTitle(p),
              price: p.storeProduct.priceString,
              duration: PurchaseService.packageDuration(p),
              badge: PurchaseService.packageBadge(p),
              isHighlighted: p.packageType == PackageType.annual,
              package: p,
              offerText: eligible.contains(p.storeProduct.identifier)
                  ? PurchaseService.packageOfferText(p)
                  : null,
            ),
          )
          .toList(),
    );
    if (plans.isNotEmpty) {
      // Default to the highlighted (best-value) plan when present.
      final int highlighted = plans.indexWhere(
        (SubscriptionPlanModel p) => p.isHighlighted,
      );
      selectedPlanIndex.value = highlighted >= 0 ? highlighted : 0;
    }
    isLoading.value = false;
  }

  void selectPlan(int index) {
    selectedPlanIndex.value = index;
  }

  void onSubscribeNowTap() {
    if (plans.isEmpty) {
      return;
    }
    Get.toNamed(
      AppRoutes.planDetailPage,
      arguments: plans[selectedPlanIndex.value],
    );
  }

  /// Re-applies a subscription bought on another device or a reinstall.
  /// App Review requires this to be reachable from the purchase screen.
  Future<void> restore() async {
    if (isRestoring.value) {
      return;
    }
    isRestoring.value = true;
    final bool unlocked = await PurchaseService.to.restore();
    if (!isClosed) {
      isRestoring.value = false;
    }
    if (unlocked) {
      _toast(AppStrings.purchasesRestored);
      Get.offAllNamed(AppRoutes.home);
    } else {
      _toast(AppStrings.noActiveSubscription, error: true);
    }
  }

  /// Opens the in-app Terms & Privacy screen linked from the purchase screen.
  void openLegal() => Get.toNamed(AppRoutes.legalPolicies);

  void _toast(String message, {bool error = false}) {
    Get.snackbar(
      AppStrings.subscriptionPlans,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: error
          ? AppColors.softCoral
          : AppPalette.current.navyFill,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  void skipToHome() {
    Get.offAllNamed(AppRoutes.home);
  }
}

class SubscriptionPlanModel {
  final String title;
  final String price;
  final String duration;
  final bool isHighlighted;
  final String? badge;

  /// The RevenueCat package this plan purchases. Null only for the legacy
  /// hardcoded fallback (kept so old references still compile).
  final Package? package;

  /// Store-derived intro offer copy (e.g. "7 days free, then $24.99 / month"),
  /// or null when the product has no offer or the user isn't eligible.
  final String? offerText;

  const SubscriptionPlanModel({
    required this.title,
    required this.price,
    required this.duration,
    this.isHighlighted = false,
    this.badge,
    this.package,
    this.offerText,
  });
}
