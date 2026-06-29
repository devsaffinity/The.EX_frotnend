import 'package:get/get.dart';
import 'package:gathera/modules/community/community_controller.dart';

class CommunityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CommunityController>(CommunityController.new);
  }
}
