import 'package:get/get.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_controller.dart';

class HotelBookingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HotelBookingController>(() => HotelBookingController());
  }
}
