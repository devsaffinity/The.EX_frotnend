import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/models/booking_location.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:latlong2/latlong.dart';

/// A map showing the stored event and/or hotel pins, rendered with
/// OpenStreetMap tiles (no API key required). Fits both markers when present,
/// centers the single valid one otherwise. The parent hides this entirely when
/// neither coordinate exists.
class HotelLocationMap extends StatelessWidget {
  final BookingLocation? eventLocation;
  final BookingLocation? hotelLocation;

  const HotelLocationMap({
    super.key,
    required this.eventLocation,
    required this.hotelLocation,
  });

  List<LatLng> get _points => <LatLng>[
    if (eventLocation != null)
      LatLng(eventLocation!.latitude, eventLocation!.longitude),
    if (hotelLocation != null)
      LatLng(hotelLocation!.latitude, hotelLocation!.longitude),
  ];

  /// True when at least two points are more than ~1 metre apart, so fitting to
  /// their bounds gives a sensible (non-degenerate) camera.
  static bool _areDistinct(List<LatLng> pts) {
    const double eps = 1e-5; // ~1 metre
    for (int i = 0; i < pts.length; i++) {
      for (int j = i + 1; j < pts.length; j++) {
        if ((pts[i].latitude - pts[j].latitude).abs() > eps ||
            (pts[i].longitude - pts[j].longitude).abs() > eps) {
          return true;
        }
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final List<LatLng> points = _points;
    if (points.isEmpty) {
      return const SizedBox.shrink();
    }

    // Only fit to bounds when the pins are actually in different places.
    // Identical (or near-identical) event/hotel coordinates make a zero-area
    // bounds that fit-to-bounds would over-zoom, so centre on the point instead.
    final bool fitBounds = points.length > 1 && _areDistinct(points);
    final MapOptions options = fitBounds
        ? MapOptions(
            initialCameraFit: CameraFit.bounds(
              bounds: LatLngBounds.fromPoints(points),
              padding: const EdgeInsets.all(48),
            ),
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
            ),
          )
        : MapOptions(
            initialCenter: points.first,
            initialZoom: 14,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
            ),
          );

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: context.hp(0.26),
        width: double.infinity,
        child: FlutterMap(
          options: options,
          children: <Widget>[
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.gathera.app',
            ),
            MarkerLayer(
              markers: <Marker>[
                if (eventLocation != null)
                  _pin(
                    LatLng(
                      eventLocation!.latitude,
                      eventLocation!.longitude,
                    ),
                    AppStrings.eventPinLabel,
                    AppColors.actionNavy,
                  ),
                if (hotelLocation != null)
                  _pin(
                    LatLng(
                      hotelLocation!.latitude,
                      hotelLocation!.longitude,
                    ),
                    AppStrings.hotelPinLabel,
                    AppColors.dustyRose,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Marker _pin(LatLng point, String label, Color color) {
    return Marker(
      point: point,
      width: 90,
      height: 58,
      alignment: Alignment.topCenter,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(6),
            ),
            child: AppTextWidget(
              label,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
              maxLines: 1,
            ),
          ),
          Icon(Icons.location_on, color: color, size: 30),
        ],
      ),
    );
  }
}
