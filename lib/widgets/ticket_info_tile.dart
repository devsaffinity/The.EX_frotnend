import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class TicketInfoTile extends StatelessWidget {
  final String iconPath;
  final String title;
  final String value;

  const TicketInfoTile({
    super.key,
    required this.iconPath,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.035),
        vertical: context.hp(0.014),
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: context.wp(0.095),
            height: context.wp(0.095),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.cardBackground,
              border: Border.all(color: AppColors.border),
            ),
            child: Center(
              child: SvgPicture.asset(
                iconPath,
                width: context.wp(0.043),
                height: context.wp(0.043),
                colorFilter: const ColorFilter.mode(
                  AppColors.bg_color,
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
                  fontSize: context.sp(0.029),
                  color: AppColors.textSecondary,
                ),
                SizedBox(height: context.hp(0.004)),
                AppTextWidget(
                  value,
                  fontSize: context.sp(0.036),
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
