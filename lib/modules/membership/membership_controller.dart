import 'package:get/get.dart';
import 'package:gathera/routes/app_routes.dart';

class MembershipController extends GetxController {
  void onViewPlansTap() {
    Get.toNamed(AppRoutes.subscriptionPlansPage);
  }
}
