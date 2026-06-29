import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class ContinueBookingDialog extends StatelessWidget {
  final VoidCallback onContinue;

  const ContinueBookingDialog({
    super.key,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return _HotelBookingDialogFrame(
      children: <Widget>[
        AppTextWidget(
          AppStrings.continueToBooking,
          fontSize: context.sp(0.04),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.01)),
        AppTextWidget(
          AppStrings.continueToBookingBody,
          fontSize: context.sp(0.027),
          color: AppColors.textPrimary,
          textAlign: TextAlign.center,
          height: 1.35,
        ),
        SizedBox(height: context.hp(0.024)),
        Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton(
                onPressed: Get.back,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.bg_color),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.011)),
                ),
                child: AppTextWidget(
                  AppStrings.cancel,
                  fontSize: context.sp(0.027),
                  fontWeight: FontWeight.w400,
                  color: AppColors.actionNavy,
                ),
              ),
            ),
            SizedBox(width: context.wp(0.035)),
            Expanded(
              child: ElevatedButton(
                onPressed: onContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.actionNavy,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.011)),
                ),
                child: AppTextWidget(
                  AppStrings.continueText,
                  fontSize: context.sp(0.027),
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

class CheckingBookingDialog extends StatelessWidget {
  const CheckingBookingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return _HotelBookingDialogFrame(
      children: <Widget>[
        AppTextWidget(
          AppStrings.checkingBookingStatus,
          fontSize: context.sp(0.039),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.02)),
        Image.asset(
          AppAssets.loading,
          width: context.wp(0.18),
          height: context.wp(0.18),
        ),
        SizedBox(height: context.hp(0.02)),
        AppTextWidget(
          AppStrings.checkingBookingStatusBody,
          fontSize: context.sp(0.027),
          color: AppColors.textPrimary,
          textAlign: TextAlign.center,
          height: 1.35,
        ),
      ],
    );
  }
}

class HotelBookingConfirmedDialog extends StatelessWidget {
  final VoidCallback onViewEventDetails;

  const HotelBookingConfirmedDialog({
    super.key,
    required this.onViewEventDetails,
  });

  @override
  Widget build(BuildContext context) {
    return _HotelBookingDialogFrame(
      children: <Widget>[
        SvgPicture.asset(
          AppAssets.purchaseConfirmed,
          width: context.wp(0.16),
          height: context.wp(0.16),
        ),
        SizedBox(height: context.hp(0.018)),
        AppTextWidget(
          AppStrings.hotelBookingConfirmed,
          fontSize: context.sp(0.041),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
          height: 1.15,
        ),
        SizedBox(height: context.hp(0.01)),
        AppTextWidget(
          AppStrings.hotelBookingConfirmedBody,
          fontSize: context.sp(0.027),
          color: AppColors.textPrimary,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.024)),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onViewEventDetails,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.actionNavy,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              padding: EdgeInsets.symmetric(vertical: context.hp(0.013)),
            ),
            child: AppTextWidget(
              AppStrings.viewEventDetails,
              fontSize: context.sp(0.03),
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class HotelBookingFailedDialog extends StatelessWidget {
  final VoidCallback onTryAgain;

  const HotelBookingFailedDialog({
    super.key,
    required this.onTryAgain,
  });

  @override
  Widget build(BuildContext context) {
    return _HotelBookingDialogFrame(
      children: <Widget>[
        SvgPicture.asset(
          AppAssets.purchaseFailed,
          width: context.wp(0.17),
          height: context.wp(0.17),
        ),
        SizedBox(height: context.hp(0.018)),
        AppTextWidget(
          AppStrings.bookingFailedTitle,
          fontSize: context.sp(0.042),
          fontWeight: FontWeight.w600,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.01)),
        AppTextWidget(
          AppStrings.bookingFailedBody,
          fontSize: context.sp(0.027),
          color: AppColors.textPrimary,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.hp(0.024)),
        Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton(
                onPressed: onTryAgain,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.bg_color),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.011)),
                ),
                child: AppTextWidget(
                  AppStrings.tryAgain,
                  fontSize: context.sp(0.027),
                  fontWeight: FontWeight.w400,
                  color: AppColors.actionNavy,
                ),
              ),
            ),
            SizedBox(width: context.wp(0.035)),
            Expanded(
              child: ElevatedButton(
                onPressed: Get.back,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.actionNavy,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.011)),
                ),
                child: AppTextWidget(
                  AppStrings.support,
                  fontSize: context.sp(0.027),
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

class _HotelBookingDialogFrame extends StatelessWidget {
  final List<Widget> children;

  const _HotelBookingDialogFrame({required this.children});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: EdgeInsets.symmetric(horizontal: context.wp(0.12)),
      child: Stack(
        children: <Widget>[
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: context.hp(0.006)),
            padding: EdgeInsets.fromLTRB(
              context.wp(0.055),
              context.hp(0.034),
              context.wp(0.055),
              context.hp(0.026),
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
          Positioned(
            top: context.hp(0.012),
            right: context.wp(0.025),
            child: InkWell(
              onTap: Get.back,
              borderRadius: BorderRadius.circular(20),
              child: Icon(
                Icons.close_rounded,
                size: context.wp(0.04),
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
