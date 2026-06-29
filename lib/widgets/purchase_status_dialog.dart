import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class ContinuePaymentDialog extends StatelessWidget {
  final VoidCallback onContinue;

  const ContinuePaymentDialog({
    super.key,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return _PurchaseDialogFrame(
      showClose: true,
      children: <Widget>[
        AppTextWidget(
          AppStrings.continueToPayment,
          fontSize: context.sp(0.04),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.01)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.wp(0.035)),
          child: AppTextWidget(
            AppStrings.continueToPaymentBody,
            fontSize: context.sp(0.028),
            color: AppColors.textPrimary,
            textAlign: TextAlign.center,
            height: 1.35,
          ),
        ),
        SizedBox(height: context.hp(0.022)),
        Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton(
                onPressed: Get.back,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.bg_color),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.012)),
                ),
                child: AppTextWidget(
                  AppStrings.cancel,
                  fontSize: context.sp(0.028),
                  fontWeight: FontWeight.w400,
                  color: AppColors.actionNavy,
                ),
              ),
            ),
            SizedBox(width: context.wp(0.025)),
            Expanded(
              child: ElevatedButton(
                onPressed: onContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.actionNavy,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.012)),
                ),
                child: AppTextWidget(
                  AppStrings.continueText,
                  fontSize: context.sp(0.028),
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

class CheckingPaymentDialog extends StatelessWidget {
  const CheckingPaymentDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return _PurchaseDialogFrame(
      showClose: true,
      children: <Widget>[
        AppTextWidget(
          AppStrings.checkingPaymentStatus,
          fontSize: context.sp(0.044),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.024)),
        SvgPicture.asset(
          AppAssets.loading,
          width: context.wp(0.22),
          height: context.wp(0.22),
        ),
        SizedBox(height: context.hp(0.024)),
        AppTextWidget(
          AppStrings.checkingPaymentStatusBody,
          fontSize: context.sp(0.032),
          color: AppColors.textPrimary,
          textAlign: TextAlign.center,
          height: 1.35,
        ),
      ],
    );
  }
}

class PurchaseConfirmedDialog extends StatelessWidget {
  final VoidCallback onViewEventDetails;

  const PurchaseConfirmedDialog({
    super.key,
    required this.onViewEventDetails,
  });

  @override
  Widget build(BuildContext context) {
    return _PurchaseDialogFrame(
      showClose: true,
      children: <Widget>[
        SvgPicture.asset(
          AppAssets.purchaseConfirmed,
          width: context.wp(0.19),
          height: context.wp(0.19),
        ),
        SizedBox(height: context.hp(0.018)),
        AppTextWidget(
          AppStrings.ticketPurchaseConfirmed,
          fontSize: context.sp(0.046),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
          height: 1.15,
        ),
        SizedBox(height: context.hp(0.01)),
        AppTextWidget(
          AppStrings.ticketPurchaseConfirmedBody,
          fontSize: context.sp(0.032),
          color: AppColors.textPrimary,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.022)),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onViewEventDetails,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.actionNavy,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: EdgeInsets.symmetric(vertical: context.hp(0.013)),
            ),
            child: AppTextWidget(
              AppStrings.viewEventDetails,
              fontSize: context.sp(0.034),
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class PurchaseFailedDialog extends StatelessWidget {
  final VoidCallback onTryAgain;

  const PurchaseFailedDialog({
    super.key,
    required this.onTryAgain,
  });

  @override
  Widget build(BuildContext context) {
    return _PurchaseDialogFrame(
      showClose: true,
      children: <Widget>[
        SvgPicture.asset(
          AppAssets.purchaseFailed,
          width: context.wp(0.2),
          height: context.wp(0.2),
        ),
        SizedBox(height: context.hp(0.018)),
        AppTextWidget(
          AppStrings.purchaseFailedTitle,
          fontSize: context.sp(0.052),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.01)),
        AppTextWidget(
          AppStrings.purchaseFailedBody,
          fontSize: context.sp(0.038),
          color: AppColors.textPrimary,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.03)),
        Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton(
                onPressed: onTryAgain,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.bg_color),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.012)),
                ),
                child: AppTextWidget(
                  AppStrings.tryAgain,
                  fontSize: context.sp(0.038),
                  fontWeight: FontWeight.w400,
                  color: AppColors.actionNavy,
                ),
              ),
            ),
            SizedBox(width: context.wp(0.025)),
            Expanded(
              child: ElevatedButton(
                onPressed: Get.back,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.actionNavy,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.012)),
                ),
                child: AppTextWidget(
                  AppStrings.support,
                  fontSize: context.sp(0.038),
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

class _PurchaseDialogFrame extends StatelessWidget {
  final List<Widget> children;
  final bool showClose;

  const _PurchaseDialogFrame({
    required this.children,
    this.showClose = false,
  });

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
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: AppColors.overlay.withOpacity(0.12),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: children,
            ),
          ),
          if (showClose)
            Positioned(
              top: context.hp(0.012),
              right: context.wp(0.025),
              child: InkWell(
                onTap: Get.back,
                borderRadius: BorderRadius.circular(20),
                child: Icon(
                  Icons.close_rounded,
                  size: context.wp(0.05),
                  color: AppColors.textPrimary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
