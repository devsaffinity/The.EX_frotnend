class EventScheduleModel {
  final String title;
  final String description;
  final String location;
  final String dateRange;
  final List<String> attendeeImages;
  final List<ScheduleSessionModel> sessions;

  const EventScheduleModel({
    required this.title,
    required this.description,
    required this.location,
    required this.dateRange,
    required this.attendeeImages,
    required this.sessions,
  });
}

class ScheduleSessionModel {
  final String time;
  final String title;
  final String speakerName;
  final String speakerRole;
  final String speakerImage;
  final String venue;
  final bool isFavorite;

  const ScheduleSessionModel({
    required this.time,
    required this.title,
    required this.speakerName,
    required this.speakerRole,
    required this.speakerImage,
    required this.venue,
    required this.isFavorite,
  });

  ScheduleSessionModel copyWith({
    String? time,
    String? title,
    String? speakerName,
    String? speakerRole,
    String? speakerImage,
    String? venue,
    bool? isFavorite,
  }) {
    return ScheduleSessionModel(
      time: time ?? this.time,
      title: title ?? this.title,
      speakerName: speakerName ?? this.speakerName,
      speakerRole: speakerRole ?? this.speakerRole,
      speakerImage: speakerImage ?? this.speakerImage,
      venue: venue ?? this.venue,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
