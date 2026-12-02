import 'dart:async';

import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/hotel_doc.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_binding.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_screen.dart';
import 'package:get/get.dart';

/// Lists the published hotel catalog for the active event, streamed from
/// Firestore (`hotelBookings`). No in-app reservations are created here.
class HotelBookingController extends GetxController {
  final RxList<HotelDoc> hotels = <HotelDoc>[].obs;
  final RxBool isLoading = true.obs;
  final RxBool hasError = false.obs;

  StreamSubscription<List<HotelDoc>>? _sub;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    isLoading.value = true;
    hasError.value = false;
    final String eventId = await FirestoreService.to.activeEventId();
    if (eventId.isEmpty) {
      isLoading.value = false;
      hotels.clear();
      return;
    }
    _sub?.cancel();
    _sub = FirestoreService.to
        .hotels(eventId)
        .listen(
          (List<HotelDoc> list) {
            hotels.assignAll(list);
            isLoading.value = false;
            hasError.value = false;
          },
          onError: (Object _) {
            isLoading.value = false;
            hasError.value = true;
          },
        );
  }

  Future<void> retry() => _load();

  void openHotelDetail(HotelDoc hotel) {
    Get.to(
      () => const HotelDetailScreen(),
      binding: HotelDetailBinding(),
      arguments: hotel,
    );
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}
