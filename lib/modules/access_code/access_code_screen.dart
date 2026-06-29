import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

import 'access_code_controller.dart';

class AccessCodeScreen extends GetView<AccessCodeController> {
  const AccessCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            context.wp(0.055),
            context.hp(0.02),
            context.wp(0.055),
            context.hp(0.018),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const AppBackButton(),
              SizedBox(height: context.hp(0.078)),
              Center(
                child: Column(
                  children: <Widget>[
                    AppTextWidget(
                      AppStrings.chooseYourPath,
                      fontSize: context.wp(0.059),
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: context.hp(0.009)),
                    AppTextWidget(
                      AppStrings.selectYourGroup,
                      fontSize: context.wp(0.032),
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.hp(0.045)),
              Obx(
                () => Column(
                  children: <Widget>[
                    _PathTile(
                      title: AppStrings.galEx,
                      subtitle: AppStrings.galExSubtitle,
                      imagePath: AppAssets.galExLogo,
                      isSelected: controller.selectedPathIndex.value == 0,
                      onTap: () => controller.selectPath(0),
                    ),
                    SizedBox(height: context.hp(0.014)),
                    _PathTile(
                      title: AppStrings.manEx,
                      subtitle: AppStrings.manExSubtitle,
                      imagePath: AppAssets.manExLogo,
                      isSelected: controller.selectedPathIndex.value == 1,
                      onTap: () => controller.selectPath(1),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: context.hp(0.062),
                child: ElevatedButton(
                  onPressed: controller.onContinueTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.actionNavy,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  child: AppTextWidget(
                    AppStrings.continueText,
                    fontSize: context.wp(0.038),
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: context.hp(0.006)),
            ],
          ),
        ),
      ),
    );
  }
}

class _PathTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const _PathTile({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: context.wp(0.045),
          vertical: context.hp(0.017),
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.softCream : AppColors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? AppColors.actionNavy
                : AppColors.actionNavy.withOpacity(0.7),
            width: 1,
          ),
        ),
        child: Row(
          children: <Widget>[
            SizedBox(
              width: context.wp(0.12),
              height: context.wp(0.12),
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(width: context.wp(0.032)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    title,
                    fontSize: context.wp(0.043),
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                  SizedBox(height: context.hp(0.0035)),
                  AppTextWidget(
                    subtitle,
                    fontSize: context.wp(0.0315),
                    fontWeight: FontWeight.w400,
                    color: AppColors.textSecondary,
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
