/// One session the attendee hearted, ready to show on Saved Sessions.
class SavedSessionModel {
  final String sessionId;
  final String title;
  final String speaker;
  final String role;

  /// The speaker's photo (link or inline image); empty when they have none.
  final String imageUrl;

  /// `Friday, December 11`.
  final String dayLabel;

  /// `9:00 AM`.
  final String time;
  final String venue;

  const SavedSessionModel({
    required this.sessionId,
    required this.title,
    required this.speaker,
    required this.role,
    required this.imageUrl,
    required this.dayLabel,
    required this.time,
    required this.venue,
  });
}
