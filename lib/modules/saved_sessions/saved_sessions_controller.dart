import 'dart:async';

import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/modules/saved_sessions/saved_session_model.dart';
import 'package:get/get.dart';

/// The sessions the signed-in attendee hearted from the THE.EX schedule.
///
/// Each favorite is looked up in the live `sessions` collection, so only real
/// schedule sessions are listed (a favorite whose session no longer exists is
/// left out), with the current time, place and speaker.
class SavedSessionsController extends GetxController {
  final RxList<SavedSessionModel> sessions = <SavedSessionModel>[].obs;
  final RxBool isLoading = true.obs;

  Set<String> _favoriteIds = <String>{};
  List<SessionDoc> _all = const <SessionDoc>[];
  List<SpeakerDoc> _speakers = const <SpeakerDoc>[];
  bool _gotFavorites = false;
  bool _gotSessions = false;
  final List<StreamSubscription<dynamic>> _subs =
      <StreamSubscription<dynamic>>[];

  /// Data sources, overridable for tests.
  Stream<Map<String, Map<String, dynamic>>> watchFavorites() =>
      FirestoreService.to.favoriteSessions();
  Stream<List<SessionDoc>> watchSessions() => FirestoreService.to.sessions();
  Stream<List<SpeakerDoc>> watchSpeakers() => FirestoreService.to.speakers();

  @override
  void onInit() {
    super.onInit();
    _subs.add(
      watchFavorites().listen((Map<String, Map<String, dynamic>> saved) {
        _favoriteIds = saved.keys.toSet();
        _gotFavorites = true;
        _rebuild();
      }),
    );
    _subs.add(
      watchSessions().listen((List<SessionDoc> all) {
        _all = all;
        _gotSessions = true;
        _rebuild();
      }),
    );
    _subs.add(
      watchSpeakers().listen((List<SpeakerDoc> speakers) {
        _speakers = speakers;
        _rebuild();
      }),
    );
  }

  void _rebuild() {
    if (!_gotFavorites || !_gotSessions) {
      return;
    }
    sessions.assignAll(build(_favoriteIds, _all, _speakers));
    isLoading.value = false;
  }

  /// The saved list: favorites that are real sessions, each session once,
  /// earliest first.
  static List<SavedSessionModel> build(
    Set<String> favoriteIds,
    List<SessionDoc> all,
    List<SpeakerDoc> speakers,
  ) {
    final Map<String, SessionDoc> byId = <String, SessionDoc>{
      for (final SessionDoc s in all) s.id: s,
    };
    final Set<String> seen = <String>{};
    final List<SessionDoc> picked = <SessionDoc>[];
    for (final String id in favoriteIds) {
      final SessionDoc? s = byId[id];
      // A shared session is stored once per track: list it once.
      if (s != null && seen.add(s.dedupeKey)) {
        picked.add(s);
      }
    }
    picked.sort((SessionDoc a, SessionDoc b) {
      final int byDate = a.date.compareTo(b.date);
      if (byDate != 0) {
        return byDate;
      }
      final int byTime = a.startMinutes.compareTo(b.startMinutes);
      return byTime != 0 ? byTime : a.name.compareTo(b.name);
    });
    return picked.map((SessionDoc s) {
      final SpeakerDoc? sp = SpeakerDoc.forSession(speakers, s);
      final String role = sp == null
          ? ''
          : (sp.company.isEmpty ? sp.role : '${sp.role}, ${sp.company}');
      return SavedSessionModel(
        sessionId: s.id,
        title: s.name,
        speaker: s.speaker.isEmpty ? (sp?.name ?? '') : s.speaker,
        role: role,
        imageUrl: sp?.avatar ?? '',
        dayLabel: s.dayLabel,
        time: s.displayTime,
        venue: s.location.isEmpty ? s.eventSchedule : s.location,
      );
    }).toList();
  }

  /// Removes a session from the saved list (un-hearts it).
  Future<void> unsave(SavedSessionModel session) {
    return FirestoreService.to.toggleFavorite(
      sessionId: session.sessionId,
      data: const <String, dynamic>{},
    );
  }

  @override
  void onClose() {
    for (final StreamSubscription<dynamic> s in _subs) {
      s.cancel();
    }
    super.onClose();
  }
}
