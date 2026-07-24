import 'package:gathera/modules/paywall/paywall_controller.dart';
import 'package:get/get.dart';

class PaywallBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaywallController>(PaywallController.new);
  }
}
