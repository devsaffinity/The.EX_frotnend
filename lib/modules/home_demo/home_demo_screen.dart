import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/home_demo/home_demo_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class HomeDemoScreen extends GetView<HomeDemoController> {
  const HomeDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.06, vertical: 0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              AppTextWidget(
                'Home Demo',
                fontSize: context.sp(0.07),
                fontWeight: FontWeight.w600,
                color: context.palette.textPrimary,
              ),
              SizedBox(height: context.hp(0.008)),
              AppTextWidget(
                'Choose which home state you want to show to the client.',
                fontSize: context.sp(0.036),
                fontWeight: FontWeight.w400,
                color: context.palette.textSecondary,
              ),
              SizedBox(height: context.hp(0.035)),
              _DemoCard(
                title: 'New User Demo',
                subtitle:
                    'Shows "No Upcoming Event for you" with quick actions and updates.',
                buttonText: 'Open New User Home',
                onTap: controller.openNewUserHome,
              ),
              SizedBox(height: context.hp(0.02)),
              _DemoCard(
                title: 'Existing User Demo',
                subtitle:
                    'Shows countdown card, speakers, schedule and the regular home view.',
                buttonText: 'Open Existing User Home',
                onTap: controller.openExistingUserHome,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DemoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onTap;

  const _DemoCard({
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.025),
      decoration: BoxDecoration(
        color: context.palette.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppTextWidget(
            title,
            fontSize: context.sp(0.052),
            fontWeight: FontWeight.w600,
            color: context.palette.textPrimary,
          ),
          SizedBox(height: context.hp(0.008)),
          AppTextWidget(
            subtitle,
            fontSize: context.sp(0.036),
            fontWeight: FontWeight.w400,
            color: context.palette.textSecondary,
            height: 1.45,
          ),
          SizedBox(height: context.hp(0.02)),
          SizedBox(
            width: double.infinity,
            height: context.hp(0.062),
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: context.palette.navyFill,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32),
                ),
              ),
              child: AppTextWidget(
                buttonText,
                fontSize: context.sp(0.04),
                fontWeight: FontWeight.w500,
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
