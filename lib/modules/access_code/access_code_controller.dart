import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:get/get.dart';

class AccessCodeController extends GetxController {
  final RxInt selectedPathIndex = 0.obs;
  final RxBool isSaving = false.obs;

  void selectPath(int index) {
    selectedPathIndex.value = index;
    CommunityPathService.selectPath(index);
  }

  Future<void> onContinueTap() async {
    if (isSaving.value) {
      return;
    }
    isSaving.value = true;
    final int index = selectedPathIndex.value;
    CommunityPathService.selectPath(index);
    try {
      // Persist the role so the selection screen is only shown once.
      await FirestoreService.to.updateCurrentUser(<String, dynamic>{
        'communityPathIndex': index,
      });
    } catch (_) {
      // Proceed even if the write fails; the in-memory path is already set.
    } finally {
      if (!isClosed) {
        isSaving.value = false;
      }
    }
    // Already-subscribed users skip the subscription onboarding entirely.
    if (PurchaseService.to.isPremium.value) {
      Get.offAllNamed(AppRoutes.home);
    } else {
      Get.toNamed(AppRoutes.membershipPage);
    }
  }
}
