import 'package:get/get.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_controller.dart';

class TicketPurchaseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TicketPurchaseController>(() => TicketPurchaseController());
  }
}
