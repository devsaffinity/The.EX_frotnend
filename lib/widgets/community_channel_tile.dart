import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class CommunityChannelTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final VoidCallback onTap;
  final bool hasUnreadDot;

  const CommunityChannelTile({
    super.key,
    required this.title,
    this.subtitle = '',
    this.time = '',
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.onTap,
    this.hasUnreadDot = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: context.hp(0.011)),
        child: Row(
          children: <Widget>[
            Container(
              width: context.wp(0.09),
              height: context.wp(0.09),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: iconBackground,
              ),
              child: Icon(icon, size: context.wp(0.046), color: iconColor),
            ),
            SizedBox(width: context.wp(0.03)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    title,
                    fontSize: context.sp(0.038),
                    fontWeight: FontWeight.w600,
                  ),
                  if (subtitle.isNotEmpty) ...<Widget>[
                    SizedBox(height: context.hp(0.0025)),
                    AppTextWidget(
                      subtitle,
                      fontSize: context.sp(0.031),
                      color: context.palette.textSecondary,
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: context.wp(0.018)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                if (time.isNotEmpty) ...<Widget>[
                  AppTextWidget(
                    time,
                    fontSize: context.sp(0.03),
                    color: context.palette.textSecondary,
                  ),
                  SizedBox(height: context.hp(0.006)),
                ],
                if (hasUnreadDot)
                  Container(
                    width: context.wp(0.026),
                    height: context.wp(0.026),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: context.palette.primaryFill,
                    ),
                    child: Center(
                      child: AppTextWidget(
                        '1',
                        fontSize: context.sp(0.018),
                        color: AppColors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
