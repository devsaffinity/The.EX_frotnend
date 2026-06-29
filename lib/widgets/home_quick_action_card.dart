import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class HomeQuickActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String cta;
  final String iconPath;
  final VoidCallback? onTap;

  const HomeQuickActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.cta,
    required this.iconPath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.all(context.wp(0.027)),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F5FA),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: context.wp(0.062),
              height: context.wp(0.062),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.actionNavy,
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconPath,
                  width: context.wp(0.031),
                  height: context.wp(0.031),
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(height: context.hp(0.006)),
            AppTextWidget(
              title,
              fontSize: context.sp(0.03),
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: context.hp(0.002)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Flexible(
                    child: AppTextWidget(
                      subtitle,
                      fontSize: context.sp(0.022),
                      color: AppColors.textSecondary,
                      height: 1.25,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: AppTextWidget(
                          cta,
                          fontSize: context.sp(0.024),
                          fontWeight: FontWeight.w500,
                          color: AppColors.actionNavy,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: context.wp(0.04),
                        color: AppColors.actionNavy,
                      ),
                    ],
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
