import 'package:get/get.dart';
import 'package:gathera/modules/speaker_profile/speaker_profile_controller.dart';

class SpeakerProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SpeakerProfileController>(SpeakerProfileController.new);
  }
}
