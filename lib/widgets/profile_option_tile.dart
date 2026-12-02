import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class ProfileOptionTile extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback? onTap;

  const ProfileOptionTile({
    super.key,
    required this.title,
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
          horizontal: context.wp(0.045), // 🔥 better side spacing
          vertical: context.hp(0.016), // 🔥 more breathing space
        ),
        decoration: BoxDecoration(
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: context.palette.border.withValues(alpha: 0.6),
          ),
        ),
        child: Row(
          children: <Widget>[
            /// 🔹 ICON CIRCLE (IMPROVED)
            Container(
              width: context.wp(0.11),
              height: context.wp(0.11),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.palette.tint(
                  Color(0xFFF4F5FA),
                ), // 🔥 softer bg like UI
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconPath,
                  width: context.wp(0.05),
                  height: context.wp(0.05),
                ),
              ),
            ),

            SizedBox(width: context.wp(0.04)),

            /// 🔹 TITLE (IMPROVED TYPOGRAPHY)
            Expanded(
              child: AppTextWidget(
                title,
                fontSize: context.sp(0.038), // 🔥 slightly bigger
                fontWeight: FontWeight.w600, // 🔥 medium-bold like SS
                color: AppColors.textPrimary,
              ),
            ),

            /// 🔹 ARROW
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: context.wp(0.04),
              color: AppColors.softText,
            ),
          ],
        ),
      ),
    );
  }
}
