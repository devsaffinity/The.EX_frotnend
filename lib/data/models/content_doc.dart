import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_parsers.dart';

/// A document from the `content` collection — a resource-library article that
/// the admin panel will manage. Rendered in the content list/detail screens.
class ContentDoc {
  final String id;
  final String title;
  final String speaker;
  final String speakerId;
  final String category;
  final String description;
  final DateTime? createdAt;

  const ContentDoc({
    required this.id,
    required this.title,
    required this.speaker,
    required this.speakerId,
    required this.category,
    required this.description,
    required this.createdAt,
  });

  factory ContentDoc.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    return ContentDoc(
      id: snap.id,
      title: Parse.str(d, <String>['title', 'name'], fallback: 'Untitled'),
      speaker: Parse.str(d, <String>['speaker', 'speakerName', 'author']),
      speakerId: Parse.str(d, <String>['speakerId', 'speaker_id']),
      category: Parse.str(d, <String>['category']),
      description: Parse.str(d, <String>['description', 'body', 'content']),
      createdAt: Parse.dateTime(d, <String>['createdAt']),
    );
  }

  /// Compact map stored under `users/{uid}/savedContent/{id}` so the saved
  /// list can render without re-reading the source collection.
  Map<String, dynamic> toSavedMap() => <String, dynamic>{
    'title': title,
    'speaker': speaker,
    'speakerId': speakerId,
    'category': category,
    'description': description,
  };

  factory ContentDoc.fromSavedSnap(
    DocumentSnapshot<Map<String, dynamic>> snap,
  ) {
    // Saved docs share the same field shape as source content docs.
    return ContentDoc.fromSnap(snap);
  }
}
