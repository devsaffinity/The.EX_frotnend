import 'package:get/get.dart';
import 'package:gathera/modules/session_detail/session_detail_controller.dart';

class SessionDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SessionDetailController>(SessionDetailController.new);
  }
}
