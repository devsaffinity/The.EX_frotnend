import 'dart:async';

import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/modules/session_detail/session_detail_model.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:get/get.dart';

class SpeakerProfileController extends GetxController {
  final Rxn<SpeakerDoc> speaker = Rxn<SpeakerDoc>();
  final RxList<SessionDoc> sessions = <SessionDoc>[].obs;
  final RxBool isLoading = true.obs;

  // Fallback identity from navigation arguments, shown until the full document
  // loads (and when the speaker has no Firestore document).
  String fallbackName = 'Speaker';
  String fallbackRole = 'Guest Speaker';
  String fallbackImageUrl = '';

  String _speakerId = '';
  StreamSubscription<List<SessionDoc>>? _sessionsSub;

  String get displayName => speaker.value?.name ?? fallbackName;
  String get displayRole {
    final SpeakerDoc? s = speaker.value;
    if (s == null) {
      return fallbackRole;
    }
    return s.company.isEmpty ? s.role : '${s.role}, ${s.company}';
  }

  String get displayImageUrl => speaker.value?.avatar ?? fallbackImageUrl;

  @override
  void onInit() {
    super.onInit();
    final Map<String, dynamic>? args = Get.arguments as Map<String, dynamic>?;
    _speakerId = (args?['id'] as String?) ?? '';
    fallbackName = (args?['name'] as String?) ?? fallbackName;
    fallbackRole = (args?['role'] as String?) ?? fallbackRole;
    fallbackImageUrl = (args?['imageUrl'] as String?) ?? '';
    _load();
  }

  Future<void> _load() async {
    if (_speakerId.isNotEmpty) {
      speaker.value = await FirestoreService.to.speakerById(_speakerId);
    }
    // Sessions led by this speaker (match by id, falling back to name).
    _sessionsSub = FirestoreService.to.sessions().listen((List<SessionDoc> all) {
      sessions.assignAll(
        all.where((SessionDoc s) {
          if (_speakerId.isNotEmpty && s.speakerId == _speakerId) {
            return true;
          }
          return s.speaker.isNotEmpty && s.speaker == displayName;
        }).toList(),
      );
    });
    isLoading.value = false;
  }

  void onSessionTap(SessionDoc session) {
    final String location =
        session.location.isEmpty ? session.eventSchedule : session.location;
    Get.toNamed(
      AppRoutes.sessionDetail,
      arguments: SessionDetailModel(
        title: session.name,
        time: session.time,
        day: session.date,
        location: location,
        speakerName: displayName,
        speakerRole: displayRole,
        speakerImage: displayImageUrl,
        description: session.description,
        descriptionTwo: '',
      ),
    );
  }

  @override
  void onClose() {
    _sessionsSub?.cancel();
    super.onClose();
  }
}
