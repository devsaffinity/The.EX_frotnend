import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

/// A lightweight "Skip" action shown at the top of the subscription onboarding
/// screens so users can proceed without subscribing.
class SkipButton extends StatelessWidget {
  final VoidCallback onTap;

  const SkipButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.wp(0.03),
          vertical: context.hp(0.006),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AppTextWidget(
              AppStrings.skip,
              fontSize: context.sp(0.034),
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
            SizedBox(width: context.wp(0.008)),
            Icon(
              Icons.arrow_forward_rounded,
              size: context.wp(0.04),
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
