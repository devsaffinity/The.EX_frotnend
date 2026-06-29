import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class TicketDetailScreen extends GetView<TicketDetailController> {
  const TicketDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ticket = controller.ticket;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  InkWell(
                    onTap: Get.back,
                    borderRadius: BorderRadius.circular(40),
                    child: Container(
                      width: context.wp(0.09),
                      height: context.wp(0.09),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.bg_color),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.backArrow,
                          width: context.wp(0.04),
                          height: context.wp(0.04),
                          colorFilter: const ColorFilter.mode(
                            AppColors.bg_color,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: context.wp(0.03)),
                  Expanded(
                    child: AppTextWidget(
                      AppStrings.ticketDetail,
                      fontSize: context.sp(0.05),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  PopupMenuButton<String>(
                    color: AppColors.white,
                    elevation: 8,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    offset: Offset(-context.wp(0.03), context.hp(0.05)),
                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                      PopupMenuItem<String>(
                        value: AppStrings.share,
                        child: SizedBox(
                          width: context.wp(0.3),
                          child: AppTextWidget(
                            AppStrings.share,
                            fontSize: context.sp(0.03),
                          ),
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: AppStrings.support,
                        child: SizedBox(
                          width: context.wp(0.3),
                          child: AppTextWidget(
                            AppStrings.support,
                            fontSize: context.sp(0.03),
                          ),
                        ),
                      ),
                    ],
                    child: Container(
                      width: context.wp(0.1),
                      height: context.wp(0.1),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.bg_color),
                      ),
                      child: Icon(
                        Icons.menu_rounded,
                        size: context.wp(0.052),
                        color: AppColors.bg_color,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: context.hp(0.035)),

              // ─── Scrollable Body ──────────────────────────────────────────
              Expanded(
                child: ListView(
                  padding: EdgeInsets.only(bottom: context.hp(0.025)),
                  children: <Widget>[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: context.wp(0.16),
                        height: context.wp(0.16),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.softYellowBackground,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            AppAssets.ticketDetailIcon,
                            width: context.wp(0.07),
                            height: context.wp(0.07),
                            colorFilter: const ColorFilter.mode(
                              AppColors.warmYellow,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: context.hp(0.02)),

                    AppTextWidget(
                      ticket.title,
                      fontSize: context.sp(0.07),
                      fontWeight: FontWeight.w400,
                      color: AppColors.textPrimary,
                    ),

                    SizedBox(height: context.hp(0.008)),

                    AppTextWidget(
                      AppStrings.generalTicketDetailDescription,
                      fontSize: context.sp(0.036),
                      color: AppColors.textPrimary,
                      height: 1.4,
                    ),

                    SizedBox(height: context.hp(0.01)),

                    Row(
                      children: <Widget>[
                        _MetaItem(
                          iconPath: AppAssets.ticketDateIcon,
                          text: 'June 15–17, 2026',
                        ),
                        SizedBox(width: context.wp(0.05)),
                        _MetaItem(
                          iconPath: AppAssets.ticketTimeIcon,
                          text: '9:00 AM - 6:00 PM',
                        ),
                      ],
                    ),

                    SizedBox(height: context.hp(0.022)),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        AppTextWidget(
                          ticket.price,
                          fontSize: context.sp(0.07),
                          fontWeight: FontWeight.w400,
                          color: AppColors.textPrimary,
                        ),
                        SizedBox(width: context.wp(0.015)),
                        Padding(
                          padding: EdgeInsets.only(bottom: context.hp(0.008)),
                          child: AppTextWidget(
                            AppStrings.ticketUnit,
                            fontSize: context.sp(0.034),
                            fontWeight: FontWeight.w400,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: context.hp(0.025)),

                    const _InfoSection(
                      title: AppStrings.ticketIncludes,
                      items: <String>[
                        AppStrings.allKeynoteSessions,
                        AppStrings.workshopParticipation,
                        AppStrings.digitalSwagBag,
                        AppStrings.eventAppAccess,
                        AppStrings.certificateOfAttendance,
                      ],
                      useChecks: true,
                    ),

                    SizedBox(height: context.hp(0.015)),

                    const _InfoSection(
                      title: AppStrings.importantNotes,
                      items: <String>[
                        AppStrings.importantNoteOne,
                        AppStrings.importantNoteTwo,
                      ],
                    ),

                    SizedBox(height: context.hp(0.015)),

                    const _InfoSection(
                      title: AppStrings.termsConditions,
                      items: <String>[
                        AppStrings.termsConditionOne,
                        AppStrings.termsConditionTwo,
                        AppStrings.termsConditionThree,
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.hp(0.012)),
              SizedBox(
                width: double.infinity,
                height: context.hp(0.07),
                child: ElevatedButton(
                  onPressed: controller.onPurchaseTap,
                  onLongPress: controller.showPurchaseFailed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bg_color,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(34),
                    ),
                  ),
                  child: AppTextWidget(
                    '${AppStrings.purchaseTicket} (${ticket.price})',
                    fontSize: context.sp(0.042),
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class _MetaItem extends StatelessWidget {
  final String iconPath;
  final String text;

  const _MetaItem({
    required this.iconPath,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SvgPicture.asset(
          iconPath,
          width: context.wp(0.039),
          height: context.wp(0.039),
          colorFilter: const ColorFilter.mode(
            AppColors.warmYellow,
            BlendMode.srcIn,
          ),
        ),
        SizedBox(width: context.wp(0.012)),
        AppTextWidget(
          text,
          fontSize: context.sp(0.027),
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimary,
        ),
      ],
    );
  }
}

// ─── _InfoSection ────────────────────────────────────────────────────────────

class _InfoSection extends StatelessWidget {
  final String title;
  final List<String> items;
  final bool useChecks;

  const _InfoSection({
    required this.title,
    required this.items,
    this.useChecks = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.04),
        vertical: context.hp(0.016),
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.warmYellowBorder.withOpacity(0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppTextWidget(
            title,
            fontSize: context.sp(0.035),
            fontWeight: FontWeight.w400,
          ),
          SizedBox(height: context.hp(0.012)),

          ...items.map(
            (String item) => Padding(
              padding: EdgeInsets.only(bottom: item == items.last ? 0 : context.hp(0.006)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.only(top: context.hp(0.0018)),
                    child: useChecks
                        ? Container(
                            width: context.wp(0.027),
                            height: context.wp(0.027),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.warmYellow,
                                width: 1.2,
                              ),
                            ),
                            child: Icon(
                              Icons.check_rounded,
                              size: context.wp(0.019),
                              color: AppColors.warmYellow,
                            ),
                          )
                        : AppTextWidget(
                            '•',
                            fontSize: context.sp(0.03),
                            color: AppColors.textPrimary,
                          ),
                  ),
                  SizedBox(width: context.wp(0.014)),
                  Expanded(
                    child: AppTextWidget(
                      item,
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textPrimary,
                      height: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
