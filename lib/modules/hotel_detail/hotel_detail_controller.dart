import 'package:get/get.dart';
import 'package:gathera/modules/event_schedule/event_schedule_binding.dart';
import 'package:gathera/modules/event_schedule/event_schedule_screen.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_model.dart';
import 'package:gathera/widgets/hotel_booking_status_dialog.dart';

class HotelDetailController extends GetxController {
  late final HotelBookingModel hotel;

  @override
  void onInit() {
    super.onInit();
    hotel = Get.arguments as HotelBookingModel;
  }

  void onBookNowTap() {
    Get.dialog<void>(
      ContinueBookingDialog(onContinue: _showCheckingBookingStatus),
      barrierDismissible: true,
    );
  }

  void _showCheckingBookingStatus() {
    Get.back<void>();
    Get.dialog<void>(
      const CheckingBookingDialog(),
      barrierDismissible: false,
    );
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (Get.isDialogOpen ?? false) {
        Get.back<void>();
      }
      Get.dialog<void>(
        HotelBookingConfirmedDialog(onViewEventDetails: _openEventDetails),
        barrierDismissible: true,
      );
    });
  }

  void showBookingFailed() {
    if (Get.isDialogOpen ?? false) {
      Get.back<void>();
    }
    Get.dialog<void>(
      HotelBookingFailedDialog(onTryAgain: _showCheckingBookingStatus),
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
