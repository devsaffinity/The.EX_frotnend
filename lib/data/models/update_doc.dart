import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_parsers.dart';

/// A document from the `updates` collection (attendee-facing announcements).
class UpdateDoc {
  final String id;
  final String title;
  final String summary;
  final String message;
  final String category;
  final String authorName;
  final String authorRole;
  final String authorInitials;
  final String status;
  final bool isPinned;
  final DateTime? createdAt;
  final DateTime? publishedAt;
  final UpdateDetails details;

  const UpdateDoc({
    required this.id,
    required this.title,
    required this.summary,
    required this.message,
    required this.category,
    required this.authorName,
    required this.authorRole,
    required this.authorInitials,
    required this.status,
    required this.isPinned,
    required this.createdAt,
    required this.publishedAt,
    required this.details,
  });

  /// The most relevant timestamp for ordering/display.
  DateTime? get effectiveDate => publishedAt ?? createdAt;

  bool get isPublished => status.toLowerCase() == 'published';

  factory UpdateDoc.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    String name = Parse.str(d, <String>['authorName']);
    String initials = Parse.str(d, <String>['authorInitials']);
    if (initials.isEmpty && name.isNotEmpty) {
      initials = name
          .trim()
          .split(RegExp(r'\s+'))
          .take(2)
          .map((String w) => w[0].toUpperCase())
          .join();
    }
    final Map<String, dynamic> detail = Parse.map(d, 'updatedDetails');
    return UpdateDoc(
      id: snap.id,
      title: Parse.str(d, <String>['title'], fallback: 'Update'),
      summary: Parse.str(d, <String>['summary']),
      message: Parse.str(d, <String>['message']),
      category: Parse.str(d, <String>['category'], fallback: 'General'),
      authorName: name,
      authorRole: Parse.str(d, <String>['authorRole']),
      authorInitials: initials,
      status: Parse.str(d, <String>['status'], fallback: 'Published'),
      isPinned: Parse.boolOr(d, <String>['isPinned']),
      createdAt: Parse.dateTime(d, <String>['createdAt']),
      publishedAt: Parse.dateTime(d, <String>['publishedAt']),
      details: UpdateDetails(
        date: Parse.str(detail, <String>['date']),
        time: Parse.str(detail, <String>['time']),
        venue: Parse.str(detail, <String>['venue']),
        parking: Parse.str(detail, <String>['parking']),
      ),
    );
  }
}

class UpdateDetails {
  final String date;
  final String time;
  final String venue;
  final String parking;

  const UpdateDetails({
    required this.date,
    required this.time,
    required this.venue,
    required this.parking,
  });

  bool get isEmpty =>
      date.isEmpty && time.isEmpty && venue.isEmpty && parking.isEmpty;
}
