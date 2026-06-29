import 'package:get/get.dart';
import 'package:gathera/modules/community_chat/community_chat_controller.dart';

class CommunityChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CommunityChatController>(CommunityChatController.new);
  }
}
