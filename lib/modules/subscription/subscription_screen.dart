import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/subscription/subscription_controller.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class SubscriptionScreen extends GetView<SubscriptionController> {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const _SubscriptionHeader(),
              SizedBox(height: context.hp(0.026)),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: context.palette.navy,
                      ),
                    );
                  }
                  if (!controller.hasSubscription) {
                    return const _NoSubscriptionState();
                  }
                  return ListView(
                    padding: EdgeInsets.zero,
                    children: <Widget>[
                      const _PlanOverviewCard(),
                      SizedBox(height: context.hp(0.018)),
                      const _BenefitsCard(),
                    ],
                  );
                }),
              ),
              SizedBox(height: context.hp(0.02)),
              Obx(() {
                if (controller.isLoading.value) {
                  return const SizedBox.shrink();
                }
                if (!controller.hasSubscription) {
                  return _PrimaryButton(
                    label: AppStrings.viewPlans,
                    onTap: controller.onViewPlansTap,
                  );
                }
                return Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: controller.onManageTap,
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: context.palette.navy),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: context.hp(0.019),
                          ),
                        ),
                        child: AppTextWidget(
                          AppStrings.manageSubscription,
                          fontSize: context.sp(0.037),
                          fontWeight: FontWeight.w400,
                          color: context.palette.navy,
                        ),
                      ),
                    ),
                    SizedBox(width: context.wp(0.04)),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: controller.onViewPlansTap,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.palette.navyFill,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: context.hp(0.019),
                          ),
                        ),
                        child: AppTextWidget(
                          AppStrings.changePlan,
                          fontSize: context.sp(0.037),
                          fontWeight: FontWeight.w400,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _SubscriptionHeader extends StatelessWidget {
  const _SubscriptionHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const AppBackButton(),
        SizedBox(width: context.wp(0.04)),
        AppTextWidget(
          AppStrings.subscription,
          fontSize: context.sp(0.05),
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }
}

class _PlanOverviewCard extends GetView<SubscriptionController> {
  const _PlanOverviewCard();

  @override
  Widget build(BuildContext context) {
    final SubscriptionStatus? s = controller.status.value;
    final String bigLabel = (s == null || s.priceString.isEmpty)
        ? (s?.planLabel ?? AppStrings.premium)
        : s.priceString;
    final String smallLabel = (s == null || s.priceString.isEmpty)
        ? ''
        : s.durationLabel;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.045),
        vertical: context.hp(0.02),
      ),
      decoration: BoxDecoration(
        gradient: AppColors.subscriptionGradient,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.wp(0.03),
                    vertical: context.hp(0.005),
                  ),
                  decoration: BoxDecoration(
                    color: context.palette.surface.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: AppTextWidget(
                    AppStrings.currentPlan,
                    fontSize: context.sp(0.025),
                    fontWeight: FontWeight.w400,
                    color: context.palette.textPrimary,
                  ),
                ),
              ),
              SizedBox(width: context.wp(0.03)),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    AppTextWidget(
                      bigLabel,
                      fontSize: context.sp(0.062),
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (smallLabel.isNotEmpty)
                      AppTextWidget(
                        smallLabel,
                        fontSize: context.sp(0.031),
                        fontWeight: FontWeight.w400,
                        color: AppColors.white,
                      ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(0.02)),
          AppTextWidget(
            s?.planLabel ?? AppStrings.premium,
            fontSize: context.sp(0.05),
            fontWeight: FontWeight.w500,
            color: AppColors.white,
          ),
          SizedBox(height: context.hp(0.004)),
          AppTextWidget(
            AppStrings.fullAccessFeatures,
            fontSize: context.sp(0.031),
            fontWeight: FontWeight.w400,
            color: AppColors.white,
          ),
          SizedBox(height: context.hp(0.026)),
          Container(
            width: double.infinity,
            height: 1,
            color: context.palette.surface.withValues(alpha: 0.45),
          ),
          SizedBox(height: context.hp(0.024)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    controller.expiryLeadLabel,
                    fontSize: context.sp(0.027),
                    color: AppColors.white,
                  ),
                  SizedBox(height: context.hp(0.004)),
                  AppTextWidget(
                    (s?.isLifetime ?? false)
                        ? AppStrings.lifetimeAccessValue
                        : controller.expiryDateLabel,
                    fontSize: context.sp(0.033),
                    fontWeight: FontWeight.w500,
                    color: AppColors.white,
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  AppTextWidget(
                    AppStrings.statusLabel,
                    fontSize: context.sp(0.027),
                    color: AppColors.white,
                  ),
                  SizedBox(height: context.hp(0.004)),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(0.035),
                      vertical: context.hp(0.005),
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.subscriptionGold,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: AppTextWidget(
                      controller.statusChipLabel,
                      fontSize: context.sp(0.0255),
                      fontWeight: FontWeight.w400,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NoSubscriptionState extends StatelessWidget {
  const _NoSubscriptionState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: context.wp(0.2),
            height: context.wp(0.2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.palette.tint(AppColors.softCream),
            ),
            child: Icon(
              Icons.workspace_premium_outlined,
              size: context.wp(0.1),
              color: context.palette.navy,
            ),
          ),
          SizedBox(height: context.hp(0.024)),
          AppTextWidget(
            AppStrings.noSubscriptionTitle,
            fontSize: context.sp(0.046),
            fontWeight: FontWeight.w600,
            color: context.palette.textPrimary,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.hp(0.01)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.wp(0.06)),
            child: AppTextWidget(
              AppStrings.noSubscriptionBody,
              fontSize: context.sp(0.032),
              color: context.palette.textSecondary,
              textAlign: TextAlign.center,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _PrimaryButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.palette.navyFill,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: EdgeInsets.symmetric(vertical: context.hp(0.019)),
        ),
        child: AppTextWidget(
          label,
          fontSize: context.sp(0.037),
          fontWeight: FontWeight.w500,
          color: AppColors.white,
        ),
      ),
    );
  }
}

class _BenefitsCard extends StatelessWidget {
  const _BenefitsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.04),
        vertical: context.hp(0.018),
      ),
      decoration: BoxDecoration(
        color: context.palette.tint(AppColors.softCream),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          _CardTitle(title: AppStrings.membershipBenefits),
          SizedBox(height: 14),
          _BenefitRow(text: AppStrings.benefitPrivateCommunity),
          SizedBox(height: 12),
          _BenefitRow(text: AppStrings.benefitCohortDiscussions),
          SizedBox(height: 12),
          _BenefitRow(text: AppStrings.benefitFutureUpdates),
          SizedBox(height: 12),
          _BenefitRow(text: AppStrings.benefitPremiumEngagement),
        ],
      ),
    );
  }
}

class _CardTitle extends StatelessWidget {
  final String title;

  const _CardTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return AppTextWidget(
      title,
      fontSize: context.sp(0.027),
      fontWeight: FontWeight.w400,
      color: context.palette.textPrimary,
    );
  }
}

class _BenefitRow extends StatelessWidget {
  final String text;

  const _BenefitRow({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: context.wp(0.042),
          height: context.wp(0.042),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.dustyRose,
          ),
          child: Icon(
            Icons.check_rounded,
            size: context.wp(0.028),
            color: AppColors.white,
          ),
        ),
        SizedBox(width: context.wp(0.028)),
        Expanded(
          child: AppTextWidget(
            text,
            fontSize: context.sp(0.04),
            fontWeight: FontWeight.w400,
            color: context.palette.textPrimary,
          ),
        ),
      ],
    );
  }
}
