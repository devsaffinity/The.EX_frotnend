import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_parsers.dart';
import 'package:gathera/data/models/session_doc.dart';

/// A document from the `speakers` collection.
class SpeakerDoc {
  final String id;
  final String name;
  final String email;
  final String role;
  final String company;
  final String topic;
  final String bio;
  final String status;
  final String cohort;
  final String category;
  final String avatar;
  final String linkedin;
  final String twitter;
  final int experience;
  final int countries;
  final List<String> expertise;
  final DateTime? createdAt;

  const SpeakerDoc({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.company,
    required this.topic,
    required this.bio,
    required this.status,
    required this.cohort,
    required this.category,
    required this.avatar,
    required this.linkedin,
    required this.twitter,
    required this.experience,
    required this.countries,
    required this.expertise,
    required this.createdAt,
  });

  /// The speaker leading [session]: matched by id first, then by name.
  static SpeakerDoc? forSession(
    Iterable<SpeakerDoc> speakers,
    SessionDoc session,
  ) {
    for (final SpeakerDoc s in speakers) {
      if (session.speakerId.isNotEmpty && s.id == session.speakerId) {
        return s;
      }
    }
    for (final SpeakerDoc s in speakers) {
      if (session.speaker.isNotEmpty && s.name == session.speaker) {
        return s;
      }
    }
    return null;
  }

  /// Whether [avatar] can be loaded as a network image.
  bool get hasUsableAvatar => Parse.isUsableImageUrl(avatar);

  /// Initials for an avatar placeholder, derived from [name].
  String get initials {
    final String result = Parse.initials(name);
    return result.isEmpty ? '?' : result;
  }

  factory SpeakerDoc.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    final String topic = Parse.str(d, <String>['topic']);
    List<String> expertise = Parse.stringList(d, <String>[
      'Expertise',
      'expertise',
      'tags',
    ]);
    if (expertise.isEmpty && topic.isNotEmpty) {
      // The topic field sometimes holds a comma-separated list.
      expertise = topic
          .split(',')
          .map((String e) => e.trim())
          .where((String e) => e.isNotEmpty)
          .toList();
    }
    return SpeakerDoc(
      id: snap.id,
      name: Parse.str(d, <String>['name'], fallback: 'Speaker'),
      email: Parse.str(d, <String>['email']),
      role: Parse.str(d, <String>['role'], fallback: 'Guest Speaker'),
      company: Parse.str(d, <String>['company']),
      topic: topic,
      bio: Parse.str(d, <String>['bio']),
      status: Parse.str(d, <String>['status'], fallback: 'Upcoming'),
      cohort: Parse.str(d, <String>['cohort']),
      category: Parse.str(d, <String>['category']),
      avatar: Parse.str(d, <String>['avatar']),
      linkedin: Parse.str(d, <String>['linkedin']),
      twitter: Parse.str(d, <String>['twitter']),
      experience: Parse.intOr(d, <String>['experience'], 0),
      countries: Parse.intOr(d, <String>['countries'], 0),
      expertise: expertise,
      createdAt: Parse.dateTime(d, <String>['createdAt']),
    );
  }
}
