// ignore_for_file: subtype_of_sealed_class
// Test-only: a stand-in for FirestoreService that serves the LIVE documents
// fetched into a folder (events, sessions, speakers, updates, tickets,
// hotelBookings, content) and a synthetic test attendee, so real screens can be
// rendered without Firebase.
import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_service.dart';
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

dynamic _decode(dynamic v) {
  if (v is! Map || v.isEmpty) return v;
  final String k = v.keys.first as String;
  final dynamic x = v[k];
  switch (k) {
    case 'integerValue':
      return int.parse('$x');
    case 'doubleValue':
      return (x as num).toDouble();
    case 'timestampValue':
      return DateTime.parse(x as String);
    case 'nullValue':
      return null;
    case 'arrayValue':
      return ((x as Map)['values'] as List<dynamic>? ?? <dynamic>[])
          .map(_decode)
          .toList();
    case 'mapValue':
      return <String, dynamic>{
        for (final MapEntry<String, dynamic> e
            in ((x as Map)['fields'] as Map<String, dynamic>? ??
                    <String, dynamic>{})
                .entries)
          e.key: _decode(e.value),
      };
    default:
      return x;
  }
}

class FakeSnap implements DocumentSnapshot<Map<String, dynamic>> {
  FakeSnap(this.id, this._data);
  @override
  final String id;
  final Map<String, dynamic> _data;
  @override
  Map<String, dynamic>? data() => _data;
  @override
  bool get exists => true;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

/// The lifecycle hooks GetX calls on every registered service.
mixin FakeLifecycle {
  final InternalFinalCallback<void> onStart = InternalFinalCallback<void>(
    callback: () {},
  );
  final InternalFinalCallback<void> onDelete = InternalFinalCallback<void>(
    callback: () {},
  );
  bool get initialized => true;
  bool get isClosed => false;
}

class FakeFirestoreService with FakeLifecycle implements FirestoreService {
  FakeFirestoreService(String dir) {
    List<T> load<T>(String file, T Function(FakeSnap) f) {
      final File fl = File('$dir/$file');
      if (!fl.existsSync()) return <T>[];
      final Map<String, dynamic> j =
          jsonDecode(fl.readAsStringSync()) as Map<String, dynamic>;
      return ((j['documents'] as List<dynamic>?) ?? <dynamic>[]).map((
        dynamic d,
      ) {
        final Map<String, dynamic> m = d as Map<String, dynamic>;
        final Map<String, dynamic> fields =
            (m['fields'] as Map<String, dynamic>?) ?? <String, dynamic>{};
        return f(
          FakeSnap((m['name'] as String).split('/').last, <String, dynamic>{
            for (final MapEntry<String, dynamic> e in fields.entries)
              e.key: _decode(e.value),
          }),
        );
      }).toList();
    }

    speakerDocs = load('speakers.json', SpeakerDoc.fromSnap);
    sessionDocs = load('sessions.json', SessionDoc.fromSnap);
    eventDocs = load('events.json', EventDoc.fromSnap);
    updateDocs = load('col_updates.json', UpdateDoc.fromSnap);
    ticketDocs = load('col_tickets.json', TicketDoc.fromSnap);
    hotelDocs = load('col_hotelBookings.json', HotelDoc.fromSnap);
    contentDocs = load('col_content.json', ContentDoc.fromSnap);
    user = AppUser.fromSnap(
      FakeSnap('test-uid', <String, dynamic>{
        'name': 'Test Attendee',
        'email': 'attendee@example.com',
        'phone': '+1 555 0100',
        'gender': 'Female',
        'communityPathIndex': 0,
        'selectedEventId': eventDocs.isEmpty ? '' : eventDocs.first.id,
        'selectedEventName': 'THE.EX Experience 2026',
        'status': 'Active',
        'role': 'attendee',
      }),
    );
  }

  late final List<SpeakerDoc> speakerDocs;
  late final List<SessionDoc> sessionDocs;
  late final List<EventDoc> eventDocs;
  late final List<UpdateDoc> updateDocs;
  late final List<TicketDoc> ticketDocs;
  late final List<HotelDoc> hotelDocs;
  late final List<ContentDoc> contentDocs;
  late final AppUser user;

  @override
  String? get currentUid => 'test-uid';
  @override
  Stream<List<SpeakerDoc>> speakers() =>
      Stream<List<SpeakerDoc>>.value(speakerDocs);
  @override
  Future<SpeakerDoc?> speakerById(String id) async => speakerDocs
      .where((SpeakerDoc s) => s.id == id)
      .cast<SpeakerDoc?>()
      .firstWhere((_) => true, orElse: () => null);
  @override
  Stream<List<EventDoc>> events() => Stream<List<EventDoc>>.value(eventDocs);
  @override
  Stream<List<SessionDoc>> sessions() =>
      Stream<List<SessionDoc>>.value(sessionDocs);
  @override
  Stream<List<UpdateDoc>> updates() =>
      Stream<List<UpdateDoc>>.value(updateDocs);
  @override
  Stream<List<HotelDoc>> hotels(String eventId) =>
      Stream<List<HotelDoc>>.value(hotelDocs);
  @override
  Stream<List<TicketDoc>> tickets(String eventId) =>
      Stream<List<TicketDoc>>.value(ticketDocs);
  @override
  Stream<AppUser?> currentUser() => Stream<AppUser?>.value(user);
  @override
  Future<AppUser?> fetchCurrentUser() async => user;
  @override
  Future<String> activeEventId() async =>
      eventDocs.isEmpty ? '' : eventDocs.first.id;
  @override
  Future<EventDoc?> fetchEvent(String eventId) async =>
      eventDocs.isEmpty ? null : eventDocs.first;
  @override
  Stream<List<AppUser>> users() => Stream<List<AppUser>>.value(<AppUser>[user]);
  @override
  Future<List<AppUser>> usersByIds(List<String> uids) async => <AppUser>[];
  @override
  Stream<bool> isFavorite(String sessionId) => Stream<bool>.value(false);
  @override
  Stream<Map<String, Map<String, dynamic>>> favoriteSessions() =>
      Stream<Map<String, Map<String, dynamic>>>.value(
        <String, Map<String, dynamic>>{},
      );
  @override
  Stream<List<ContentDoc>> contents() =>
      Stream<List<ContentDoc>>.value(contentDocs);
  @override
  Stream<List<ContentDoc>> savedContents() =>
      Stream<List<ContentDoc>>.value(<ContentDoc>[]);
  @override
  Stream<bool> isContentSaved(String contentId) => Stream<bool>.value(false);
  @override
  Future<ContentDoc?> contentById(String id) async => null;
  @override
  Stream<List<ChatMessage>> channelMessages(String channelId) =>
      Stream<List<ChatMessage>>.value(<ChatMessage>[]);
  @override
  Stream<String> activeSessionStream(String uid) =>
      const Stream<String>.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
