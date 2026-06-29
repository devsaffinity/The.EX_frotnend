import 'package:get/get.dart';
import 'package:gathera/modules/speakers/speakers_controller.dart';

class SpeakersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SpeakersController>(SpeakersController.new);
  }
}
