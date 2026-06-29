import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

import '../constants/app_assets.dart';

class SuccessPopupWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const SuccessPopupWidget({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: EdgeInsets.symmetric(horizontal: context.screenWidth * 0.1),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          /// 🔹 MAIN CARD
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              context.screenWidth * 0.06,
              context.screenHeight * 0.04,
              context.screenWidth * 0.06,
              context.screenHeight * 0.038,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// 🔹 TARGET ICON
                /// 🔹 TARGET ICON
                SizedBox(
                  width: context.screenWidth * 0.22,
                  height: context.screenWidth * 0.22,
                  child: Image.asset(
                    AppAssets.target,
                    fit: BoxFit.contain,
                  ),
                ),

                SizedBox(height: context.screenHeight * 0.022),

                /// 🔹 TITLE
                AppTextWidget(
                  title,
                  fontSize: context.screenWidth * 0.055,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: context.screenHeight * 0.007),

                /// 🔹 SUBTITLE
                AppTextWidget(
                  subtitle,
                  fontSize: context.screenWidth * 0.032,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          /// 🔹 CLOSE BUTTON
          Positioned(
            top: context.screenHeight * 0.012,
            right: context.screenWidth * 0.03,
            child: InkWell(
              onTap: Get.back,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: EdgeInsets.all(context.screenWidth * 0.01),
                child: Icon(
                  Icons.close,
                  size: context.screenWidth * 0.045,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}