import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/booking_link.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/ticket_doc.dart';
import 'package:gathera/data/money.dart';
import 'package:gathera/modules/event_schedule/event_schedule_binding.dart';
import 'package:gathera/modules/event_schedule/event_schedule_screen.dart';
import 'package:gathera/widgets/booking_review_dialog.dart';
import 'package:get/get.dart';

/// Ticket detail. No in-app payment: the user reviews the selection, then is
/// handed off to the provider's external `purchaseUrl`.
class TicketDetailController extends GetxController {
  late final TicketDoc ticket;
  final RxBool isOpening = false.obs;

  @override
  void onInit() {
    super.onInit();
    ticket = Get.arguments as TicketDoc;
  }

  String get priceLabel => Money.format(ticket.price, ticket.currency);

  /// Review then open the external purchase page.
  void onContinueToPayment() {
    if (!ticket.canPurchase) {
      _toast(AppStrings.ticketUnavailable, error: true);
      return;
    }
    Get.dialog<void>(
      BookingReviewDialog(
        title: AppStrings.reviewSelection,
        itemName: ticket.name,
        priceLabel: priceLabel,
        actionLabel: AppStrings.continueToPayment,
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
    final bool launched = await BookingLink.open(ticket.purchaseUrl);
    isOpening.value = false;
    if (!launched) {
      _toast(AppStrings.couldNotOpenPurchase, error: true);
    }
  }

  Future<void> onViewEventDetails() async {
    final dynamic event = await FirestoreService.to.fetchEvent(ticket.eventId);
    if (event == null) {
      _toast(AppStrings.eventUnavailable, error: true);
      return;
    }
    Get.to(() => const EventScheduleScreen(), binding: EventScheduleBinding());
  }

  Future<void> onShare() => _openOptional(ticket.shareUrl);
  Future<void> onSupport() => _openOptional(ticket.supportUrl);

  Future<void> _openOptional(String url) async {
    final bool launched = await BookingLink.open(url);
    if (!launched) {
      _toast(AppStrings.couldNotOpenLink, error: true);
    }
  }

  void _toast(String message, {bool error = false}) {
    Get.snackbar(
      AppStrings.ticket,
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
