class SavedSessionModel {
  final String title;
  final String speaker;
  final String role;
  final String imagePath;
  final bool isFavorite;

  const SavedSessionModel({
    required this.title,
    required this.speaker,
    required this.role,
    required this.imagePath,
    required this.isFavorite,
  });
}
