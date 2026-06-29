import 'package:gathera/modules/my_tickets/my_tickets_controller.dart';
import 'package:get/get.dart';

class MyTicketsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyTicketsController>(MyTicketsController.new);
  }
}
