import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/booking_link.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/hotel_doc.dart';
import 'package:gathera/data/money.dart';
import 'package:gathera/modules/event_schedule/event_schedule_binding.dart';
import 'package:gathera/modules/event_schedule/event_schedule_screen.dart';
import 'package:gathera/widgets/booking_review_dialog.dart';
import 'package:get/get.dart';

/// Hotel detail. No in-app reservation/payment: the user reviews the stay, then
/// is handed off to the provider's external `purchaseUrl`. Shows a Google map
/// with the stored event/hotel pins.
class HotelDetailController extends GetxController {
  late final HotelDoc hotel;
  final RxBool isOpening = false.obs;

  @override
  void onInit() {
    super.onInit();
    hotel = Get.arguments as HotelDoc;
  }

  String get nightlyLabel => hotel.hasValidPrice
      ? Money.format(hotel.nightlyPrice, hotel.currency)
      : '—';

  String get totalLabel => Money.format(hotel.baseTotal, hotel.currency);

  String get datesLabel {
    if (hotel.startDate.isEmpty || hotel.endDate.isEmpty) {
      return '';
    }
    return '${hotel.startDate} → ${hotel.endDate}';
  }

  void onBookNow() {
    if (!hotel.canBook) {
      _toast(AppStrings.hotelUnavailable, error: true);
      return;
    }
    Get.dialog<void>(
      BookingReviewDialog(
        title: AppStrings.reviewStay,
        itemName: hotel.name,
        priceLabel: '${AppStrings.total}: $totalLabel',
        detailLines: <String>[
          if (datesLabel.isNotEmpty) datesLabel,
          if (hotel.nights > 0)
            '${hotel.nights} ${hotel.nights == 1 ? AppStrings.night : AppStrings.nights}',
        ],
        actionLabel: AppStrings.bookNow,
        onConfirm: _openExternal,
      ),
      barrierDismissible: true,
    );
  }

  Future<void> _openExternal() async {
    if (Get.isDialogOpen ?? false) {
      Get.back<void>();
    }
    if (isOpening.value) {
      return;
    }
    isOpening.value = true;
    final bool launched = await BookingLink.open(hotel.bookingUrl);
    isOpening.value = false;
    if (!launched) {
      _toast(AppStrings.couldNotOpenBooking, error: true);
    }
  }

  Future<void> onViewEventDetails() async {
    final dynamic event = await FirestoreService.to.fetchEvent(hotel.eventId);
    if (event == null) {
      _toast(AppStrings.eventUnavailable, error: true);
      return;
    }
    Get.to(() => const EventScheduleScreen(), binding: EventScheduleBinding());
  }

  /// Opens the hotel (or event) location in the external Google Maps app — a
  /// reliable fallback when the inline map can't render.
  Future<void> openInMaps() async {
    final loc = hotel.hotelLocation ?? hotel.eventLocation;
    if (loc == null) {
      return;
    }
    try {
      await BookingLink.open(
        BookingLink.mapsFor(loc.latitude, loc.longitude).toString(),
      );
    } catch (_) {}
  }

  void _toast(String message, {bool error = false}) {
    Get.snackbar(
      AppStrings.hotel,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: error
          ? AppColors.softCoral
          : AppPalette.current.navyFill,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
  }
}
