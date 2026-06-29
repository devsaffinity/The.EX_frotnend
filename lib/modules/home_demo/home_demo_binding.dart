import 'package:get/get.dart';
import 'package:gathera/modules/home_demo/home_demo_controller.dart';

class HomeDemoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeDemoController>(HomeDemoController.new);
  }
}
