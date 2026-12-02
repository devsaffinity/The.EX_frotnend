import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

import 'welcome_controller.dart';

class WelcomeScreen extends GetView<WelcomeController> {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.subscriptionGold,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            context.wp(0.065),
            context.hp(0.014),
            context.wp(0.065),
            context.hp(0.018),
          ),
          child: Column(
            children: <Widget>[
              Expanded(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: EdgeInsets.only(top: context.hp(0.02)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Image.asset(
                          AppAssets.theExLogo,
                          width: context
                              .wp(0.325)
                              .clamp(118.0, 150.0)
                              .toDouble(),
                          fit: BoxFit.contain,
                        ),
                        SizedBox(height: context.hp(0.014)),
                        SizedBox(
                          height: context.hp(0.385),
                          child: const _IntroImageSection(),
                        ),
                        SizedBox(height: context.hp(0.014)),
                        Padding(
                          padding: context.symmetricPadding(horizontal: 0.06),
                          child: AppTextWidget(
                            AppStrings.welcomeTitle,
                            fontSize: context.wp(0.056),
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                            textAlign: TextAlign.center,
                            height: 1.14,
                          ),
                        ),
                        SizedBox(height: context.hp(0.008)),
                        Padding(
                          padding: context.symmetricPadding(horizontal: 0.05),
                          child: AppTextWidget(
                            AppStrings.welcomeSubtitle,
                            fontSize: context.wp(0.034),
                            fontWeight: FontWeight.w400,
                            color: AppColors.white,
                            textAlign: TextAlign.center,
                            height: 1.32,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: context.hp(0.062),
                child: ElevatedButton(
                  onPressed: controller.onEnterAccessCodeTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.actionNavy,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  child: AppTextWidget(
                    AppStrings.enterAccessCode,
                    fontSize: context.wp(0.037),
                    fontWeight: FontWeight.w400,
                    color: AppColors.actionNavy,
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

class _IntroImageSection extends StatelessWidget {
  const _IntroImageSection();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: context.wp(0.82),
          maxHeight: context.hp(0.37),
        ),
        child: Image.asset(AppAssets.introImage, fit: BoxFit.contain),
      ),
    );
  }
}
