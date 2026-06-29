import 'package:gathera/modules/saved_sessions/saved_sessions_controller.dart';
import 'package:get/get.dart';

class SavedSessionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SavedSessionsController>(SavedSessionsController.new);
  }
}
