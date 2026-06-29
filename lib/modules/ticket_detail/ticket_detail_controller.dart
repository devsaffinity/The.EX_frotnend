import 'package:get/get.dart';
import 'package:gathera/modules/event_schedule/event_schedule_binding.dart';
import 'package:gathera/modules/event_schedule/event_schedule_screen.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_model.dart';
import 'package:gathera/widgets/purchase_status_dialog.dart';

class TicketDetailController extends GetxController {
  late final TicketPurchaseModel ticket;

  @override
  void onInit() {
    super.onInit();
    ticket = Get.arguments as TicketPurchaseModel;
  }

  void onPurchaseTap() {
    Get.dialog<void>(
      ContinuePaymentDialog(onContinue: _showCheckingStatus),
      barrierDismissible: true,
    );
  }

  void _showCheckingStatus() {
    Get.back<void>();
    Get.dialog<void>(
      const CheckingPaymentDialog(),
      barrierDismissible: false,
    );
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (Get.isDialogOpen ?? false) {
        Get.back<void>();
      }
      Get.dialog<void>(
        PurchaseConfirmedDialog(onViewEventDetails: _openEventDetails),
        barrierDismissible: true,
      );
    });
  }

  void showPurchaseFailed() {
    if (Get.isDialogOpen ?? false) {
      Get.back<void>();
    }
    Get.dialog<void>(
      PurchaseFailedDialog(onTryAgain: _showCheckingStatus),
      barrierDismissible: true,
    );
  }

  void _openEventDetails() {
    if (Get.isDialogOpen ?? false) {
      Get.back<void>();
    }
    Get.to(
      () => const EventScheduleScreen(),
      binding: EventScheduleBinding(),
    );
  }
}
