import 'package:get/get.dart';
import 'package:gathera/modules/notification/notification_controller.dart';

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationController>(NotificationController.new);
  }
}
