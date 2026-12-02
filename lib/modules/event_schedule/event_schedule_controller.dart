import 'dart:async';

import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/event_doc.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/modules/session_detail/session_detail_model.dart';
import 'package:gathera/routes/app_nav.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';

class EventScheduleController extends GetxController {
  final RxInt selectedDayIndex = 0.obs;
  final RxInt currentNavIndex = 1.obs;
  final RxBool isLoading = true.obs;

  /// True only when this screen was pushed as a detail (e.g. from Home's
  /// "View Schedule"); false when reached via the bottom navigation tab, where
  /// no back button should appear.
  bool showBackButton = false;

  /// Featured event shown in the header (the user's selected event when known,
  /// otherwise the most recently created one).
  final Rxn<EventDoc> event = Rxn<EventDoc>();
  final RxList<SessionDoc> _allSessions = <SessionDoc>[].obs;
  final RxList<SpeakerDoc> _speakers = <SpeakerDoc>[].obs;
  final RxSet<String> favorites = <String>{}.obs;

  /// Decorative attendee avatars in the header cluster.
  final List<String> attendeeImages = const <String>[
    AppAssets.malePath,
    AppAssets.femalePath,
    AppAssets.speakerOne,
    AppAssets.speakerTwo,
  ];

  StreamSubscription<List<EventDoc>>? _eventsSub;
  StreamSubscription<List<SessionDoc>>? _sessionsSub;
  StreamSubscription<List<SpeakerDoc>>? _speakersSub;
  StreamSubscription<Map<String, Map<String, dynamic>>>? _favoritesSub;

  /// Distinct session dates, sorted ascending. Used to build the day tabs.
  List<String> get dayDates {
    final Set<String> dates = _allSessions
        .map((SessionDoc s) => s.date)
        .where((String d) => d.isNotEmpty)
        .toSet();
    final List<String> list = dates.toList()..sort();
    return list;
  }

  /// Sessions for the currently selected day (all sessions when no dates exist).
  List<SessionDoc> get visibleSessions {
    final List<String> days = dayDates;
    if (days.isEmpty) {
      return _allSessions;
    }
    final int index = selectedDayIndex.value.clamp(0, days.length - 1);
    final String date = days[index];
    return _allSessions.where((SessionDoc s) => s.date == date).toList();
  }

  @override
  void onInit() {
    super.onInit();
    showBackButton = Get.arguments == true;
    _eventsSub = FirestoreService.to.events().listen(_onEvents);
    _sessionsSub = FirestoreService.to.sessions().listen((List<SessionDoc> s) {
      // Only this user's track (GAL.EX / MAN.EX) plus shared sessions.
      _allSessions.assignAll(
        SessionDoc.forTrack(s, isMen: CommunityPathService.isMensPath),
      );
      isLoading.value = false;
    });
    _speakersSub = FirestoreService.to.speakers().listen(_speakers.assignAll);
    // The sessions this user has hearted (also shown under Saved Sessions).
    _favoritesSub = FirestoreService.to.favoriteSessions().listen((
      Map<String, Map<String, dynamic>> saved,
    ) {
      favorites.assignAll(saved.keys);
    });
  }

  Future<void> _onEvents(List<EventDoc> events) async {
    if (events.isEmpty) {
      event.value = null;
      return;
    }
    final String selectedId =
        (await FirestoreService.to.fetchCurrentUser())?.selectedEventId ?? '';
    EventDoc chosen = events.first;
    if (selectedId.isNotEmpty) {
      chosen = events.firstWhere(
        (EventDoc e) => e.id == selectedId,
        orElse: () => events.first,
      );
    } else {
      // Most recently created.
      events.sort((EventDoc a, EventDoc b) {
        final DateTime da =
            a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final DateTime db =
            b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return db.compareTo(da);
      });
      chosen = events.first;
    }
    event.value = chosen;
  }

  /// Resolves the speaker document for a session, matching by id then by name.
  SpeakerDoc? speakerFor(SessionDoc session) {
    for (final SpeakerDoc s in _speakers) {
      if (session.speakerId.isNotEmpty && s.id == session.speakerId) {
        return s;
      }
    }
    for (final SpeakerDoc s in _speakers) {
      if (session.speaker.isNotEmpty && s.name == session.speaker) {
        return s;
      }
    }
    return null;
  }

  bool isFavorite(String sessionId) => favorites.contains(sessionId);

  void selectDay(int index) {
    selectedDayIndex.value = index;
  }

  /// Hearts or un-hearts [session]. The heart is saved to the user's account,
  /// so the session shows under Saved Sessions and the heart stays filled.
  Future<void> toggleFavorite(SessionDoc session) async {
    if (FirestoreService.to.currentUid == null) {
      return;
    }
    final String id = session.id;
    final bool wasSaved = favorites.contains(id);
    // Show the change straight away; the database stream confirms it.
    if (wasSaved) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }
    try {
      await FirestoreService.to.toggleFavorite(
        sessionId: id,
        data: <String, dynamic>{
          'title': session.name,
          'location': session.location.isEmpty
              ? session.eventSchedule
              : session.location,
          'day': session.date,
          'time': session.displayTime,
          'speaker': session.speaker,
          'speakerId': session.speakerId,
        },
      );
    } catch (_) {
      // Could not save: put the heart back.
      if (wasSaved) {
        favorites.add(id);
      } else {
        favorites.remove(id);
      }
    }
  }

  void onNavTap(int index) {
    currentNavIndex.value = index;
    if (index == 0) {
      AppNav.backToHome();
    } else if (index == 2) {
      Get.offNamed(AppRoutes.community);
    } else if (index == 3) {
      Get.offNamed(AppRoutes.updatesPage);
    } else if (index == 4) {
      Get.offNamed(AppRoutes.profilePage);
    }
  }

  void onViewAllSpeakersTap() {
    Get.toNamed(AppRoutes.speakers);
  }

  void onSessionTap(SessionDoc session) {
    final SpeakerDoc? sp = speakerFor(session);
    final String role = sp == null
        ? ''
        : (sp.company.isEmpty ? sp.role : '${sp.role}, ${sp.company}');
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
        speakerName: session.speaker.isEmpty
            ? (sp?.name ?? '')
            : session.speaker,
        speakerRole: role,
        speakerImage: sp?.avatar ?? '',
        speakerId: sp?.id ?? session.speakerId,
        sessionId: session.id,
        tag: event.value?.type ?? '',
        description: session.description,
        descriptionTwo: '',
      ),
    );
  }

  void onSpeakerTap(SessionDoc session) {
    final SpeakerDoc? sp = speakerFor(session);
    Get.toNamed(
      AppRoutes.speakerProfile,
      arguments: <String, dynamic>{
        'id': sp?.id ?? session.speakerId,
        'name': session.speaker.isEmpty ? (sp?.name ?? '') : session.speaker,
        'role': sp?.role ?? '',
        'imageUrl': sp?.avatar ?? '',
      },
    );
  }

  @override
  void onClose() {
    _eventsSub?.cancel();
    _sessionsSub?.cancel();
    _speakersSub?.cancel();
    _favoritesSub?.cancel();
    super.onClose();
  }
}
