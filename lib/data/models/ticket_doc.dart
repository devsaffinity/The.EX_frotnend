import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/booking_link.dart';
import 'package:gathera/data/firestore_parsers.dart';

/// A document from the `tickets` collection.
///
/// Times are event-local display strings (`HH:mm`) and dates are `YYYY-MM-DD`
/// display strings — they are shown verbatim, never converted to the device
/// timezone. `Group` is a category label, not a machine-readable group size.
class TicketDoc {
  final String id;
  final String name;
  final String type;
  final String eventId;
  final String status;
  final String description;
  final num? price;
  final String currency;
  final int? remaining;
  final String availability;
  final String startDate;
  final String endDate;
  final String startTime;
  final String endTime;
  final List<String> included;
  final List<String> notes;
  final List<String> terms;
  final String purchaseUrl;
  final String supportUrl;
  final String shareUrl;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const TicketDoc({
    required this.id,
    required this.name,
    required this.type,
    required this.eventId,
    required this.status,
    required this.description,
    required this.price,
    required this.currency,
    required this.remaining,
    required this.availability,
    required this.startDate,
    required this.endDate,
    required this.startTime,
    required this.endTime,
    required this.included,
    required this.notes,
    required this.terms,
    required this.purchaseUrl,
    required this.supportUrl,
    required this.shareUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isPublished => status == 'Published';

  /// Sold out if either signal says so — even if the two disagree.
  bool get isSoldOut =>
      (remaining != null && remaining! <= 0) || availability == 'Sold Out';

  /// Purchase is enabled only for a published ticket with valid inventory, a
  /// present price (zero is allowed), not sold out, and a valid external URL.
  bool get canPurchase =>
      isPublished &&
      price != null &&
      remaining != null &&
      remaining! > 0 &&
      !isSoldOut &&
      BookingLink.isValid(purchaseUrl);

  factory TicketDoc.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    return TicketDoc(
      id: snap.id,
      name: Parse.str(d, <String>['name']),
      type: Parse.str(d, <String>['type']),
      eventId: Parse.str(d, <String>['eventId']),
      status: Parse.str(d, <String>['status']),
      description: Parse.str(d, <String>['description']),
      price: Parse.number(d, <String>['price']),
      currency: Parse.str(d, <String>['currency'], fallback: 'USD'),
      remaining: Parse.number(d, <String>['remaining'])?.toInt(),
      availability: Parse.str(d, <String>['availability']),
      startDate: Parse.str(d, <String>['startDate']),
      endDate: Parse.str(d, <String>['endDate']),
      startTime: Parse.str(d, <String>['startTime']),
      endTime: Parse.str(d, <String>['endTime']),
      included: Parse.stringList(d, <String>['included']),
      notes: Parse.stringList(d, <String>['notes']),
      terms: Parse.stringList(d, <String>['terms']),
      purchaseUrl: Parse.str(d, <String>['purchaseUrl']),
      supportUrl: Parse.str(d, <String>['supportUrl']),
      shareUrl: Parse.str(d, <String>['shareUrl']),
      createdAt: Parse.dateTime(d, <String>['createdAt']),
      updatedAt: Parse.dateTime(d, <String>['updatedAt']),
    );
  }
}
