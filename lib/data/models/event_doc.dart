import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_parsers.dart';

/// A document from the capitalized `Event` collection (event schedule entries).
class EventDoc {
  final String id;
  final String title;
  final String startingDate;
  final String endDate;
  final String room;
  final String type;
  final String description;
  final DateTime? createdAt;

  const EventDoc({
    required this.id,
    required this.title,
    required this.startingDate,
    required this.endDate,
    required this.room,
    required this.type,
    required this.description,
    required this.createdAt,
  });

  factory EventDoc.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    return EventDoc(
      id: snap.id,
      title: Parse.str(d, <String>['title'], fallback: 'Event'),
      startingDate: Parse.str(d, <String>['startingDate', 'date']),
      endDate: Parse.str(d, <String>['endDate', 'date']),
      room: Parse.str(d, <String>['room', 'location']),
      type: Parse.str(
        d,
        <String>['type', 'Type', 'eventType', 'category'],
      ),
      description: Parse.str(d, <String>['description']),
      createdAt: Parse.dateTime(d, <String>['createdAt']),
    );
  }
}
