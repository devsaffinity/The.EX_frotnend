import 'package:get/get.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_binding.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_screen.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_model.dart';

class HotelBookingController extends GetxController {
  final RxList<HotelBookingModel> hotels = <HotelBookingModel>[
    HotelBookingModel(
      imagePath: AppAssets.hotelBook1,
      name: AppStrings.serenHotel,
      distance: AppStrings.hotelDistanceOne,
      price: AppStrings.hotelPriceOne,
      rating: AppStrings.hotelRatingOne,
      amenities: <String>[
        AppStrings.hotelAmenityWifi,
        AppStrings.hotelAmenityBreakfast,
        AppStrings.hotelAmenityShuttle,
      ],
    ),
    HotelBookingModel(
      imagePath: AppAssets.hotelBook2,
      name: AppStrings.novaSuites,
      distance: AppStrings.hotelDistanceTwo,
      price: AppStrings.hotelPriceTwo,
      rating: AppStrings.hotelRatingTwo,
      amenities: <String>[
        AppStrings.hotelAmenityWifi,
        AppStrings.hotelAmenityBreakfast,
        AppStrings.hotelAmenityShuttle,
      ],
    ),
  ].obs;

  void openHotelDetail(HotelBookingModel hotel) {
    Get.to(
      () => const HotelDetailScreen(),
      binding: HotelDetailBinding(),
      arguments: hotel,
    );
  }

  void toggleLike(int index) {
    hotels[index].isLiked = !hotels[index].isLiked;
    hotels.refresh();
  }
}
