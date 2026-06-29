import 'package:get/get.dart';
import 'package:gathera/modules/update_detail/update_detail_controller.dart';

class UpdateDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UpdateDetailController>(UpdateDetailController.new);
  }
}
