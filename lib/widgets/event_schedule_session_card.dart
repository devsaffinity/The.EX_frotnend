import 'package:flutter/material.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/network_avatar.dart';

class EventScheduleSessionCard extends StatelessWidget {
  final String time;
  final String title;
  final String speakerName;
  final String speakerRole;
  final String speakerImage;
  final String venue;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onTap;
  final VoidCallback onSpeakerTap;

  /// Track color for the left bar and the icons. Defaults to the app primary.
  final Color? accentColor;

  /// Small label after the time ("GAL.EX", "MAN.EX" or "Shared").
  final String? label;
  final Color? labelBackground;
  final Color? labelForeground;

  const EventScheduleSessionCard({
    super.key,
    required this.time,
    required this.title,
    required this.speakerName,
    required this.speakerRole,
    required this.speakerImage,
    required this.venue,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onTap,
    required this.onSpeakerTap,
    this.accentColor,
    this.label,
    this.labelBackground,
    this.labelForeground,
  });

  static const double _barWidth = 4;

  @override
  Widget build(BuildContext context) {
    final Color accent = accentColor ?? context.palette.primary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: context.palette.border),
        ),
        // Rounds the corners of the accent bar along with the card.
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: <Widget>[
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.wp(0.035) + _barWidth,
                context.hp(0.012),
                context.wp(0.035),
                context.hp(0.013),
              ),
              child: _content(context, accent),
            ),
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: _barWidth,
              child: ColoredBox(color: accent),
            ),
          ],
        ),
      ),
    );
  }

  Widget _content(BuildContext context, Color accent) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(Icons.access_time_filled_rounded, size: 14, color: accent),
            const SizedBox(width: 6),
            AppTextWidget(
              time,
              fontSize: context.sp(0.026),
              color: context.palette.textSecondary,
            ),
            if (label != null && label!.isNotEmpty) ...<Widget>[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: labelBackground ?? context.palette.surfaceSoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: AppTextWidget(
                  label!,
                  fontSize: context.sp(0.0215),
                  fontWeight: FontWeight.w600,
                  color: labelForeground ?? context.palette.textSecondary,
                ),
              ),
            ],
            const Spacer(),
            InkWell(
              onTap: onFavoriteTap,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  size: context.wp(0.038),
                  color: isFavorite ? const Color(0xFFD88C8C) : accent,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: context.hp(0.012)),
        AppTextWidget(
          title,
          fontSize: context.sp(0.037),
          fontWeight: FontWeight.w500,
          height: 1.3,
        ),
        SizedBox(height: context.hp(0.014)),
        InkWell(
          onTap: onSpeakerTap,
          child: Row(
            children: <Widget>[
              NetworkAvatar(
                imageUrl: speakerImage,
                size: context.wp(0.062),
                // No photo on the speaker's record: show their initials
                // rather than somebody else's picture.
                initials: NetworkAvatar.initialsOf(speakerName),
              ),
              SizedBox(width: context.wp(0.023)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    AppTextWidget(
                      speakerName,
                      fontSize: context.sp(0.027),
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: context.hp(0.0015)),
                    AppTextWidget(
                      speakerRole,
                      fontSize: context.sp(0.0225),
                      color: context.palette.textSecondary,
                    ),
                  ],
                ),
              ),
              Icon(Icons.location_on_rounded, size: 15, color: accent),
              const SizedBox(width: 4),
              AppTextWidget(
                venue,
                fontSize: context.sp(0.0235),
                color: context.palette.textPrimary,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
