import 'package:get/get.dart';
import 'package:gathera/modules/subscription_plans/subscription_plans_controller.dart';

class SubscriptionPlansBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SubscriptionPlansController());
  }
}
