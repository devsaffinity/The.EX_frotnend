/// A coordinate pin stored as a plain Firestore map
/// (`{ latitude: number, longitude: number }`) — NOT a Firestore GeoPoint.
///
/// `(0, 0)` is a valid coordinate; only out-of-range or non-numeric values are
/// rejected.
class BookingLocation {
  const BookingLocation(this.latitude, this.longitude);

  final double latitude;
  final double longitude;

  static BookingLocation? fromValue(Object? value) {
    if (value is! Map) {
      return null;
    }
    final Object? rawLat = value['latitude'] ?? value['lat'];
    final Object? rawLng = value['longitude'] ?? value['lng'] ?? value['lon'];
    final double? lat = _num(rawLat);
    final double? lng = _num(rawLng);
    if (lat == null || lng == null || lat.abs() > 90 || lng.abs() > 180) {
      return null;
    }
    return BookingLocation(lat, lng);
  }

  static double? _num(Object? value) {
    if (value is num && value.isFinite) {
      return value.toDouble();
    }
    if (value is String) {
      final num? parsed = num.tryParse(value.trim());
      if (parsed != null && parsed.isFinite) {
        return parsed.toDouble();
      }
    }
    return null;
  }
}
