class SessionDetailModel {
  final String title;
  final String time;
  final String day;
  final String location;
  final String speakerName;
  final String speakerRole;
  final String speakerImage;
  final String description;
  final String descriptionTwo;

  /// Firestore speaker id, used to open the full speaker profile.
  final String speakerId;

  /// Firestore session id, used for favorites and reminders.
  final String sessionId;

  /// Short tag shown in the header badge (e.g. the event type).
  final String tag;

  const SessionDetailModel({
    required this.title,
    required this.time,
    required this.day,
    required this.location,
    required this.speakerName,
    required this.speakerRole,
    required this.speakerImage,
    required this.description,
    required this.descriptionTwo,
    this.speakerId = '',
    this.sessionId = '',
    this.tag = '',
  });
}
