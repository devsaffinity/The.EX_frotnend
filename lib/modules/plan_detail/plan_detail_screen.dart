import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/plan_detail/plan_detail_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/skip_button.dart';
import 'package:get/get.dart';

class PlanDetailScreen extends GetView<PlanDetailController> {
  const PlanDetailScreen({super.key});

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
              _HeaderRow(onSkip: controller.skipToHome),
              SizedBox(height: context.hp(0.04)),
              AppTextWidget(
                controller.plan.title,
                fontSize: context.sp(0.055),
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              SizedBox(height: context.hp(0.012)),
              AppTextWidget(
                AppStrings.monthlyPlanDescription,
                fontSize: context.sp(0.034),
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
                height: 1.4,
              ),
              SizedBox(height: context.hp(0.028)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: context.wp(0.03),
                  vertical: context.hp(0.018),
                ),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: AppColors.border),
                    bottom: BorderSide(color: AppColors.border),
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: AppTextWidget(
                        AppStrings.price,
                        fontSize: context.sp(0.042),
                        fontWeight: FontWeight.w500,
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
                            text: controller.plan.price,
                            style: TextStyle(
                              fontSize: context.sp(0.05),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          TextSpan(
                            text: ' ${controller.plan.duration}',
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
              ),
              SizedBox(height: context.hp(0.03)),
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.zero,
                  physics: const BouncingScrollPhysics(),
                  itemCount: controller.benefits.length + 1,
                  separatorBuilder: (_, __) =>
                      SizedBox(height: context.hp(0.02)),
                  itemBuilder: (BuildContext context, int index) {
                    if (index == controller.benefits.length) {
                      return Padding(
                        padding: EdgeInsets.only(top: context.hp(0.025)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            AppTextWidget(
                              AppStrings.totalAmount,
                              fontSize: context.sp(0.055),
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: context.hp(0.01)),
                            AppTextWidget(
                              controller.totalAmount,
                              fontSize: context.sp(0.06),
                              fontWeight: FontWeight.w700,
                            ),
                            SizedBox(height: context.hp(0.008)),
                            AppTextWidget(
                              controller.renewalNote,
                              fontSize: context.sp(0.032),
                              fontWeight: FontWeight.w400,
                              color: AppColors.textPrimary,
                            ),
                            if (controller.offerText != null) ...<Widget>[
                              SizedBox(height: context.hp(0.006)),
                              AppTextWidget(
                                controller.offerText!,
                                fontSize: context.sp(0.032),
                                fontWeight: FontWeight.w600,
                                color: AppColors.successGreen,
                              ),
                            ],
                          ],
                        ),
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          width: context.wp(0.045),
                          height: context.wp(0.045),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFE69B9B),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.check_rounded,
                              size: context.wp(0.03),
                              color: AppColors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: context.wp(0.025)),
                        Expanded(
                          child: AppTextWidget(
                            controller.benefits[index],
                            fontSize: context.sp(0.036),
                            fontWeight: FontWeight.w400,
                            color: AppColors.textPrimary,
                            height: 1.3,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: context.hp(0.066),
                  child: ElevatedButton(
                    onPressed: controller.isPurchasing.value
                        ? null
                        : controller.onProceedToPaymentTap,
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
                            AppStrings.proceedToPayment,
                            fontSize: context.sp(0.041),
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                            textAlign: TextAlign.center,
                          ),
                  ),
                ),
              ),
              SizedBox(height: context.hp(0.01)),
              // Required on the screen where the purchase is confirmed.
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
                  GestureDetector(
                    onTap: controller.openLegal,
                    child: AppTextWidget(
                      AppStrings.termsOfUse,
                      fontSize: context.sp(0.026),
                      fontWeight: FontWeight.w500,
                      color: AppColors.actionNavy,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  AppTextWidget(
                    '  ·  ',
                    fontSize: context.sp(0.026),
                    color: AppColors.textSecondary,
                  ),
                  GestureDetector(
                    onTap: controller.openLegal,
                    child: AppTextWidget(
                      AppStrings.privacyPolicyLink,
                      fontSize: context.sp(0.026),
                      fontWeight: FontWeight.w500,
                      color: AppColors.actionNavy,
                      decoration: TextDecoration.underline,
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

class _HeaderRow extends StatelessWidget {
  final VoidCallback onSkip;

  const _HeaderRow({required this.onSkip});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const AppBackButton(),
        SizedBox(width: context.wp(0.04)),
        AppTextWidget(
          AppStrings.planDetail,
          fontSize: context.sp(0.047),
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
        const Spacer(),
        SkipButton(onTap: onSkip),
      ],
    );
  }
}
