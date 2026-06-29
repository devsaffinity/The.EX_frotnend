import 'package:get/get.dart';
import 'package:gathera/modules/session_detail/session_detail_model.dart';
import 'package:gathera/routes/app_routes.dart';

class SessionDetailController extends GetxController {
  late final SessionDetailModel session;

  @override
  void onInit() {
    super.onInit();
    session = Get.arguments as SessionDetailModel;
  }

  void onViewProfileTap() {
    Get.toNamed(
      AppRoutes.speakerProfile,
      arguments: <String, dynamic>{
        'id': session.speakerId,
        'name': session.speakerName,
        'role': session.speakerRole,
        'imageUrl': session.speakerImage,
      },
    );
  }
}
