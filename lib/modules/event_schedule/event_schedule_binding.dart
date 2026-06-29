import 'package:get/get.dart';
import 'package:gathera/modules/event_schedule/event_schedule_controller.dart';

class EventScheduleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EventScheduleController>(EventScheduleController.new);
  }
}
