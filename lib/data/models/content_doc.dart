import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_parsers.dart';

/// A document from the `content` collection — a resource-library item the
/// admin panel manages. Rendered in the content list/detail screens.
///
/// An item is either a video (`contentType: video`, file in [videoUrl]) or a
/// document (`contentType: pdf`, file in [pdfUrl]).
class ContentDoc {
  final String id;
  final String title;
  final String speaker;
  final String speakerId;
  final String category;
  final String description;
  final DateTime? createdAt;

  /// `Published` or `Draft`.
  final String status;

  /// `video` or `pdf` (empty for a text-only article).
  final String contentType;
  final String videoUrl;
  final String videoFileName;

  /// Size in bytes; 0 when unknown.
  final int videoFileSize;
  final String pdfUrl;
  final String fileName;
  final int fileSize;

  const ContentDoc({
    required this.id,
    required this.title,
    required this.speaker,
    required this.speakerId,
    required this.category,
    required this.description,
    required this.createdAt,
    this.status = '',
    this.contentType = '',
    this.videoUrl = '',
    this.videoFileName = '',
    this.videoFileSize = 0,
    this.pdfUrl = '',
    this.fileName = '',
    this.fileSize = 0,
  });

  static bool _isLink(String url) =>
      url.startsWith('http://') || url.startsWith('https://');

  /// A playable video is attached.
  bool get hasVideo => _isLink(videoUrl);

  /// A PDF document is attached.
  bool get hasPdf => _isLink(pdfUrl);

  /// Whether any attached file is available to show.
  bool get hasFile => hasVideo || hasPdf;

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
      status: Parse.str(d, <String>['status']),
      contentType: Parse.str(d, <String>['contentType']).toLowerCase(),
      videoUrl: Parse.str(d, <String>['videoUrl']),
      videoFileName: Parse.str(d, <String>['videoFileName']),
      videoFileSize: Parse.intOr(d, <String>['videoFileSize'], 0),
      pdfUrl: Parse.str(d, <String>['pdfUrl']),
      fileName: Parse.str(d, <String>['fileName']),
      fileSize: Parse.intOr(d, <String>['fileSize'], 0),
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
    'status': status,
    'contentType': contentType,
    'videoUrl': videoUrl,
    'videoFileName': videoFileName,
    'videoFileSize': videoFileSize,
    'pdfUrl': pdfUrl,
    'fileName': fileName,
    'fileSize': fileSize,
  };

  factory ContentDoc.fromSavedSnap(
    DocumentSnapshot<Map<String, dynamic>> snap,
  ) {
    // Saved docs share the same field shape as source content docs.
    return ContentDoc.fromSnap(snap);
  }
}
