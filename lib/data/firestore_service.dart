import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/data/models/chat_message.dart';
import 'package:gathera/data/models/content_doc.dart';
import 'package:gathera/data/models/event_doc.dart';
import 'package:gathera/data/models/hotel_doc.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/data/models/ticket_doc.dart';
import 'package:gathera/data/models/update_doc.dart';
import 'package:get/get.dart';

/// Central access point for the seeded Firestore collections. Registered once
/// in `main()` via `Get.put(FirestoreService())` and resolved with
/// `Get.find<FirestoreService>()`.
class FirestoreService extends GetxService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static FirestoreService get to => Get.find<FirestoreService>();

  CollectionReference<Map<String, dynamic>> get _speakers =>
      _db.collection('speakers');
  CollectionReference<Map<String, dynamic>> get _events =>
      _db.collection('Event');
  CollectionReference<Map<String, dynamic>> get _sessions =>
      _db.collection('sessions');
  CollectionReference<Map<String, dynamic>> get _updates =>
      _db.collection('updates');
  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection('users');
  CollectionReference<Map<String, dynamic>> get _applicants =>
      _db.collection('applicant');
  CollectionReference<Map<String, dynamic>> get _hotels =>
      _db.collection('hotelBookings');
  CollectionReference<Map<String, dynamic>> get _tickets =>
      _db.collection('tickets');

  String? get currentUid => _auth.currentUser?.uid;

  /// Raw `applicant/{applicantId}` document data (the website-submitted form,
  /// which holds the applied event — MAN.EX / GAL.EX — used to derive the
  /// community path). Null when the id is empty or the doc is missing.
  Future<Map<String, dynamic>?> fetchApplicant(String applicantId) async {
    if (applicantId.isEmpty) {
      return null;
    }
    final DocumentSnapshot<Map<String, dynamic>> snap = await _applicants
        .doc(applicantId)
        .get();
    return snap.exists ? snap.data() : null;
  }

  // ---- Speakers ----------------------------------------------------------

  Stream<List<SpeakerDoc>> speakers() {
    return _speakers.snapshots().map(
      (QuerySnapshot<Map<String, dynamic>> q) =>
          q.docs.map(SpeakerDoc.fromSnap).toList(),
    );
  }

  Future<SpeakerDoc?> speakerById(String id) async {
    if (id.isEmpty) {
      return null;
    }
    final DocumentSnapshot<Map<String, dynamic>> snap = await _speakers
        .doc(id)
        .get();
    return snap.exists ? SpeakerDoc.fromSnap(snap) : null;
  }

  // ---- Events ------------------------------------------------------------

  Stream<List<EventDoc>> events() {
    return _events.snapshots().map(
      (QuerySnapshot<Map<String, dynamic>> q) =>
          q.docs.map(EventDoc.fromSnap).toList(),
    );
  }

  // ---- Sessions ----------------------------------------------------------

  Stream<List<SessionDoc>> sessions() {
    return _sessions.snapshots().map(
      (QuerySnapshot<Map<String, dynamic>> q) =>
          q.docs.map(SessionDoc.fromSnap).toList(),
    );
  }

  // ---- Updates -----------------------------------------------------------

  Stream<List<UpdateDoc>> updates() {
    return _updates.snapshots().map((QuerySnapshot<Map<String, dynamic>> q) {
      final List<UpdateDoc> list = q.docs.map(UpdateDoc.fromSnap).toList();
      // Newest first; pinned floats to the top.
      list.sort((UpdateDoc a, UpdateDoc b) {
        if (a.isPinned != b.isPinned) {
          return a.isPinned ? -1 : 1;
        }
        final DateTime da =
            a.effectiveDate ?? DateTime.fromMillisecondsSinceEpoch(0);
        final DateTime dbb =
            b.effectiveDate ?? DateTime.fromMillisecondsSinceEpoch(0);
        return dbb.compareTo(da);
      });
      return list;
    });
  }

  // ---- Hotel bookings & tickets (catalog) --------------------------------

  /// Published hotel catalog for [eventId], sorted locally (legacy `sortOrder`
  /// if present, then name/id) so records missing `sortOrder` aren't excluded.
  Stream<List<HotelDoc>> hotels(String eventId) {
    if (eventId.trim().isEmpty) {
      return Stream<List<HotelDoc>>.value(<HotelDoc>[]);
    }
    return _hotels
        .where('eventId', isEqualTo: eventId)
        .where('status', isEqualTo: 'Published')
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> q) {
          final List<HotelDoc> list = q.docs.map(HotelDoc.fromSnap).toList();
          list.sort(_bySortOrderThenName);
          return list;
        });
  }

  /// Published ticket catalog for [eventId], sorted locally.
  Stream<List<TicketDoc>> tickets(String eventId) {
    if (eventId.trim().isEmpty) {
      return Stream<List<TicketDoc>>.value(<TicketDoc>[]);
    }
    return _tickets
        .where('eventId', isEqualTo: eventId)
        .where('status', isEqualTo: 'Published')
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> q) {
          final List<TicketDoc> list = q.docs.map(TicketDoc.fromSnap).toList();
          list.sort((TicketDoc a, TicketDoc b) {
            final int byName = a.name.toLowerCase().compareTo(
              b.name.toLowerCase(),
            );
            return byName != 0 ? byName : a.id.compareTo(b.id);
          });
          return list;
        });
  }

  int _bySortOrderThenName(HotelDoc a, HotelDoc b) {
    final int byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
    return byName != 0 ? byName : a.id.compareTo(b.id);
  }

  // ---- Current user ------------------------------------------------------

  /// Streams the signed-in user's `users/{uid}` document, or null when there is
  /// no authenticated user / no matching document.
  Stream<AppUser?> currentUser() {
    final String? uid = currentUid;
    if (uid == null) {
      return Stream<AppUser?>.value(null);
    }
    return _users
        .doc(uid)
        .snapshots()
        .map(
          (DocumentSnapshot<Map<String, dynamic>> snap) =>
              snap.exists ? AppUser.fromSnap(snap) : null,
        );
  }

  Future<AppUser?> fetchCurrentUser() async {
    final String? uid = currentUid;
    if (uid == null) {
      return null;
    }
    final DocumentSnapshot<Map<String, dynamic>> snap = await _users
        .doc(uid)
        .get();
    return snap.exists ? AppUser.fromSnap(snap) : null;
  }

  /// The event the app is currently scoped to: the user's `selectedEventId`
  /// when set, otherwise the first available `Event` document. Empty when none.
  Future<String> activeEventId() async {
    final AppUser? user = await fetchCurrentUser();
    final String selected = user?.selectedEventId ?? '';
    try {
      final QuerySnapshot<Map<String, dynamic>> q = await _events.get();
      return EventDoc.currentId(
        selected,
        q.docs.map(EventDoc.fromSnap).toList(),
      );
    } catch (_) {
      // Could not read the events: keep the saved choice rather than none.
      return selected;
    }
  }

  /// One-shot fetch of an `Event/{eventId}` document (for the hotel/ticket
  /// "View Event Details" action). Null when missing/inaccessible.
  Future<EventDoc?> fetchEvent(String eventId) async {
    if (eventId.trim().isEmpty) {
      return null;
    }
    try {
      final DocumentSnapshot<Map<String, dynamic>> snap = await _events
          .doc(eventId)
          .get();
      return snap.exists ? EventDoc.fromSnap(snap) : null;
    } catch (_) {
      return null;
    }
  }

  /// Merges [data] into the signed-in user's `users/{uid}` document, stamping
  /// `updatedAt` with a server timestamp. No-op when not authenticated.
  Future<void> updateCurrentUser(Map<String, dynamic> data) async {
    final String? uid = currentUid;
    if (uid == null) {
      return;
    }
    await _users.doc(uid).set(<String, dynamic>{
      ...data,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // ---- Community safety: blocking and reporting ---------------------------

  /// Blocks [uid] for the signed-in user. Blocked members' messages are hidden
  /// from every channel, and the list is stored on the user document so it
  /// follows the account across devices.
  Future<void> blockUser(String uid) async {
    final String? me = currentUid;
    if (me == null || uid.isEmpty || uid == me) {
      return;
    }
    await _users.doc(me).set(<String, dynamic>{
      'blockedUserIds': FieldValue.arrayUnion(<String>[uid]),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  /// Reverses [blockUser].
  Future<void> unblockUser(String uid) async {
    final String? me = currentUid;
    if (me == null || uid.isEmpty) {
      return;
    }
    await _users.doc(me).set(<String, dynamic>{
      'blockedUserIds': FieldValue.arrayRemove(<String>[uid]),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  /// Fetches the user documents for [uids]. Used by the blocked list, which
  /// stores uids and needs names to show. Firestore caps `whereIn` at 30, and
  /// a blocked list that long is not worth paging.
  Future<List<AppUser>> usersByIds(List<String> uids) async {
    if (uids.isEmpty) {
      return const <AppUser>[];
    }
    final QuerySnapshot<Map<String, dynamic>> snap = await _users
        .where(FieldPath.documentId, whereIn: uids.take(30).toList())
        .get();
    return snap.docs.map(AppUser.fromSnap).toList();
  }

  /// Files a report against a message so the community team can review it.
  /// The message body is copied in, because the sender may delete it before
  /// a moderator looks.
  Future<void> reportMessage({
    required String channelId,
    required String messageId,
    required String reportedUid,
    required String reportedName,
    required String body,
    required String reason,
  }) async {
    await _db.collection('reports').add(<String, dynamic>{
      'channelId': channelId,
      'messageId': messageId,
      'reportedUid': reportedUid,
      'reportedName': reportedName,
      'body': body,
      'reason': reason,
      'reportedByUid': currentUid ?? '',
      'status': 'open',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Deletes the signed-in user's `users/{uid}` document. Called as part of
  /// in-app account deletion, before the Firebase Auth user itself is removed.
  /// No-op when not authenticated.
  Future<void> deleteCurrentUserDoc() async {
    final String? uid = currentUid;
    if (uid == null) {
      return;
    }
    await _users.doc(uid).delete();
  }

  // ---- Single-device session ("last login wins") -------------------------

  /// Writes the active-session fields onto `users/{uid}` (merged). Used when a
  /// device claims the account on login.
  Future<void> writeActiveSession(
    String uid, {
    required String sessionId,
    required String deviceId,
    required String platform,
  }) async {
    if (uid.isEmpty) {
      return;
    }
    await _users.doc(uid).set(<String, dynamic>{
      'activeSessionId': sessionId,
      'activeDeviceId': deviceId,
      'activePlatform': platform,
      'lastLoginAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  /// One-shot read of the current `activeSessionId` (empty string when unset).
  Future<String> readActiveSession(String uid) async {
    if (uid.isEmpty) {
      return '';
    }
    final DocumentSnapshot<Map<String, dynamic>> snap = await _users
        .doc(uid)
        .get();
    return (snap.data()?['activeSessionId'] ?? '').toString();
  }

  /// Streams the `activeSessionId` field for [uid] (empty string when unset).
  Stream<String> activeSessionStream(String uid) {
    return _users
        .doc(uid)
        .snapshots()
        .map(
          (DocumentSnapshot<Map<String, dynamic>> s) =>
              (s.data()?['activeSessionId'] ?? '').toString(),
        );
  }

  /// Clears the active session, but only if it still belongs to [sessionId], so
  /// a normal sign-out never wipes a newer device's claim. Best-effort.
  Future<void> clearActiveSessionIfMine(String uid, String sessionId) async {
    if (uid.isEmpty || sessionId.isEmpty) {
      return;
    }
    final DocumentReference<Map<String, dynamic>> ref = _users.doc(uid);
    try {
      await _db.runTransaction((Transaction tx) async {
        final DocumentSnapshot<Map<String, dynamic>> snap = await tx.get(ref);
        final String current = (snap.data()?['activeSessionId'] ?? '')
            .toString();
        if (current == sessionId) {
          tx.set(ref, <String, dynamic>{
            'activeSessionId': '',
          }, SetOptions(merge: true));
        }
      });
    } catch (_) {
      // Best-effort; ignore (e.g. offline).
    }
  }

  // ---- Community chat ----------------------------------------------------

  CollectionReference<Map<String, dynamic>> _channelMessages(String channelId) {
    return _db.collection('communities').doc(channelId).collection('messages');
  }

  /// Streams a channel's messages oldest-first for chat display.
  Stream<List<ChatMessage>> channelMessages(String channelId) {
    return _channelMessages(channelId)
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map(
          (QuerySnapshot<Map<String, dynamic>> q) =>
              q.docs.map(ChatMessage.fromSnap).toList(),
        );
  }

  /// Appends a message to [channelId] authored by the signed-in user. Supports
  /// plain text as well as `image`/`audio` messages with a [mediaUrl].
  Future<void> sendChannelMessage({
    required String channelId,
    required String senderName,
    String text = '',
    String type = 'text',
    String mediaUrl = '',
    int durationMs = 0,
  }) async {
    final String? uid = currentUid;
    if (uid == null) {
      return;
    }
    final bool isMedia = type != 'text';
    if (!isMedia && text.trim().isEmpty) {
      return;
    }
    await _channelMessages(channelId).add(<String, dynamic>{
      'senderId': uid,
      'senderName': senderName,
      'text': text.trim(),
      'type': type,
      'mediaUrl': mediaUrl,
      'durationMs': durationMs,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// All invited users — used to populate community member lists.
  Stream<List<AppUser>> users() {
    return _users.snapshots().map(
      (QuerySnapshot<Map<String, dynamic>> q) =>
          q.docs.map(AppUser.fromSnap).toList(),
    );
  }

  // ---- Favorites (users/{uid}/favorites/{sessionId}) ---------------------

  CollectionReference<Map<String, dynamic>> _favorites(String uid) =>
      _users.doc(uid).collection('favorites');

  /// Streams whether [sessionId] is favorited by the signed-in user.
  Stream<bool> isFavorite(String sessionId) {
    final String? uid = currentUid;
    if (uid == null || sessionId.isEmpty) {
      return Stream<bool>.value(false);
    }
    return _favorites(uid)
        .doc(sessionId)
        .snapshots()
        .map((DocumentSnapshot<Map<String, dynamic>> s) => s.exists);
  }

  /// Streams the signed-in user's favorited sessions as `sessionId -> saved data`.
  Stream<Map<String, Map<String, dynamic>>> favoriteSessions() {
    final String? uid = currentUid;
    if (uid == null) {
      return Stream<Map<String, Map<String, dynamic>>>.value(
        <String, Map<String, dynamic>>{},
      );
    }
    return _favorites(uid).snapshots().map(
      (QuerySnapshot<Map<String, dynamic>> q) => <String, Map<String, dynamic>>{
        for (final QueryDocumentSnapshot<Map<String, dynamic>> d in q.docs)
          d.id: d.data(),
      },
    );
  }

  /// Adds/removes a favorite session. Returns the new favorited state.
  Future<bool> toggleFavorite({
    required String sessionId,
    required Map<String, dynamic> data,
  }) async {
    final String? uid = currentUid;
    if (uid == null || sessionId.isEmpty) {
      return false;
    }
    final DocumentReference<Map<String, dynamic>> ref = _favorites(
      uid,
    ).doc(sessionId);
    final DocumentSnapshot<Map<String, dynamic>> snap = await ref.get();
    if (snap.exists) {
      await ref.delete();
      return false;
    }
    await ref.set(<String, dynamic>{
      ...data,
      'createdAt': FieldValue.serverTimestamp(),
    });
    return true;
  }

  // ---- Content library ---------------------------------------------------

  CollectionReference<Map<String, dynamic>> get _content =>
      _db.collection('content');

  CollectionReference<Map<String, dynamic>> _savedContent(String uid) =>
      _users.doc(uid).collection('savedContent');

  /// Streams all content articles, newest first.
  Stream<List<ContentDoc>> contents() {
    return _content.snapshots().map((QuerySnapshot<Map<String, dynamic>> q) {
      final List<ContentDoc> list = q.docs.map(ContentDoc.fromSnap).toList();
      list.sort((ContentDoc a, ContentDoc b) {
        final DateTime da =
            a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final DateTime db =
            b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return db.compareTo(da);
      });
      return list;
    });
  }

  /// One content item by id, or null when it no longer exists.
  Future<ContentDoc?> contentById(String id) async {
    if (id.isEmpty) {
      return null;
    }
    final DocumentSnapshot<Map<String, dynamic>> snap = await _content
        .doc(id)
        .get();
    return snap.exists ? ContentDoc.fromSnap(snap) : null;
  }

  /// Streams the signed-in user's saved content articles.
  Stream<List<ContentDoc>> savedContents() {
    final String? uid = currentUid;
    if (uid == null) {
      return Stream<List<ContentDoc>>.value(<ContentDoc>[]);
    }
    return _savedContent(uid).snapshots().map(
      (QuerySnapshot<Map<String, dynamic>> q) =>
          q.docs.map(ContentDoc.fromSavedSnap).toList(),
    );
  }

  /// Streams whether [contentId] is saved by the signed-in user.
  Stream<bool> isContentSaved(String contentId) {
    final String? uid = currentUid;
    if (uid == null || contentId.isEmpty) {
      return Stream<bool>.value(false);
    }
    return _savedContent(uid)
        .doc(contentId)
        .snapshots()
        .map((DocumentSnapshot<Map<String, dynamic>> s) => s.exists);
  }

  /// Adds/removes a saved content article. Returns the new saved state.
  Future<bool> toggleSaveContent(ContentDoc content) async {
    final String? uid = currentUid;
    if (uid == null || content.id.isEmpty) {
      return false;
    }
    final DocumentReference<Map<String, dynamic>> ref = _savedContent(
      uid,
    ).doc(content.id);
    final DocumentSnapshot<Map<String, dynamic>> snap = await ref.get();
    if (snap.exists) {
      await ref.delete();
      return false;
    }
    await ref.set(<String, dynamic>{
      ...content.toSavedMap(),
      'createdAt': FieldValue.serverTimestamp(),
    });
    return true;
  }

  // ---- Reminders (users/{uid}/reminders/{sessionId}) ---------------------

  /// Saves (or overwrites) a reminder for a session at [when].
  Future<void> setReminder({
    required String sessionId,
    required String title,
    required DateTime when,
    String location = '',
  }) async {
    final String? uid = currentUid;
    if (uid == null || sessionId.isEmpty) {
      return;
    }
    await _users
        .doc(uid)
        .collection('reminders')
        .doc(sessionId)
        .set(<String, dynamic>{
          'sessionId': sessionId,
          'title': title,
          'location': location,
          'remindAt': Timestamp.fromDate(when),
          'createdAt': FieldValue.serverTimestamp(),
        });
  }
}
