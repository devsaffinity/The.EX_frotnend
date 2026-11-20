import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class ContinueSecurePaymentDialog extends StatelessWidget {
  final VoidCallback onContinue;

  const ContinueSecurePaymentDialog({super.key, required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return _SubscriptionDialogFrame(
      children: <Widget>[
        AppTextWidget(
          AppStrings.continueToSecurePayment,
          fontSize: context.sp(0.048),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
          height: 1.18,
        ),
        SizedBox(height: context.hp(0.014)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.wp(0.02)),
          child: AppTextWidget(
            AppStrings.continueToSecurePaymentBody,
            fontSize: context.sp(0.032),
            fontWeight: FontWeight.w400,
            color: context.palette.textPrimary,
            textAlign: TextAlign.center,
            height: 1.35,
          ),
        ),
        SizedBox(height: context.hp(0.028)),
        Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton(
                onPressed: Get.back,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: context.palette.navy),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.012)),
                ),
                child: AppTextWidget(
                  AppStrings.cancel,
                  fontSize: context.sp(0.031),
                  fontWeight: FontWeight.w400,
                  color: context.palette.navy,
                ),
              ),
            ),
            SizedBox(width: context.wp(0.03)),
            Expanded(
              child: ElevatedButton(
                onPressed: onContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.palette.navyFill,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.012)),
                ),
                child: AppTextWidget(
                  AppStrings.continueText,
                  fontSize: context.sp(0.031),
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class SubscriptionActivatedDialog extends StatelessWidget {
  final VoidCallback onGoHome;

  /// Label for the confirm button. Defaults to "Go to Home"; the purchase
  /// flow overrides it to send the new subscriber straight to the content
  /// their subscription just unlocked.
  final String actionLabel;

  const SubscriptionActivatedDialog({
    super.key,
    required this.onGoHome,
    this.actionLabel = AppStrings.goToHome,
  });

  @override
  Widget build(BuildContext context) {
    return _SubscriptionDialogFrame(
      children: <Widget>[
        SvgPicture.asset(
          AppAssets.purchaseConfirmed,
          width: context.wp(0.18),
          height: context.wp(0.18),
        ),
        SizedBox(height: context.hp(0.018)),
        AppTextWidget(
          AppStrings.subscriptionActivated,
          fontSize: context.sp(0.045),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
          height: 1.18,
        ),
        SizedBox(height: context.hp(0.01)),
        AppTextWidget(
          AppStrings.subscriptionActivatedBody,
          fontSize: context.sp(0.031),
          fontWeight: FontWeight.w400,
          color: context.palette.textPrimary,
          textAlign: TextAlign.center,
          height: 1.35,
        ),
        SizedBox(height: context.hp(0.026)),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onGoHome,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.palette.navyFill,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: EdgeInsets.symmetric(vertical: context.hp(0.013)),
            ),
            child: AppTextWidget(
              actionLabel,
              fontSize: context.sp(0.032),
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class SubscriptionFailedDialog extends StatelessWidget {
  final VoidCallback onTryAgain;

  /// Optional store/RevenueCat error to show instead of the generic body.
  final String? message;

  const SubscriptionFailedDialog({
    super.key,
    required this.onTryAgain,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return _SubscriptionDialogFrame(
      children: <Widget>[
        SvgPicture.asset(
          AppAssets.purchaseFailed,
          width: context.wp(0.18),
          height: context.wp(0.18),
        ),
        SizedBox(height: context.hp(0.018)),
        AppTextWidget(
          AppStrings.subscriptionFailed,
          fontSize: context.sp(0.045),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.01)),
        AppTextWidget(
          message ?? AppStrings.subscriptionFailedBody,
          fontSize: context.sp(0.031),
          fontWeight: FontWeight.w400,
          color: context.palette.textPrimary,
          textAlign: TextAlign.center,
          height: 1.35,
        ),
        SizedBox(height: context.hp(0.028)),
        Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton(
                onPressed: onTryAgain,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: context.palette.navy),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.012)),
                ),
                child: AppTextWidget(
                  AppStrings.tryAgain,
                  fontSize: context.sp(0.031),
                  fontWeight: FontWeight.w400,
                  color: context.palette.navy,
                ),
              ),
            ),
            SizedBox(width: context.wp(0.03)),
            Expanded(
              child: ElevatedButton(
                onPressed: Get.back,
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.palette.navyFill,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.012)),
                ),
                child: AppTextWidget(
                  AppStrings.support,
                  fontSize: context.sp(0.031),
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SubscriptionDialogFrame extends StatelessWidget {
  final List<Widget> children;

  const _SubscriptionDialogFrame({required this.children});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: EdgeInsets.symmetric(horizontal: context.wp(0.08)),
      child: Stack(
        children: <Widget>[
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: context.hp(0.006)),
            padding: EdgeInsets.fromLTRB(
              context.wp(0.06),
              context.hp(0.04),
              context.wp(0.06),
              context.hp(0.03),
            ),
            decoration: BoxDecoration(
              color: context.palette.surface,
              borderRadius: BorderRadius.circular(8),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: AppColors.overlay.withValues(alpha: 0.12),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: children),
          ),
          Positioned(
            top: context.hp(0.012),
            right: context.wp(0.025),
            child: InkWell(
              onTap: Get.back,
              borderRadius: BorderRadius.circular(20),
              child: Icon(
                Icons.close_rounded,
                size: context.wp(0.05),
                color: context.palette.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
