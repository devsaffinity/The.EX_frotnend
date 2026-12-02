import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/booking_link.dart';
import 'package:gathera/data/firestore_parsers.dart';
import 'package:gathera/data/models/ticket_doc.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/booking_sections.dart';
import 'package:get/get.dart';

class TicketDetailScreen extends GetView<TicketDetailController> {
  const TicketDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TicketDoc t = controller.ticket;
    final bool soldOut = t.isSoldOut;
    final String dateLine = <String>[
      t.startDate,
      t.endDate,
    ].where((String s) => s.isNotEmpty).toSet().join(' → ');
    final String timeLine = <String>[
      Parse.time12(t.startTime),
      Parse.time12(t.endTime),
    ].where((String s) => s.isNotEmpty).join(' - ');

    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const AppBackButton(),
                  SizedBox(width: context.wp(0.04)),
                  Expanded(
                    child: AppTextWidget(
                      AppStrings.ticket,
                      fontSize: context.sp(0.05),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.02)),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: AppTextWidget(
                            t.name,
                            fontSize: context.sp(0.055),
                            fontWeight: FontWeight.w700,
                            color: context.palette.textPrimary,
                          ),
                        ),
                        if (t.type.isNotEmpty)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.wp(0.03),
                              vertical: context.hp(0.006),
                            ),
                            decoration: BoxDecoration(
                              color: context.palette.tint(AppColors.softCream),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: context.palette.border),
                            ),
                            child: AppTextWidget(
                              t.type,
                              fontSize: context.sp(0.028),
                              color: context.palette.textPrimary,
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: context.hp(0.012)),
                    Row(
                      children: <Widget>[
                        AppTextWidget(
                          t.price == null
                              ? AppStrings.priceUnavailable
                              : controller.priceLabel,
                          fontSize: context.sp(0.05),
                          fontWeight: FontWeight.w700,
                          color: context.palette.textPrimary,
                        ),
                        const Spacer(),
                        AppTextWidget(
                          soldOut
                              ? AppStrings.soldOutLabel
                              : (t.availability.isNotEmpty
                                    ? t.availability
                                    : (t.remaining != null
                                          ? '${t.remaining} left'
                                          : '')),
                          fontSize: context.sp(0.032),
                          fontWeight: FontWeight.w500,
                          color: soldOut
                              ? AppColors.softCoral
                              : AppColors.successGreen,
                        ),
                      ],
                    ),
                    if (dateLine.isNotEmpty || timeLine.isNotEmpty) ...<Widget>[
                      SizedBox(height: context.hp(0.024)),
                      BookingSectionTitle(title: AppStrings.dateAndTime),
                      SizedBox(height: context.hp(0.008)),
                      if (dateLine.isNotEmpty)
                        _IconLine(
                          icon: Icons.calendar_today_rounded,
                          text: dateLine,
                        ),
                      if (timeLine.isNotEmpty) ...<Widget>[
                        SizedBox(height: context.hp(0.006)),
                        _IconLine(icon: Icons.schedule_rounded, text: timeLine),
                      ],
                    ],
                    if (t.description.isNotEmpty) ...<Widget>[
                      SizedBox(height: context.hp(0.024)),
                      BookingSectionTitle(title: AppStrings.description),
                      SizedBox(height: context.hp(0.008)),
                      AppTextWidget(
                        t.description,
                        fontSize: context.sp(0.032),
                        color: context.palette.textPrimary,
                        height: 1.5,
                      ),
                    ],
                    BookingBulletSection(
                      title: AppStrings.whatsIncluded,
                      items: t.included,
                    ),
                    BookingBulletSection(
                      title: AppStrings.importantNotes,
                      items: t.notes,
                    ),
                    BookingBulletSection(
                      title: AppStrings.termsConditions,
                      items: t.terms,
                    ),
                    if (BookingLink.isValid(t.supportUrl) ||
                        BookingLink.isValid(t.shareUrl)) ...<Widget>[
                      SizedBox(height: context.hp(0.02)),
                      Row(
                        children: <Widget>[
                          if (BookingLink.isValid(t.supportUrl))
                            _LinkChip(
                              icon: Icons.support_agent_rounded,
                              label: AppStrings.support,
                              onTap: controller.onSupport,
                            ),
                          if (BookingLink.isValid(t.shareUrl)) ...<Widget>[
                            SizedBox(width: context.wp(0.03)),
                            _LinkChip(
                              icon: Icons.share_rounded,
                              label: AppStrings.share,
                              onTap: controller.onShare,
                            ),
                          ],
                        ],
                      ),
                    ],
                    SizedBox(height: context.hp(0.02)),
                    _ViewEventLink(onTap: controller.onViewEventDetails),
                  ],
                ),
              ),
              SizedBox(height: context.hp(0.01)),
              Obx(
                () => BookingActionButton(
                  label: AppStrings.continueToPayment,
                  enabled: t.canPurchase,
                  busy: controller.isOpening.value,
                  onTap: controller.onContinueToPayment,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconLine extends StatelessWidget {
  final IconData icon;
  final String text;

  const _IconLine({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Icon(
          icon,
          size: context.wp(0.045),
          color: context.palette.textSecondary,
        ),
        SizedBox(width: context.wp(0.02)),
        Expanded(
          child: AppTextWidget(
            text,
            fontSize: context.sp(0.032),
            color: context.palette.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _LinkChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _LinkChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.01),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: context.palette.navy),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(icon, size: context.wp(0.042), color: context.palette.navy),
            SizedBox(width: context.wp(0.02)),
            AppTextWidget(
              label,
              fontSize: context.sp(0.032),
              color: context.palette.navy,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
}

class _ViewEventLink extends StatelessWidget {
  final VoidCallback onTap;

  const _ViewEventLink({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: <Widget>[
          AppTextWidget(
            AppStrings.viewEventDetails,
            fontSize: context.sp(0.034),
            fontWeight: FontWeight.w600,
            color: context.palette.navy,
          ),
          SizedBox(width: context.wp(0.01)),
          Icon(
            Icons.arrow_forward_rounded,
            size: context.wp(0.045),
            color: context.palette.navy,
          ),
        ],
      ),
    );
  }
}
