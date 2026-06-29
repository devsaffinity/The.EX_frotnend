import 'package:get/get.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_controller.dart';

class TicketDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TicketDetailController>(() => TicketDetailController());
  }
}
