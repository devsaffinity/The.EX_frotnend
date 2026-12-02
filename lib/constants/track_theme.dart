import 'package:flutter/material.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/services/community_path_service.dart';

/// Colors of one track in the schedule, so GAL.EX and MAN.EX can be told apart
/// at a glance:
///  * GAL.EX - burgundy and pink.
///  * MAN.EX - navy blue and black.
@immutable
class TrackTheme {
  /// Short label of the track ("GAL.EX" / "MAN.EX").
  final String name;

  /// Header card gradient, from [deep] to [deeper].
  final Color deep;
  final Color deeper;

  /// Text and icons on the header card.
  final Color onDeep;
  final Color onDeepMuted;

  /// Icons and links on the header card (pink / light blue).
  final Color onDeepAccent;

  /// Soft decoration drawn on the header card.
  final Color decor;

  /// Track label chip.
  final Color chipBg;
  final Color chipFg;

  /// Icons, bars and labels drawn on a normal surface (card / page).
  final Color accent;

  const TrackTheme._({
    required this.name,
    required this.deep,
    required this.deeper,
    required this.onDeep,
    required this.onDeepMuted,
    required this.onDeepAccent,
    required this.decor,
    required this.chipBg,
    required this.chipFg,
    required this.accent,
  });

  static const Color _burgundy = Color(0xFF5E1226);
  static const Color _burgundyDeep = Color(0xFF470D1D);
  static const Color _pink = Color(0xFFF2B8C6);
  static const Color _navy = Color(0xFF14285A);
  static const Color _black = Color(0xFF0A0A0F);

  static const TrackTheme galEx = TrackTheme._(
    name: 'GAL.EX',
    deep: _burgundy,
    deeper: _burgundyDeep,
    onDeep: Colors.white,
    onDeepMuted: Color(0xFFFBE9EE),
    onDeepAccent: _pink,
    decor: Color(0x47F2B8C6),
    chipBg: _pink,
    chipFg: _burgundy,
    accent: _burgundy,
  );

  static const TrackTheme manEx = TrackTheme._(
    name: 'MAN.EX',
    deep: _navy,
    deeper: _black,
    onDeep: Colors.white,
    onDeepMuted: Color(0xFFD5DBEE),
    onDeepAccent: Color(0xFF9FB4F0),
    decor: Color(0x24FFFFFF),
    chipBg: _black,
    chipFg: Colors.white,
    accent: _navy,
  );

  /// The same track on a dark page: the burgundy / navy accents would vanish,
  /// so icons and bars use their light partners (pink / light blue).
  TrackTheme get onDark => TrackTheme._(
    name: name,
    deep: deep,
    deeper: deeper,
    onDeep: onDeep,
    onDeepMuted: onDeepMuted,
    onDeepAccent: onDeepAccent,
    decor: decor,
    chipBg: chipBg,
    chipFg: chipFg,
    accent: name == galEx.name ? _pink : const Color(0xFF8FA8F0),
  );

  /// Colors for the track the signed-in user belongs to, for the current
  /// light / dark theme.
  static TrackTheme of(BuildContext context) {
    final TrackTheme base = CommunityPathService.isMensPath ? manEx : galEx;
    return context.palette.isDark ? base.onDark : base;
  }
}
