class SavedHotelModel {
  final String name;
  final String imagePath;
  final String price;
  final String rating;
  final bool isFavorite;

  const SavedHotelModel({
    required this.name,
    required this.imagePath,
    required this.price,
    required this.rating,
    required this.isFavorite,
  });
}
