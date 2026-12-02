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

  static const List<String> _months = <String>[
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static DateTime? _day(String raw) {
    final DateTime? parsed = DateTime.tryParse(raw.trim());
    return parsed == null
        ? null
        : DateTime(parsed.year, parsed.month, parsed.day);
  }

  /// The event dates for display, from [startingDate] and [endDate]:
  /// `December 10–12, 2026`, `June 30 – July 2, 2026` or `December 10, 2026`.
  /// When a date is not a readable date it is shown exactly as stored.
  String get dateLabel {
    final DateTime? start = _day(startingDate);
    final DateTime? end = _day(endDate);
    if (start == null || (endDate.isNotEmpty && end == null)) {
      return endDate.isEmpty || endDate == startingDate
          ? startingDate
          : '$startingDate - $endDate';
    }
    final String first = '${_months[start.month - 1]} ${start.day}';
    if (end == null || end == start) {
      return '$first, ${start.year}';
    }
    if (end.year != start.year) {
      return '$first, ${start.year} – '
          '${_months[end.month - 1]} ${end.day}, ${end.year}';
    }
    if (end.month != start.month) {
      return '$first – ${_months[end.month - 1]} ${end.day}, ${start.year}';
    }
    return '$first–${end.day}, ${start.year}';
  }

  /// The event the app should scope to: the user's [selectedId] while that
  /// event still exists, otherwise the newest event. Empty when there are none.
  ///
  /// A saved id can outlive its event (the old event is deleted when a new one
  /// is set up). Trusting it blindly points hotels and tickets at an event that
  /// has none, so those pages read empty.
  static String currentId(String selectedId, List<EventDoc> events) {
    if (events.isEmpty) {
      return '';
    }
    if (selectedId.isNotEmpty &&
        events.any((EventDoc e) => e.id == selectedId)) {
      return selectedId;
    }
    final List<EventDoc> newest = List<EventDoc>.of(events)
      ..sort((EventDoc a, EventDoc b) {
        final DateTime da =
            a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final DateTime db =
            b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return db.compareTo(da);
      });
    return newest.first.id;
  }

  factory EventDoc.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    return EventDoc(
      id: snap.id,
      title: Parse.str(d, <String>['title'], fallback: 'Event'),
      startingDate: Parse.str(d, <String>['startingDate', 'date']),
      endDate: Parse.str(d, <String>['endDate', 'date']),
      room: Parse.str(d, <String>['room', 'location']),
      type: Parse.str(d, <String>['type', 'Type', 'eventType', 'category']),
      description: Parse.str(d, <String>['description']),
      createdAt: Parse.dateTime(d, <String>['createdAt']),
    );
  }
}
