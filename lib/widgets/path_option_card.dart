import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class PathOptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const PathOptionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.screenWidth * 0.04,
          vertical: context.screenHeight * 0.016,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.selectedCardBackground
              : AppColors.cardBackground,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            /// 🔹 AVATAR
            SizedBox(
              width: context.screenWidth * 0.15,
              height: context.screenWidth * 0.15,
              child: ClipOval(
                child: Image.asset(
                  imagePath,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(width: context.screenWidth * 0.035),

            /// 🔹 TEXT
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextWidget(
                    title,
                    fontSize: context.screenWidth * 0.045,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                  SizedBox(height: context.screenHeight * 0.005),
                  AppTextWidget(
                    subtitle,
                    fontSize: context.screenWidth * 0.032,
                    fontWeight: FontWeight.w400,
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
