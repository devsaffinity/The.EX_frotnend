import 'package:get/get.dart';
import 'package:gathera/modules/group_detail/group_detail_controller.dart';

class GroupDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GroupDetailController>(GroupDetailController.new);
  }
}
