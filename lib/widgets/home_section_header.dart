import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class HomeSectionHeader extends StatelessWidget {
  final String title;
  final String actionText;
  final VoidCallback? onTap;

  const HomeSectionHeader({
    super.key,
    required this.title,
    required this.actionText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final double titleFontSize = (context.screenWidth * 0.039).clamp(
      14.0,
      20.0,
    );
    final double actionFontSize = (context.screenWidth * 0.028).clamp(
      11.0,
      16.0,
    );

    return Row(
      children: <Widget>[
        Expanded(
          child: AppTextWidget(
            title,
            fontSize: titleFontSize,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        InkWell(
          onTap: onTap,
          child: AppTextWidget(
            actionText,
            fontSize: actionFontSize,
            fontWeight: FontWeight.w500,
            color: AppColors.actionNavy,
          ),
        ),
      ],
    );
  }
}
