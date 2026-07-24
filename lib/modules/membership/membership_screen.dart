import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/membership/membership_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/skip_button.dart';
import 'package:get/get.dart';

class MembershipScreen extends GetView<MembershipController> {
  const MembershipScreen({super.key});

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
            context.hp(0.022),
          ),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  const AppBackButton(),
                  SizedBox(width: context.wp(0.035)),
                  AppTextWidget(
                    AppStrings.membership,
                    fontSize: context.wp(0.045),
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                  const Spacer(),
                  SkipButton(onTap: controller.skipToHome),
                ],
              ),
              SizedBox(height: context.hp(0.045)),
              Image.asset(
                AppAssets.membershipPic,
                width: context.wp(0.42),
                height: context.hp(0.2),
                fit: BoxFit.contain,
              ),
              SizedBox(height: context.hp(0.025)),
              AppTextWidget(
                AppStrings.continueYourJourney,
                fontSize: context.wp(0.065),
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: context.hp(0.01)),
              AppTextWidget(
                AppStrings.continueJourneySubtitle,
                fontSize: context.wp(0.036),
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
                textAlign: TextAlign.center,
                height: 1.35,
              ),
              SizedBox(height: context.hp(0.045)),
              const _MembershipFeatureTile(
                iconPath: AppAssets.clarityNo,
                title: AppStrings.lifelongCohortAccess,
                subtitle: AppStrings.lifelongCohortAccessBody,
              ),
              SizedBox(height: 18),
              const _MembershipFeatureTile(
                iconPath: AppAssets.solarLibrary,
                title: AppStrings.fullResourceLibrary,
                subtitle: AppStrings.fullResourceLibraryBody,
              ),
              SizedBox(height: 18),
              const _MembershipFeatureTile(
                iconPath: AppAssets.subwayCall,
                title: AppStrings.liveMonthlyCalls,
                subtitle: AppStrings.liveMonthlyCallsBody,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: context.hp(0.064),
                child: ElevatedButton(
                  onPressed: controller.onViewPlansTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.actionNavy,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: AppTextWidget(
                    AppStrings.viewPlans,
                    fontSize: context.wp(0.039),
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MembershipFeatureTile extends StatelessWidget {
  final String iconPath;
  final String title;
  final String subtitle;

  const _MembershipFeatureTile({
    required this.iconPath,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: context.wp(0.09),
          height: context.wp(0.09),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFFFF7F1),
          ),
          child: Center(
            child: SvgPicture.asset(
              iconPath,
              width: context.wp(0.043),
              height: context.wp(0.043),
              colorFilter: const ColorFilter.mode(
                AppColors.dustyRose,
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
                fontSize: context.wp(0.043),
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
              SizedBox(height: context.hp(0.004)),
              AppTextWidget(
                subtitle,
                fontSize: context.wp(0.032),
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
                height: 1.35,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
