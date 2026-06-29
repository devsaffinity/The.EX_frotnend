import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class NotificationItemCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String body;
  final String time;
  final Color backgroundColor;
  final Color iconColor;

  const NotificationItemCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.body,
    required this.time,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: context.wp(0.078),
          height: context.wp(0.078),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: backgroundColor,
          ),
          child: Center(
            child: SvgPicture.asset(
              iconPath,
              width: context.wp(0.031),
              height: context.wp(0.031),
              colorFilter: ColorFilter.mode(
                iconColor,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        SizedBox(width: context.wp(0.03)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              AppTextWidget(
                title,
                fontSize: context.sp(0.037),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: context.hp(0.0035)),
              AppTextWidget(
                body,
                fontSize: context.sp(0.0305),
                color: AppColors.textSecondary,
                height: 1.35,
              ),
            ],
          ),
        ),
        SizedBox(width: context.wp(0.018)),
        AppTextWidget(
          time,
          fontSize: context.sp(0.028),
          color: AppColors.textSecondary,
        ),
      ],
    );
  }
}
