import 'package:gathera/modules/content_list/content_list_controller.dart';
import 'package:get/get.dart';

class ContentListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ContentListController>(ContentListController.new);
  }
}
