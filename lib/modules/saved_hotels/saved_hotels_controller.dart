import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_model.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_binding.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_screen.dart';
import 'package:gathera/modules/saved_hotels/saved_hotel_model.dart';
import 'package:get/get.dart';

class SavedHotelsController extends GetxController {
  final List<SavedHotelModel> hotels = const <SavedHotelModel>[
    SavedHotelModel(
      name: AppStrings.theGrandAlcott,
      imagePath: AppAssets.hotelBook2,
      price: AppStrings.hotelPriceOne,
      rating: AppStrings.hotelRatingOne,
      isFavorite: true,
    ),
    SavedHotelModel(
      name: AppStrings.amberResidences,
      imagePath: AppAssets.hotelBook1,
      price: AppStrings.hotelPriceOne,
      rating: AppStrings.hotelRatingOne,
      isFavorite: true,
    ),
  ];

  void openHotelDetail(SavedHotelModel hotel) {
    Get.to(
      () => const HotelDetailScreen(),
      binding: HotelDetailBinding(),
      arguments: HotelBookingModel(
        imagePath: hotel.imagePath,
        name: hotel.name,
        distance: AppStrings.nearVenue,
        price: hotel.price,
        rating: hotel.rating,
        amenities: const <String>[
          AppStrings.hotelAmenityWifi,
          AppStrings.hotelAmenityBreakfast,
          AppStrings.hotelAmenityShuttle,
        ],
        isLiked: hotel.isFavorite,
      ),
    );
  }
}
