import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/data/models/chat_message.dart';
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
}
