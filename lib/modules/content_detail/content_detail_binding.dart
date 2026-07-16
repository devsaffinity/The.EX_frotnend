import 'package:gathera/modules/content_detail/content_detail_controller.dart';
import 'package:get/get.dart';

class ContentDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ContentDetailController>(ContentDetailController.new);
  }
}
