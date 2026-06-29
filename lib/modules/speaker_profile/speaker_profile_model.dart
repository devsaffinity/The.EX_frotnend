class SpeakerProfileModel {
  final String name;
  final String role;
  final String imagePath;
  final String bio;
  final List<String> topics;
  final List<String> sessions;

  const SpeakerProfileModel({
    required this.name,
    required this.role,
    required this.imagePath,
    required this.bio,
    required this.topics,
    required this.sessions,
  });
}
