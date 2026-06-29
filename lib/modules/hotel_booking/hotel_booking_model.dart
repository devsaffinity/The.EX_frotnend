class HotelBookingModel {
  final String imagePath;
  final String name;
  final String distance;
  final String price;
  final String rating;
  final List<String> amenities;
  bool isLiked;

  HotelBookingModel({
    required this.imagePath,
    required this.name,
    required this.distance,
    required this.price,
    required this.rating,
    required this.amenities,
    this.isLiked = false,
  });
}
