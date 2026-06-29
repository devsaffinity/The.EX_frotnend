import 'package:gathera/modules/saved_hotels/saved_hotels_controller.dart';
import 'package:get/get.dart';

class SavedHotelsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SavedHotelsController>(SavedHotelsController.new);
  }
}
