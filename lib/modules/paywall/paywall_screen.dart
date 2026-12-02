import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/paywall/paywall_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class PaywallScreen extends GetView<PaywallController> {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.055, vertical: 0.018),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Align(
                alignment: Alignment.centerLeft,
                child: AppBackButton(size: 40),
              ),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: <Widget>[
                    SizedBox(height: context.hp(0.02)),
                    Center(
                      child: Container(
                        width: context.wp(0.2),
                        height: context.wp(0.2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.palette.navyFill,
                        ),
                        child: Icon(
                          Icons.workspace_premium_rounded,
                          size: context.wp(0.1),
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: context.hp(0.024)),
                    AppTextWidget(
                      AppStrings.unlockContentLibrary,
                      fontSize: context.sp(0.058),
                      fontWeight: FontWeight.w700,
                      color: context.palette.textPrimary,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: context.hp(0.008)),
                    AppTextWidget(
                      AppStrings.paywallSubtitle,
                      fontSize: context.sp(0.032),
                      color: context.palette.textSecondary,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: context.hp(0.028)),
                    _Feature(text: AppStrings.paywallFeatureOne),
                    _Feature(text: AppStrings.paywallFeatureTwo),
                    _Feature(text: AppStrings.paywallFeatureThree),
                    SizedBox(height: context.hp(0.028)),
                    Obx(() {
                      if (controller.isLoading.value) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: context.hp(0.04),
                          ),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: context.palette.primary,
                            ),
                          ),
                        );
                      }
                      if (controller.packages.isEmpty) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: context.hp(0.02),
                          ),
                          child: AppTextWidget(
                            AppStrings.plansUnavailable,
                            fontSize: context.sp(0.032),
                            color: context.palette.textSecondary,
                            textAlign: TextAlign.center,
                          ),
                        );
                      }
                      return Column(
                        children: controller.packages
                            .map(
                              (Package p) => _PlanOption(
                                title: controller.titleOf(p),
                                subtitle: controller.subtitleOf(p),
                                price: controller.priceOf(p),
                                selected: controller.selected.value == p,
                                onTap: () => controller.select(p),
                              ),
                            )
                            .toList(),
                      );
                    }),
                  ],
                ),
              ),
              Obx(
                () => Column(
                  children: <Widget>[
                    SizedBox(
                      width: double.infinity,
                      height: context.hp(0.066),
                      child: ElevatedButton(
                        onPressed:
                            controller.isPurchasing.value ||
                                controller.packages.isEmpty
                            ? null
                            : controller.subscribe,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.palette.navyFill,
                          disabledBackgroundColor: context.palette.navyFill
                              .withValues(alpha: 0.5),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(32),
                          ),
                        ),
                        child: controller.isPurchasing.value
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
                                AppStrings.subscribe,
                                fontSize: context.sp(0.041),
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              ),
                      ),
                    ),
                    SizedBox(height: context.hp(0.008)),
                    TextButton(
                      onPressed: controller.isPurchasing.value
                          ? null
                          : controller.restore,
                      child: AppTextWidget(
                        AppStrings.restorePurchases,
                        fontSize: context.sp(0.032),
                        fontWeight: FontWeight.w500,
                        color: context.palette.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  final String text;

  const _Feature({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.hp(0.014)),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.check_circle_rounded,
            size: context.wp(0.052),
            color: AppColors.dustyRose,
          ),
          SizedBox(width: context.wp(0.03)),
          Expanded(
            child: AppTextWidget(
              text,
              fontSize: context.sp(0.033),
              color: context.palette.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final bool selected;
  final VoidCallback onTap;

  const _PlanOption({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(0.014)),
        padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.02),
        decoration: BoxDecoration(
          color: context.palette.tint(Color(0xFFFFFDF8)),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? context.palette.navy : context.palette.border,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: <Widget>[
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_unchecked_rounded,
              size: context.wp(0.055),
              color: selected
                  ? context.palette.navy
                  : context.palette.textSecondary,
            ),
            SizedBox(width: context.wp(0.03)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    title,
                    fontSize: context.sp(0.037),
                    fontWeight: FontWeight.w600,
                    color: context.palette.textPrimary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: context.hp(0.003)),
                  AppTextWidget(
                    subtitle,
                    fontSize: context.sp(0.028),
                    color: context.palette.textSecondary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: context.wp(0.02)),
            AppTextWidget(
              price,
              fontSize: context.sp(0.042),
              fontWeight: FontWeight.w700,
              color: context.palette.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}
