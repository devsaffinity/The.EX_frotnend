import 'dart:async';

import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:get/get.dart';

class SpeakersController extends GetxController {
  final List<String> menuItems = const <String>[
    AppStrings.viewEventSchedule,
    AppStrings.viewAllSessions,
    AppStrings.hideSpeaker,
    AppStrings.report,
  ];

  final RxList<SpeakerDoc> speakers = <SpeakerDoc>[].obs;
  final RxBool isLoading = true.obs;
  StreamSubscription<List<SpeakerDoc>>? _sub;

  @override
  void onInit() {
    super.onInit();
    _sub = FirestoreService.to.speakers().listen(
      (List<SpeakerDoc> data) {
        speakers.assignAll(data);
        isLoading.value = false;
      },
      onError: (Object _) => isLoading.value = false,
    );
  }

  void onMenuSelected(String value) {
    if (value == AppStrings.viewEventSchedule) {
      Get.toNamed(AppRoutes.eventSchedule);
    }
  }

  void onViewProfileTap(SpeakerDoc speaker) {
    Get.toNamed(
      AppRoutes.speakerProfile,
      arguments: <String, dynamic>{
        'id': speaker.id,
        'name': speaker.name,
        'role': speaker.role,
        'imageUrl': speaker.avatar,
      },
    );
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}
