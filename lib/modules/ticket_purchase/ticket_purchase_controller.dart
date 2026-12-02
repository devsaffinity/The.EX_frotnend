import 'dart:async';

import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/ticket_doc.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_binding.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_screen.dart';
import 'package:get/get.dart';

/// Lists the published ticket catalog for the active event, streamed from
/// Firestore (`tickets`). Purchasing happens on the provider's external site.
class TicketPurchaseController extends GetxController {
  final RxList<TicketDoc> tickets = <TicketDoc>[].obs;
  final RxBool isLoading = true.obs;
  final RxBool hasError = false.obs;

  StreamSubscription<List<TicketDoc>>? _sub;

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
      tickets.clear();
      return;
    }
    _sub?.cancel();
    _sub = FirestoreService.to
        .tickets(eventId)
        .listen(
          (List<TicketDoc> list) {
            tickets.assignAll(list);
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

  void openTicketDetail(TicketDoc ticket) {
    Get.to(
      () => const TicketDetailScreen(),
      binding: TicketDetailBinding(),
      arguments: ticket,
    );
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}
