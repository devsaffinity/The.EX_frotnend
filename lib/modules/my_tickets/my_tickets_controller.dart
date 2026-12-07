import 'package:gathera/modules/ticket_purchase/ticket_purchase_binding.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_screen.dart';
import 'package:get/get.dart';

class MyTicketsController extends GetxController {
  /// Tickets are bought on the provider's own site, so the app holds no
  /// purchase records. This opens the real ticket list instead.
  void openTickets() {
    Get.to(
      () => const TicketPurchaseScreen(),
      binding: TicketPurchaseBinding(),
    );
  }
}
