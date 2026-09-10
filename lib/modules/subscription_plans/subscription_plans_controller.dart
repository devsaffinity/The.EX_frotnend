import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class SubscriptionPlansController extends GetxController {
  final RxInt selectedPlanIndex = 0.obs;
  final RxBool isLoading = true.obs;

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

  const SubscriptionPlanModel({
    required this.title,
    required this.price,
    required this.duration,
    this.isHighlighted = false,
    this.badge,
    this.package,
  });
}
