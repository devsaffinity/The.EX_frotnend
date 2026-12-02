import 'dart:async';

import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/content_doc.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/modules/session_detail/session_detail_model.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class SpeakerProfileController extends GetxController {
  final Rxn<SpeakerDoc> speaker = Rxn<SpeakerDoc>();
  final RxList<SessionDoc> sessions = <SessionDoc>[].obs;
  final RxList<ContentDoc> contents = <ContentDoc>[].obs;
  final RxBool isLoading = true.obs;

  // Fallback identity from navigation arguments, shown until the full document
  // loads (and when the speaker has no Firestore document).
  String fallbackName = 'Speaker';
  String fallbackRole = 'Guest Speaker';
  String fallbackImageUrl = '';

  String _speakerId = '';
  StreamSubscription<List<SessionDoc>>? _sessionsSub;
  StreamSubscription<List<ContentDoc>>? _contentsSub;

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
    _sessionsSub = FirestoreService.to.sessions().listen((
      List<SessionDoc> all,
    ) {
      sessions.assignAll(
        SessionDoc.forTrack(all, isMen: CommunityPathService.isMensPath).where((
          SessionDoc s,
        ) {
          if (_speakerId.isNotEmpty && s.speakerId == _speakerId) {
            return true;
          }
          return s.speaker.isNotEmpty && s.speaker == displayName;
        }).toList(),
      );
    });
    // Content articles authored by this speaker (match by id, then name).
    _contentsSub = FirestoreService.to.contents().listen((
      List<ContentDoc> all,
    ) {
      contents.assignAll(
        all.where((ContentDoc c) {
          if (_speakerId.isNotEmpty && c.speakerId == _speakerId) {
            return true;
          }
          return c.speaker.isNotEmpty &&
              c.speaker.toLowerCase() == displayName.toLowerCase();
        }).toList(),
      );
    });
    isLoading.value = false;
  }

  void onContentTap(ContentDoc content) {
    Get.toNamed(AppRoutes.contentDetail, arguments: content);
  }

  bool get hasLinkedin => (speaker.value?.linkedin ?? '').isNotEmpty;
  bool get hasTwitter => (speaker.value?.twitter ?? '').isNotEmpty;

  Future<void> share() async {
    final SpeakerDoc? s = speaker.value;
    final StringBuffer buffer = StringBuffer()
      ..writeln(displayName)
      ..writeln(displayRole);
    if (s != null && s.bio.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(s.bio);
    }
    if (s != null && s.linkedin.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(s.linkedin);
    }
    await SharePlus.instance.share(ShareParams(text: buffer.toString().trim()));
  }

  Future<void> openLinkedin() => _open(speaker.value?.linkedin);
  Future<void> openTwitter() => _open(speaker.value?.twitter);

  Future<void> _open(String? url) async {
    if (url == null || url.isEmpty) {
      return;
    }
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void onSessionTap(SessionDoc session) {
    final String location = session.location.isEmpty
        ? session.eventSchedule
        : session.location;
    Get.toNamed(
      AppRoutes.sessionDetail,
      arguments: SessionDetailModel(
        title: session.name,
        time: session.displayTime,
        day: session.date,
        location: location,
        speakerName: displayName,
        speakerRole: displayRole,
        speakerImage: displayImageUrl,
        speakerId: _speakerId,
        sessionId: session.id,
        description: session.description,
        descriptionTwo: '',
      ),
    );
  }

  @override
  void onClose() {
    _sessionsSub?.cancel();
    _contentsSub?.cancel();
    super.onClose();
  }
}
