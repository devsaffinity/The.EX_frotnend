import 'package:get/get.dart';
import 'package:gathera/routes/app_routes.dart';

class MembershipController extends GetxController {
  void onViewPlansTap() {
    Get.toNamed(AppRoutes.subscriptionPlansPage);
  }

  /// Skips the subscription onboarding and goes straight to home.
  void skipToHome() {
    Get.offAllNamed(AppRoutes.home);
  }
}
