import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/booking_link.dart';
import 'package:gathera/data/firestore_parsers.dart';
import 'package:gathera/data/models/booking_location.dart';

/// A document from the `hotelBookings` collection (capital B is significant).
///
/// Mirrors the admin "schemaVersion 2" hotel payload. All optional fields stay
/// nullable — unknown prices/coordinates are never defaulted to zero. Legacy
/// `price` (a total package price) is intentionally NOT read as [nightlyPrice].
class HotelDoc {
  final String id;
  final String name;
  final String eventId;
  final String type;
  final String status;
  final String description;
  final List<String> imageUrls;
  final num? nightlyPrice;
  final String currency;
  final num? rating;
  final int beds;
  final int bathrooms;
  final String proximityLabel;
  final int? travelMinutes;
  final List<String> facilities;
  final String address;
  final BookingLocation? eventLocation;
  final BookingLocation? hotelLocation;
  final String startDate;
  final String endDate;
  final int nights;
  final num? totalPrice;
  final String purchaseUrl;
  final List<String> bookingInstructions;
  final int schemaVersion;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const HotelDoc({
    required this.id,
    required this.name,
    required this.eventId,
    required this.type,
    required this.status,
    required this.description,
    required this.imageUrls,
    required this.nightlyPrice,
    required this.currency,
    required this.rating,
    required this.beds,
    required this.bathrooms,
    required this.proximityLabel,
    required this.travelMinutes,
    required this.facilities,
    required this.address,
    required this.eventLocation,
    required this.hotelLocation,
    required this.startDate,
    required this.endDate,
    required this.nights,
    required this.totalPrice,
    required this.purchaseUrl,
    required this.bookingInstructions,
    required this.schemaVersion,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isPublished => status == 'Published';

  /// The link Book Now opens: the stored link with its arrival and departure
  /// dates set to this hotel's check-in and check-out.
  String get bookingUrl =>
      BookingLink.forStay(purchaseUrl, arrival: startDate, departure: endDate);

  /// Only version-2 records with a real nightly rate have usable pricing;
  /// legacy records without it must show an unavailable price.
  bool get hasValidPrice => nightlyPrice != null;

  /// The cover image (first usable http(s) url), or empty.
  String get coverImage =>
      imageUrls.firstWhere(Parse.isUsableImageUrl, orElse: () => '');

  List<String> get galleryImages =>
      imageUrls.where(Parse.isUsableImageUrl).toList();

  /// Base stay total, preferring the admin-calculated value and otherwise
  /// nightlyPrice × nights. Null when pricing is unusable.
  num? get baseTotal {
    if (totalPrice != null) {
      return totalPrice;
    }
    if (nightlyPrice != null && nights > 0) {
      return (nightlyPrice! * 100).round() * nights / 100;
    }
    return nightlyPrice;
  }

  /// Book Now is only enabled for a published record with usable pricing and a
  /// valid external destination.
  bool get canBook =>
      isPublished && hasValidPrice && BookingLink.isValid(purchaseUrl);

  factory HotelDoc.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    return HotelDoc(
      id: snap.id,
      name: Parse.str(d, <String>['name']),
      eventId: Parse.str(d, <String>['eventId']),
      type: Parse.str(d, <String>['type']),
      status: Parse.str(d, <String>['status']),
      description: Parse.str(d, <String>['description']),
      imageUrls: Parse.stringList(d, <String>['imageUrls']),
      // NOTE: never read legacy `price` here — it was a package total.
      nightlyPrice: Parse.number(d, <String>['nightlyPrice']),
      currency: Parse.str(d, <String>['currency'], fallback: 'USD'),
      rating: Parse.number(d, <String>['rating']),
      beds: Parse.intOr(d, <String>['beds'], 0),
      bathrooms: Parse.intOr(d, <String>['bathrooms'], 0),
      proximityLabel: Parse.str(d, <String>['proximityLabel']),
      travelMinutes: Parse.number(d, <String>['travelMinutes'])?.toInt(),
      facilities: Parse.stringList(d, <String>['facilities']),
      address: Parse.str(d, <String>['address']),
      eventLocation: BookingLocation.fromValue(d['eventLocation']),
      hotelLocation: BookingLocation.fromValue(d['hotelLocation']),
      startDate: Parse.str(d, <String>['startDate']),
      endDate: Parse.str(d, <String>['endDate']),
      nights: Parse.intOr(d, <String>['nights'], 0),
      totalPrice: Parse.number(d, <String>['totalPrice']),
      purchaseUrl: Parse.str(d, <String>['purchaseUrl']),
      bookingInstructions: Parse.stringList(d, <String>['bookingInstructions']),
      schemaVersion: Parse.intOr(d, <String>['schemaVersion'], 1),
      createdAt: Parse.dateTime(d, <String>['createdAt']),
      updatedAt: Parse.dateTime(d, <String>['updatedAt']),
    );
  }
}
