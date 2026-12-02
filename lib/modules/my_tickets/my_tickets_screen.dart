import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/my_tickets/my_tickets_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class MyTicketsScreen extends GetView<MyTicketsController> {
  const MyTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.018),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const _TicketHeader(),
              SizedBox(height: context.hp(0.03)),
              const _PurchasedTicketCard(),
              SizedBox(height: context.hp(0.024)),
              const _TicketDetailsCard(),
              SizedBox(height: context.hp(0.022)),
              const _ReminderCard(),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: context.hp(0.062),
                child: ElevatedButton(
                  onPressed: controller.openEventSchedule,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.palette.navyFill,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  child: AppTextWidget(
                    AppStrings.viewEventSchedule,
                    fontSize: context.sp(0.043),
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: context.hp(0.02)),
            ],
          ),
        ),
      ),
    );
  }
}

class _TicketHeader extends StatelessWidget {
  const _TicketHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const AppBackButton(),
        SizedBox(width: context.wp(0.04)),
        AppTextWidget(
          AppStrings.myTickets,
          fontSize: context.sp(0.05),
          fontWeight: FontWeight.w600,
          color: context.palette.textPrimary,
        ),
      ],
    );
  }
}

class _PurchasedTicketCard extends StatelessWidget {
  const _PurchasedTicketCard();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _TicketCardPainter(
        borderColor: context.palette.navy,
        backgroundColor: context.palette.surface,
      ),
      child: ClipPath(
        clipper: const _TicketCardClipper(),
        child: Container(
          width: double.infinity,
          color: context.palette.surface,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              context.wp(0.04),
              context.hp(0.014),
              context.wp(0.04),
              context.hp(0.022),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          AppTextWidget(
                            AppStrings.generalAdmission,
                            fontSize: context.sp(0.029),
                            fontWeight: FontWeight.w400,
                            color: context.palette.textPrimary,
                          ),
                          SizedBox(height: context.hp(0.004)),
                          AppTextWidget(
                            AppStrings.privateEventTitle,
                            fontSize: context.sp(0.046),
                            fontWeight: FontWeight.w600,
                            color: context.palette.textPrimary,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.wp(0.035),
                        vertical: context.hp(0.006),
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.successGreen,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: AppTextWidget(
                        AppStrings.confirmed,
                        fontSize: context.sp(0.028),
                        fontWeight: FontWeight.w500,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.hp(0.022)),
                Row(
                  children: <Widget>[
                    Icon(
                      Icons.calendar_today_rounded,
                      size: context.wp(0.043),
                      color: context.palette.navy,
                    ),
                    SizedBox(width: context.wp(0.025)),
                    AppTextWidget(
                      AppStrings.privateEventDate,
                      fontSize: context.sp(0.036),
                      fontWeight: FontWeight.w400,
                      color: context.palette.textPrimary,
                    ),
                  ],
                ),
                SizedBox(height: context.hp(0.034)),
                const _DashedDivider(),
                SizedBox(height: context.hp(0.02)),
                Row(
                  children: <Widget>[
                    const _TicketQrIcon(),
                    SizedBox(width: context.wp(0.035)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        AppTextWidget(
                          AppStrings.ticketReferenceLabel,
                          fontSize: context.sp(0.028),
                          fontWeight: FontWeight.w400,
                          color: context.palette.textSecondary,
                        ),
                        SizedBox(height: context.hp(0.005)),
                        AppTextWidget(
                          AppStrings.ticketReferenceValue,
                          fontSize: context.sp(0.038),
                          fontWeight: FontWeight.w600,
                          color: context.palette.textPrimary,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TicketCardClipper extends CustomClipper<Path> {
  const _TicketCardClipper();

  @override
  Path getClip(Size size) => _ticketPath(size);

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _TicketCardPainter extends CustomPainter {
  final Color borderColor;
  final Color backgroundColor;

  const _TicketCardPainter({
    required this.borderColor,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Path path = _ticketPath(size);
    canvas.drawPath(
      path,
      Paint()
        ..color = backgroundColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
  }

  @override
  bool shouldRepaint(covariant _TicketCardPainter oldDelegate) {
    return borderColor != oldDelegate.borderColor ||
        backgroundColor != oldDelegate.backgroundColor;
  }
}

Path _ticketPath(Size size) {
  const double radius = 6;
  final double notchRadius = size.width * 0.045;
  final double notchY = size.height * 0.58;

  return Path()
    ..moveTo(radius, 0)
    ..lineTo(size.width - radius, 0)
    ..quadraticBezierTo(size.width, 0, size.width, radius)
    ..lineTo(size.width, notchY - notchRadius)
    ..arcToPoint(
      Offset(size.width, notchY + notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    )
    ..lineTo(size.width, size.height - radius)
    ..quadraticBezierTo(
      size.width,
      size.height,
      size.width - radius,
      size.height,
    )
    ..lineTo(radius, size.height)
    ..quadraticBezierTo(0, size.height, 0, size.height - radius)
    ..lineTo(0, notchY + notchRadius)
    ..arcToPoint(
      Offset(0, notchY - notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    )
    ..lineTo(0, radius)
    ..quadraticBezierTo(0, 0, radius, 0)
    ..close();
}

class _TicketQrIcon extends StatelessWidget {
  const _TicketQrIcon();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.iconoir_qr_code,
      width: context.wp(0.092),
      height: context.wp(0.092),
      fit: BoxFit.contain,
    );
  }
}

class _DashedDivider extends StatelessWidget {
  const _DashedDivider();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final int dashCount = (constraints.maxWidth / 8).floor();
        return Row(
          children: List<Widget>.generate(
            dashCount,
            (int index) => Expanded(
              child: Container(
                height: 1.1,
                margin: EdgeInsets.only(right: context.wp(0.007)),
                color: context.palette.navyFill.withValues(alpha: 0.42),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TicketDetailsCard extends StatelessWidget {
  const _TicketDetailsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.045),
        vertical: context.hp(0.022),
      ),
      decoration: BoxDecoration(
        color: context.palette.tint(Color(0xFFFCFAF3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppTextWidget(
            AppStrings.ticketDetails,
            fontSize: context.sp(0.039),
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: context.hp(0.022)),
          const _TicketInfoRow(
            label: AppStrings.purchaseDate,
            value: 'June 10, 2026',
          ),
          SizedBox(height: context.hp(0.018)),
          const _TicketInfoRow(
            label: AppStrings.ticketHolder,
            value: 'John Doe',
          ),
          SizedBox(height: context.hp(0.018)),
          const _TicketInfoRow(
            label: AppStrings.accessMethod,
            value: AppStrings.externalLink,
          ),
          SizedBox(height: context.hp(0.018)),
          const _TicketInfoRow(
            label: AppStrings.referenceId,
            value: AppStrings.ticketReferenceValue,
          ),
        ],
      ),
    );
  }
}

class _TicketInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _TicketInfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        SizedBox(
          width: context.wp(0.36),
          child: AppTextWidget(
            label,
            fontSize: context.sp(0.032),
            fontWeight: FontWeight.w400,
            color: context.palette.textPrimary,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const Spacer(),
        SizedBox(
          width: context.wp(0.44),
          child: AppTextWidget(
            value,
            fontSize: context.sp(0.032),
            fontWeight: FontWeight.w600,
            color: context.palette.textPrimary,
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _ReminderCard extends StatelessWidget {
  const _ReminderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.028),
        vertical: context.hp(0.013),
      ),
      decoration: BoxDecoration(
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: context.palette.navy, width: 1.1),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: context.wp(0.073),
            height: context.wp(0.073),
            decoration: BoxDecoration(
              color: AppColors.dustyRose,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Icon(
              Icons.lightbulb_rounded,
              size: context.wp(0.043),
              color: AppColors.white,
            ),
          ),
          SizedBox(width: context.wp(0.035)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AppTextWidget(
                  AppStrings.reminder,
                  fontSize: context.sp(0.035),
                  fontWeight: FontWeight.w600,
                  color: context.palette.navy,
                ),
                SizedBox(height: context.hp(0.002)),
                AppTextWidget(
                  AppStrings.ticketReminderBody,
                  fontSize: context.sp(0.027),
                  fontWeight: FontWeight.w400,
                  color: context.palette.navy,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
