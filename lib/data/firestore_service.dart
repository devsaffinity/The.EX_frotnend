import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/data/models/chat_message.dart';
import 'package:gathera/data/models/content_doc.dart';
import 'package:gathera/data/models/event_doc.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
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

  String? get currentUid => _auth.currentUser?.uid;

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
