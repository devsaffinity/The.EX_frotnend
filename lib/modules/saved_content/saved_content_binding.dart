import 'package:gathera/modules/saved_content/saved_content_controller.dart';
import 'package:get/get.dart';

class SavedContentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SavedContentController>(SavedContentController.new);
  }
}
