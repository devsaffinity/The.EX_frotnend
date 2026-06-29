import 'package:get/get.dart';
import 'package:gathera/modules/updates/updates_controller.dart';

class UpdatesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UpdatesController>(UpdatesController.new);
  }
}
