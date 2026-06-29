import 'package:get/get.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_controller.dart';

class HotelDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HotelDetailController>(() => HotelDetailController());
  }
}
