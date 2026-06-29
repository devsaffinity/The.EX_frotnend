import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_parsers.dart';

/// A document from the `sessions` collection (connects events to speakers).
class SessionDoc {
  final String id;
  final String name;
  final String location;
  final String date;
  final String time;
  final String description;
  final String eventId;
  final String eventSchedule;
  final String speakerId;
  final String speaker;
  final DateTime? createdAt;

  const SessionDoc({
    required this.id,
    required this.name,
    required this.location,
    required this.date,
    required this.time,
    required this.description,
    required this.eventId,
    required this.eventSchedule,
    required this.speakerId,
    required this.speaker,
    required this.createdAt,
  });

  factory SessionDoc.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    return SessionDoc(
      id: snap.id,
      name: Parse.str(d, <String>['name', 'title'], fallback: 'Session'),
      location: Parse.str(d, <String>['location', 'room']),
      date: Parse.str(d, <String>['date', 'startDate']),
      time: Parse.str(d, <String>['time']),
      description: Parse.str(d, <String>['description']),
      eventId: Parse.str(d, <String>['eventId', 'eventScheduleId', 'event_id']),
      eventSchedule: Parse.str(d, <String>[
        'eventSchedule',
        'event',
        'eventTitle',
      ]),
      speakerId: Parse.str(d, <String>['speakerId', 'speaker_id']),
      speaker: Parse.str(d, <String>['speaker', 'speakerName']),
      createdAt: Parse.dateTime(d, <String>['createdAt']),
    );
  }
}
