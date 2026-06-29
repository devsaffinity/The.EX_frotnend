import 'package:gathera/modules/subscription/subscription_controller.dart';
import 'package:get/get.dart';

class SubscriptionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubscriptionController>(SubscriptionController.new);
  }
}
