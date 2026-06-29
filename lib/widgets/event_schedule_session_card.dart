import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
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
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.fromLTRB(
          context.wp(0.035),
          context.hp(0.012),
          context.wp(0.035),
          context.hp(0.013),
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                const Icon(
                  Icons.access_time_filled_rounded,
                  size: 14,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 6),
                AppTextWidget(
                  time,
                  fontSize: context.sp(0.026),
                  color: AppColors.textSecondary,
                ),
                const Spacer(),
                InkWell(
                  onTap: onFavoriteTap,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: context.wp(0.038),
                      color: isFavorite
                          ? const Color(0xFFD88C8C)
                          : AppColors.primary,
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
                    fallbackAsset: AppAssets.speakerOne,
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
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.location_on_rounded,
                    size: 15,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 4),
                  AppTextWidget(
                    venue,
                    fontSize: context.sp(0.0235),
                    color: AppColors.textPrimary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
