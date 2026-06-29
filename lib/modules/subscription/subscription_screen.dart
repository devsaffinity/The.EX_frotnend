import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/subscription/subscription_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class SubscriptionScreen extends GetView<SubscriptionController> {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const _SubscriptionHeader(),
              SizedBox(height: context.hp(0.026)),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: <Widget>[
                    const _PlanOverviewCard(),
                    SizedBox(height: context.hp(0.018)),
                    const _BenefitsCard(),
                    SizedBox(height: context.hp(0.018)),
                    const _PaymentDetailsCard(),
                  ],
                ),
              ),
              SizedBox(height: context.hp(0.02)),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: controller.onViewPlansTap,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.actionNavy),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(vertical: context.hp(0.019)),
                      ),
                      child: AppTextWidget(
                        AppStrings.changePlan,
                        fontSize: context.sp(0.037),
                        fontWeight: FontWeight.w400,
                        color: AppColors.actionNavy,
                      ),
                    ),
                  ),
                  SizedBox(width: context.wp(0.04)),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: controller.onViewPlansTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.actionNavy,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(vertical: context.hp(0.019)),
                      ),
                      child: AppTextWidget(
                        AppStrings.renewPlan,
                        fontSize: context.sp(0.037),
                        fontWeight: FontWeight.w400,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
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

class _PlanOverviewCard extends StatelessWidget {
  const _PlanOverviewCard();

  @override
  Widget build(BuildContext context) {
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
                    color: AppColors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: AppTextWidget(
                    AppStrings.currentPlan,
                    fontSize: context.sp(0.025),
                    fontWeight: FontWeight.w400,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(width: context.wp(0.03)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  AppTextWidget(
                    AppStrings.subscriptionPrice,
                    fontSize: context.sp(0.062),
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                  AppTextWidget(
                    AppStrings.perMonthLabel,
                    fontSize: context.sp(0.031),
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: context.hp(0.02)),
          AppTextWidget(
            AppStrings.premium,
            fontSize: context.sp(0.05),
            fontWeight: FontWeight.w500,
            color: AppColors.white,
          ),
          SizedBox(height: context.hp(0.004)),
          AppTextWidget(
            'Full access · All features',
            fontSize: context.sp(0.031),
            fontWeight: FontWeight.w400,
            color: AppColors.white,
          ),
          SizedBox(height: context.hp(0.026)),
          Container(
            width: double.infinity,
            height: 1,
            color: AppColors.white.withOpacity(0.45),
          ),
          SizedBox(height: context.hp(0.024)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    AppStrings.renewsOn,
                    fontSize: context.sp(0.027),
                    color: AppColors.white,
                  ),
                  SizedBox(height: context.hp(0.004)),
                  AppTextWidget(
                    AppStrings.subscriptionRenewDate,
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
                    AppStrings.trialDaysLeft,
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
                      AppStrings.sevenDays,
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
        color: AppColors.softCream,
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

class _PaymentDetailsCard extends StatelessWidget {
  const _PaymentDetailsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.04),
        vertical: context.hp(0.018),
      ),
      decoration: BoxDecoration(
        color: AppColors.softCream,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          _CardTitle(title: AppStrings.paymentDetails),
          SizedBox(height: 16),
          _PaymentRow(label: AppStrings.paymentMethod, value: AppStrings.externalPaymentLink),
          SizedBox(height: 14),
          _PaymentRow(label: AppStrings.lastRenewal, value: AppStrings.lastRenewalDate),
          SizedBox(height: 14),
          _PaymentRow(label: AppStrings.referenceId, value: AppStrings.subscriptionReferenceId),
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
      color: AppColors.textPrimary,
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
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _PaymentRow extends StatelessWidget {
  final String label;
  final String value;

  const _PaymentRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: AppTextWidget(
            label,
            fontSize: context.sp(0.031),
            fontWeight: FontWeight.w400,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(width: context.wp(0.04)),
        Expanded(
          child: AppTextWidget(
            value,
            fontSize: context.sp(0.031),
            fontWeight: FontWeight.w400,
            color: AppColors.textPrimary,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
