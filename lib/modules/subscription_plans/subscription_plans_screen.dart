import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/subscription_plans/subscription_plans_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/skip_button.dart';
import 'package:get/get.dart';

class SubscriptionPlansScreen extends GetView<SubscriptionPlansController> {
  const SubscriptionPlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.045, vertical: 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: context.hp(0.01)),
              Align(
                alignment: Alignment.centerRight,
                child: SkipButton(onTap: controller.skipToHome),
              ),
              SizedBox(height: context.hp(0.006)),
              AppTextWidget(
                AppStrings.subscriptionPlans,
                fontSize: context.sp(0.047),
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              SizedBox(height: context.hp(0.004)),
              AppTextWidget(
                AppStrings.selectSuitablePlan,
                fontSize: context.sp(0.03),
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
              ),
              SizedBox(height: context.hp(0.03)),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.actionNavy,
                      ),
                    );
                  }
                  if (controller.plans.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.wp(0.06),
                        ),
                        child: AppTextWidget(
                          AppStrings.plansUnavailable,
                          fontSize: context.sp(0.034),
                          color: AppColors.textSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: List<Widget>.generate(controller.plans.length, (
                        int index,
                      ) {
                        final SubscriptionPlanModel plan =
                            controller.plans[index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: context.hp(0.018)),
                          child: _PlanCard(
                            plan: plan,
                            features: controller.features,
                            isSelected:
                                controller.selectedPlanIndex.value == index,
                            onTap: () => controller.selectPlan(index),
                          ),
                        );
                      }),
                    ),
                  );
                }),
              ),
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: context.hp(0.066),
                  child: ElevatedButton(
                    onPressed: controller.plans.isEmpty
                        ? null
                        : controller.onSubscribeNowTap,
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
                    child: AppTextWidget(
                      AppStrings.subscribeNow,
                      fontSize: context.sp(0.041),
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              const _PurchaseFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Restore action, auto-renew terms, and Terms/Privacy links.
///
/// App Review rejects subscription paywalls that omit any of these, so they
/// live directly under the purchase button rather than buried in Settings.
class _PurchaseFooter extends GetView<SubscriptionPlansController> {
  const _PurchaseFooter();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        SizedBox(height: context.hp(0.006)),
        Obx(
          () => TextButton(
            onPressed: controller.isRestoring.value
                ? null
                : controller.restore,
            child: AppTextWidget(
              AppStrings.restorePurchases,
              fontSize: context.sp(0.032),
              fontWeight: FontWeight.w500,
              color: AppColors.actionNavy,
            ),
          ),
        ),
        AppTextWidget(
          AppStrings.autoRenewNotice,
          fontSize: context.sp(0.024),
          fontWeight: FontWeight.w400,
          color: AppColors.textSecondary,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.008)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _LegalLink(
              label: AppStrings.termsOfUse,
              onTap: controller.openLegal,
            ),
            AppTextWidget(
              '  ·  ',
              fontSize: context.sp(0.026),
              color: AppColors.textSecondary,
            ),
            _LegalLink(
              label: AppStrings.privacyPolicyLink,
              onTap: controller.openLegal,
            ),
          ],
        ),
      ],
    );
  }
}

class _LegalLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LegalLink({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppTextWidget(
        label,
        fontSize: context.sp(0.026),
        fontWeight: FontWeight.w500,
        color: AppColors.actionNavy,
        decoration: TextDecoration.underline,
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final SubscriptionPlanModel plan;
  final List<String> features;
  final bool isSelected;
  final VoidCallback onTap;

  const _PlanCard({
    required this.plan,
    required this.features,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: context.wp(0.04),
          vertical: context.hp(0.02),
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFDF8),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? AppColors.actionNavy : Colors.transparent,
            width: isSelected ? 1 : 0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Row(
                    children: <Widget>[
                      AppTextWidget(
                        plan.title,
                        fontSize: context.sp(0.039),
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                      if (plan.badge != null) ...<Widget>[
                        SizedBox(width: context.wp(0.02)),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: context.wp(0.028),
                            vertical: context.hp(0.004),
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.successGreen,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: AppTextWidget(
                            plan.badge!,
                            fontSize: context.sp(0.024),
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontFamily: AppStrings.fontFamily,
                      color: AppColors.textPrimary,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: plan.price,
                        style: TextStyle(
                          fontSize: context.sp(0.052),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(
                        text: ' ${plan.duration}',
                        style: TextStyle(
                          fontSize: context.sp(0.03),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (plan.offerText != null) ...<Widget>[
              SizedBox(height: context.hp(0.008)),
              AppTextWidget(
                plan.offerText!,
                fontSize: context.sp(0.029),
                fontWeight: FontWeight.w600,
                color: AppColors.successGreen,
              ),
            ],
            SizedBox(height: context.hp(0.02)),
            ...features.map(
              (String feature) => Padding(
                padding: EdgeInsets.only(bottom: context.hp(0.012)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.only(top: context.hp(0.001)),
                      child: Icon(
                        Icons.check_circle_outline_rounded,
                        size: context.wp(0.04),
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(width: context.wp(0.02)),
                    Expanded(
                      child: AppTextWidget(
                        feature,
                        fontSize: context.sp(0.031),
                        fontWeight: FontWeight.w400,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
