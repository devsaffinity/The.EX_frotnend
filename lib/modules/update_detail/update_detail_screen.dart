import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/update_detail/update_detail_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class UpdateDetailScreen extends GetView<UpdateDetailController> {
  const UpdateDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final update = controller.updateItem;
    final String authorRole =
        update.authorRole ?? AppStrings.communityLeadShort;
    final String detailIntro =
        update.detailIntro ?? AppStrings.logisticsDetailIntro;
    final String detailOutro =
        update.detailOutro ?? AppStrings.logisticsDetailOutro;
    final String detailDate = update.detailDate ?? AppStrings.thursdayApr3;
    final String detailTime = update.detailTime ?? AppStrings.updateDetailTime;
    final String detailVenue =
        update.detailVenue ?? AppStrings.updateDetailVenue;
    final String detailParking =
        update.detailParking ?? AppStrings.parkingValue;

    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  _CircleIconButton(
                    onTap: Get.back,
                    child: SvgPicture.asset(
                      AppAssets.backArrow,
                      width: context.wp(0.043),
                      height: context.wp(0.043),
                      colorFilter: ColorFilter.mode(
                        context.palette.navy,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  SizedBox(width: context.wp(0.035)),
                  Expanded(
                    child: AppTextWidget(
                      AppStrings.update,
                      fontSize: context.sp(0.048),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  PopupMenuButton<String>(
                    color: context.palette.surface,
                    elevation: 8,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    offset: Offset(-context.wp(0.03), context.hp(0.055)),
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                            value: AppStrings.addToCalendar,
                            child: SizedBox(
                              width: context.wp(0.28),
                              child: AppTextWidget(
                                AppStrings.addToCalendar,
                                fontSize: context.sp(0.032),
                              ),
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.share,
                            child: SizedBox(
                              width: context.wp(0.28),
                              child: AppTextWidget(
                                AppStrings.share,
                                fontSize: context.sp(0.032),
                              ),
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.delete,
                            child: SizedBox(
                              width: context.wp(0.28),
                              child: AppTextWidget(
                                AppStrings.delete,
                                fontSize: context.sp(0.032),
                              ),
                            ),
                          ),
                        ],
                    child: _CircleIconButton(
                      onTap: null,
                      child: Icon(
                        Icons.menu_rounded,
                        size: context.wp(0.062),
                        color: context.palette.navy,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.025)),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.only(bottom: context.hp(0.02)),
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.wp(0.045),
                        vertical: context.hp(0.022),
                      ),
                      decoration: BoxDecoration(
                        color: context.palette.tint(Color(0xFFFCFAF3)),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: context.wp(0.03),
                                  vertical: context.hp(0.0075),
                                ),
                                decoration: BoxDecoration(
                                  color: context.palette.navyFill,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    SvgPicture.asset(
                                      update.iconPath,
                                      width: context.wp(0.032),
                                      height: context.wp(0.032),
                                    ),
                                    SizedBox(width: context.wp(0.012)),
                                    AppTextWidget(
                                      update.tag,
                                      fontSize: context.sp(0.027),
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.white,
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              AppTextWidget(
                                update.time,
                                fontSize: context.sp(0.031),
                                color: context.palette.textSecondary,
                              ),
                            ],
                          ),
                          SizedBox(height: context.hp(0.022)),
                          AppTextWidget(
                            update.title,
                            fontSize: context.sp(0.051),
                            fontWeight: FontWeight.w600,
                            color: context.palette.textPrimary,
                            height: 1.25,
                          ),
                          SizedBox(height: context.hp(0.022)),
                          Row(
                            children: <Widget>[
                              Container(
                                width: context.wp(0.098),
                                height: context.wp(0.098),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: context.palette.navyFill,
                                ),
                                child: Center(
                                  child: AppTextWidget(
                                    update.initials,
                                    fontSize: context.sp(0.036),
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              SizedBox(width: context.wp(0.028)),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  AppTextWidget(
                                    update.author,
                                    fontSize: context.sp(0.037),
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: context.hp(0.004)),
                                  AppTextWidget(
                                    authorRole,
                                    fontSize: context.sp(0.029),
                                    color: context.palette.textSecondary,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: context.hp(0.02)),
                    AppTextWidget(
                      detailIntro,
                      fontSize: context.sp(0.036),
                      color: context.palette.textPrimary,
                      height: 1.55,
                    ),
                    SizedBox(height: context.hp(0.02)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.wp(0.045),
                        vertical: context.hp(0.02),
                      ),
                      decoration: BoxDecoration(
                        color: context.palette.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: context.palette.navy),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          AppTextWidget(
                            AppStrings.updatedDetails,
                            fontSize: context.sp(0.035),
                            fontWeight: FontWeight.w600,
                          ),
                          SizedBox(height: context.hp(0.016)),
                          _DetailRow(
                            label: AppStrings.dateLabel,
                            value: detailDate,
                          ),
                          SizedBox(height: context.hp(0.012)),
                          _DetailRow(
                            label: AppStrings.timeLabel,
                            value: detailTime,
                          ),
                          SizedBox(height: context.hp(0.012)),
                          _DetailRow(
                            label: AppStrings.venueLabel,
                            value: detailVenue,
                          ),
                          SizedBox(height: context.hp(0.012)),
                          _DetailRow(
                            label: AppStrings.parkingLabel,
                            value: detailParking,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: context.hp(0.02)),
                    AppTextWidget(
                      detailOutro,
                      fontSize: context.sp(0.036),
                      color: context.palette.textPrimary,
                      height: 1.55,
                    ),
                  ],
                ),
              ),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: context.palette.navy),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: context.hp(0.018),
                        ),
                      ),
                      child: AppTextWidget(
                        AppStrings.addToCalendar,
                        fontSize: context.sp(0.035),
                        fontWeight: FontWeight.w400,
                        color: context.palette.navy,
                      ),
                    ),
                  ),
                  SizedBox(width: context.wp(0.03)),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.palette.navyFill,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: context.hp(0.018),
                        ),
                      ),
                      child: AppTextWidget(
                        AppStrings.share,
                        fontSize: context.sp(0.035),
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

class _CircleIconButton extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;

  const _CircleIconButton({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    final Widget button = Container(
      width: context.wp(0.108),
      height: context.wp(0.108),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.palette.surface,
        border: Border.all(color: context.palette.navy),
      ),
      child: Center(child: child),
    );

    if (onTap == null) {
      return button;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: button,
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: AppTextWidget(
            label,
            fontSize: context.sp(0.031),
            color: context.palette.textSecondary,
          ),
        ),
        Expanded(
          child: AppTextWidget(
            value,
            fontSize: context.sp(0.031),
            color: context.palette.textPrimary,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
