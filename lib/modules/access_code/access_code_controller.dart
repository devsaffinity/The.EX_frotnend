import 'package:get/get.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';

class AccessCodeController extends GetxController {
  final RxInt selectedPathIndex = 0.obs;

  void selectPath(int index) {
    selectedPathIndex.value = index;
    CommunityPathService.selectPath(index);
  }

  void onContinueTap() {
    CommunityPathService.selectPath(selectedPathIndex.value);
    Get.toNamed(AppRoutes.membershipPage);
  }
}
