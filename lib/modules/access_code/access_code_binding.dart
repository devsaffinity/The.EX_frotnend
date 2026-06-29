import 'package:get/get.dart';
import 'package:gathera/modules/access_code/access_code_controller.dart';

class AccessCodeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AccessCodeController>(AccessCodeController.new);
  }
}
