import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

import 'access_code_controller.dart';

/// First-login welcome screen: previews the sections the user will find inside
/// the app. Gender/path is derived automatically from the account, so there is
/// no selection to make here.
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
            context.hp(0.03),
            context.wp(0.055),
            context.hp(0.018),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: context.hp(0.02)),
              Obx(
                () => AppTextWidget(
                  controller.firstName.isEmpty
                      ? '${AppStrings.welcomeAboard}!'
                      : '${AppStrings.welcomeAboard}, ${controller.firstName}!',
                  fontSize: context.wp(0.062),
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: context.hp(0.008)),
              AppTextWidget(
                AppStrings.welcomePreviewSubtitle,
                fontSize: context.wp(0.034),
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
              ),
              SizedBox(height: context.hp(0.03)),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.zero,
                  children: const <Widget>[
                    _PreviewCard(
                      icon: Icons.campaign_rounded,
                      title: AppStrings.previewAnnouncementsTitle,
                      body: AppStrings.previewAnnouncementsBody,
                    ),
                    _PreviewCard(
                      icon: Icons.groups_rounded,
                      title: AppStrings.previewCommunityTitle,
                      body: AppStrings.previewCommunityBody,
                    ),
                    _PreviewCard(
                      icon: Icons.menu_book_rounded,
                      title: AppStrings.previewContentTitle,
                      body: AppStrings.previewContentBody,
                    ),
                    _PreviewCard(
                      icon: Icons.event_rounded,
                      title: AppStrings.previewScheduleTitle,
                      body: AppStrings.previewScheduleBody,
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.hp(0.01)),
              SizedBox(
                width: double.infinity,
                height: context.hp(0.062),
                child: Obx(
                  () => ElevatedButton(
                    onPressed: controller.isSaving.value
                        ? null
                        : controller.onGetStartedTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.actionNavy,
                      disabledBackgroundColor: AppColors.actionNavy.withValues(
                        alpha: 0.5,
                      ),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                    ),
                    child: controller.isSaving.value
                        ? SizedBox(
                            width: context.wp(0.05),
                            height: context.wp(0.05),
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.white,
                              ),
                            ),
                          )
                        : AppTextWidget(
                            AppStrings.getStarted,
                            fontSize: context.wp(0.038),
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                            textAlign: TextAlign.center,
                          ),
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

class _PreviewCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _PreviewCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: context.hp(0.016)),
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.04),
        vertical: context.hp(0.018),
      ),
      decoration: BoxDecoration(
        color: AppColors.softCream,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: context.wp(0.12),
            height: context.wp(0.12),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.actionNavy,
            ),
            child: Icon(
              icon,
              size: context.wp(0.06),
              color: AppColors.white,
            ),
          ),
          SizedBox(width: context.wp(0.035)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AppTextWidget(
                  title,
                  fontSize: context.wp(0.043),
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                SizedBox(height: context.hp(0.005)),
                AppTextWidget(
                  body,
                  fontSize: context.wp(0.032),
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                  height: 1.35,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
