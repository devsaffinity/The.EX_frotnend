import 'package:url_launcher/url_launcher.dart';

/// Validation + launching for external booking / purchase destinations.
///
/// The app never processes payment itself — it only hands the user off to the
/// provider URL stored on the catalog record. A missing/malformed URL must
/// disable checkout rather than fall back to any global/hardcoded link.
class BookingLink {
  BookingLink._();

  /// Returns a usable http(s) [Uri] for [value], or null when it is empty,
  /// contains whitespace, has no host, embeds credentials, or isn't http(s).
  static Uri? parse(Object? value) {
    final String raw = value is String ? value.trim() : '';
    if (raw.isEmpty || RegExp(r'\s').hasMatch(raw)) {
      return null;
    }
    final Uri? uri = Uri.tryParse(raw);
    if (uri == null ||
        !<String>{'http', 'https'}.contains(uri.scheme.toLowerCase()) ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty) {
      return null;
    }
    return uri;
  }

  static bool isValid(Object? value) => parse(value) != null;

  /// Opens [value] in the external browser/app. Returns false when the URL is
  /// invalid or the launch failed. Returning true only means it launched — it
  /// is NOT a payment/booking confirmation.
  static Future<bool> open(Object? value) async {
    final Uri? uri = parse(value);
    if (uri == null) {
      return false;
    }
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }

  static final RegExp _isoDay = RegExp(r'^\d{4}-\d{2}-\d{2}$');
  static final RegExp _arrivalParam = RegExp(
    r'([?&]arrivalDate=)\d{4}-\d{2}-\d{2}',
  );
  static final RegExp _departureParam = RegExp(
    r'([?&]departureDate=)\d{4}-\d{2}-\d{2}',
  );

  /// [url] with its `arrivalDate` and `departureDate` set to the stay's own
  /// dates ([arrival], [departure], both `YYYY-MM-DD`), so a hotel link always
  /// opens on the nights the event block covers. Anything else in the link (the
  /// group code, tracking) is kept exactly as stored. A link without those two
  /// parameters, or an unusable date, is returned unchanged.
  static String forStay(
    String url, {
    required String arrival,
    required String departure,
  }) {
    if (!_isoDay.hasMatch(arrival) ||
        !_isoDay.hasMatch(departure) ||
        !_arrivalParam.hasMatch(url) ||
        !_departureParam.hasMatch(url)) {
      return url;
    }
    return url
        .replaceFirstMapped(_arrivalParam, (Match m) => '${m[1]}$arrival')
        .replaceFirstMapped(_departureParam, (Match m) => '${m[1]}$departure');
  }

  /// A Google Maps URL centred on [lat],[lng] — a reliable fallback for opening
  /// the location in the external Maps app when an inline map isn't available.
  static Uri mapsFor(double lat, double lng) {
    return Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
    );
  }
}
