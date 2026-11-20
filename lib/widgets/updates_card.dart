import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class UpdatesCard extends StatelessWidget {
  final String tag;
  final String title;
  final String body;
  final String time;
  final String author;
  final String initials;
  final Color cardColor;
  final Color tagColor;
  final Color tagTextColor;
  final Color avatarColor;
  final Color avatarTextColor;
  final String iconPath;
  final VoidCallback? onTap;

  const UpdatesCard({
    super.key,
    required this.tag,
    required this.title,
    required this.body,
    required this.time,
    required this.author,
    required this.initials,
    required this.cardColor,
    required this.tagColor,
    required this.tagTextColor,
    required this.avatarColor,
    required this.avatarTextColor,
    required this.iconPath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.wp(0.045),
          vertical: context.hp(0.018),
        ),
        decoration: BoxDecoration(
          color: context.palette.tint(cardColor),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.wp(0.028),
                    vertical: context.hp(0.0065),
                  ),
                  decoration: BoxDecoration(
                    color: tagColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      SvgPicture.asset(
                        iconPath,
                        width: context.wp(0.054),
                        height: context.wp(0.044),
                      ),
                      SizedBox(width: context.wp(0.012)),
                      AppTextWidget(
                        tag,
                        fontSize: context.sp(0.029),
                        fontWeight: FontWeight.w400,
                        color: tagTextColor,
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                AppTextWidget(
                  time,
                  fontSize: context.sp(0.03),
                  color: context.palette.textSecondary,
                ),
              ],
            ),
            SizedBox(height: context.hp(0.017)),
            AppTextWidget(
              title,
              fontSize: context.sp(0.046),
              fontWeight: FontWeight.w600,
              color: context.palette.textPrimary,
            ),
            SizedBox(height: context.hp(0.01)),
            AppTextWidget(
              body,
              fontSize: context.sp(0.035),
              color: context.palette.textPrimary,
              height: 1.42,
            ),
            SizedBox(height: context.hp(0.018)),
            Row(
              children: <Widget>[
                Container(
                  width: context.wp(0.082),
                  height: context.wp(0.082),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: avatarColor,
                  ),
                  child: Center(
                    child: AppTextWidget(
                      initials,
                      fontSize: context.sp(0.03),
                      fontWeight: FontWeight.w600,
                      color: avatarTextColor,
                    ),
                  ),
                ),
                SizedBox(width: context.wp(0.024)),
                Expanded(
                  child: AppTextWidget(
                    author,
                    fontSize: context.sp(0.036),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(0.06),
                      vertical: context.hp(0.01),
                    ),
                    decoration: BoxDecoration(
                      color: tagColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: AppTextWidget(
                      AppStrings.readMore,
                      fontSize: context.sp(0.033),
                      fontWeight: FontWeight.w400,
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
