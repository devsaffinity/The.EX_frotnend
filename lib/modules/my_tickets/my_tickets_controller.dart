import 'package:gathera/modules/event_schedule/event_schedule_binding.dart';
import 'package:gathera/modules/event_schedule/event_schedule_screen.dart';
import 'package:get/get.dart';

class MyTicketsController extends GetxController {
  void openEventSchedule() {
    Get.to(
      () => const EventScheduleScreen(),
      binding: EventScheduleBinding(),
    );
  }
}
