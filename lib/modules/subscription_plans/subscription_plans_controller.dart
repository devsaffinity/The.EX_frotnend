import 'package:get/get.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/routes/app_routes.dart';

class SubscriptionPlansController extends GetxController {
  final RxInt selectedPlanIndex = 0.obs;

  final List<SubscriptionPlanModel> plans = const <SubscriptionPlanModel>[
    SubscriptionPlanModel(
      title: AppStrings.monthlyPlan,
      price: AppStrings.monthlyPrice,
      duration: AppStrings.perMonth,
      isHighlighted: true,
    ),
    SubscriptionPlanModel(
      title: AppStrings.quarterlyPlan,
      price: AppStrings.quarterlyPrice,
      duration: AppStrings.perQuarter,
    ),
    SubscriptionPlanModel(
      title: AppStrings.yearlyPlan,
      price: AppStrings.yearlyPrice,
      duration: AppStrings.perYear,
      badge: AppStrings.popular,
    ),
  ];

  final List<String> features = const <String>[
    AppStrings.planFeatureCommunity,
    AppStrings.planFeatureLibrary,
    AppStrings.planFeatureCalls,
    AppStrings.planFeatureCommunity,
  ];

  void selectPlan(int index) {
    selectedPlanIndex.value = index;
  }

  void onSubscribeNowTap() {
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

  const SubscriptionPlanModel({
    required this.title,
    required this.price,
    required this.duration,
    this.isHighlighted = false,
    this.badge,
  });
}
