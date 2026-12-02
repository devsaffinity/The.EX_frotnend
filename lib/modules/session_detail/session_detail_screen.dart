import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/session_detail/session_detail_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/network_avatar.dart';
import 'package:get/get.dart';

class SessionDetailScreen extends GetView<SessionDetailController> {
  const SessionDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = controller.session;

    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.018),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  _CircleBackButton(onTap: Get.back),
                  SizedBox(width: context.wp(0.035)),
                  AppTextWidget(
                    AppStrings.sessionDetail,
                    fontSize: context.sp(0.046),
                    fontWeight: FontWeight.w500,
                  ),
                  const Spacer(),
                  _ShareButton(onTap: controller.share),
                ],
              ),
              SizedBox(height: context.hp(0.026)),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.only(bottom: context.hp(0.02)),
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.fromLTRB(
                        context.wp(0.045),
                        context.hp(0.016),
                        context.wp(0.045),
                        context.hp(0.02),
                      ),
                      decoration: BoxDecoration(
                        color: context.palette.tint(Color(0xFFFEFBF4)),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Stack(
                        children: <Widget>[
                          Positioned(
                            top: -context.wp(0.004),
                            right: context.wp(0.16),
                            child: _CardBubble(size: context.wp(0.072)),
                          ),
                          Positioned(
                            top: -context.wp(0.002),
                            right: -context.wp(0.012),
                            child: _CardBubble(size: context.wp(0.17)),
                          ),
                          Positioned(
                            top: context.wp(0.085),
                            right: context.wp(0.155),
                            child: _CardBubble(size: context.wp(0.046)),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: context.wp(0.03),
                                  vertical: context.hp(0.0065),
                                ),
                                decoration: BoxDecoration(
                                  color: context.palette.navyFill,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    const Icon(
                                      Icons.circle,
                                      size: 7,
                                      color: AppColors.white,
                                    ),
                                    SizedBox(width: context.wp(0.015)),
                                    AppTextWidget(
                                      <String>[session.tag, session.location]
                                              .where((String e) => e.isNotEmpty)
                                              .join(' · ')
                                              .isEmpty
                                          ? AppStrings.sessionDetail
                                          : <String>[
                                                  session.tag,
                                                  session.location,
                                                ]
                                                .where(
                                                  (String e) => e.isNotEmpty,
                                                )
                                                .join(' · '),
                                      fontSize: context.sp(0.0245),
                                      color: AppColors.white,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: context.hp(0.018)),
                              SizedBox(
                                width: context.wp(0.72),
                                child: AppTextWidget(
                                  session.title,
                                  fontSize: context.sp(0.0415),
                                  fontWeight: FontWeight.w500,
                                  height: 1.22,
                                ),
                              ),
                              SizedBox(height: context.hp(0.015)),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Row(
                                    children: <Widget>[
                                      _MetaItem(
                                        icon: Icons.location_on_rounded,
                                        text: session.location,
                                      ),
                                      SizedBox(width: context.wp(0.06)),
                                      _MetaItem(
                                        icon: Icons.calendar_today_rounded,
                                        text: session.day,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: context.hp(0.01)),
                                  _MetaItem(
                                    icon: Icons.access_time_filled_rounded,
                                    text: session.time,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: context.hp(0.024)),
                    AppTextWidget(
                      AppStrings.aboutThisSession,
                      fontSize: context.sp(0.034),
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: context.hp(0.012)),
                    AppTextWidget(
                      session.description,
                      fontSize: context.sp(0.03),
                      color: context.palette.textPrimary,
                      height: 1.48,
                    ),
                    SizedBox(height: context.hp(0.018)),
                    AppTextWidget(
                      session.descriptionTwo,
                      fontSize: context.sp(0.03),
                      color: context.palette.textPrimary,
                      height: 1.48,
                    ),
                    SizedBox(height: context.hp(0.028)),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: AppTextWidget(
                            AppStrings.aboutTheSpeaker,
                            fontSize: context.sp(0.034),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        InkWell(
                          onTap: controller.onViewProfileTap,
                          child: AppTextWidget(
                            AppStrings.viewProfile,
                            fontSize: context.sp(0.028),
                            fontWeight: FontWeight.w500,
                            color: context.palette.navy,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.hp(0.012)),
                    InkWell(
                      onTap: controller.onViewProfileTap,
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: <Widget>[
                            NetworkAvatar(
                              imageUrl: session.speakerImage,
                              size: context.wp(0.11),
                              initials: NetworkAvatar.initialsOf(
                                session.speakerName,
                              ),
                            ),
                            SizedBox(width: context.wp(0.03)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  AppTextWidget(
                                    session.speakerName,
                                    fontSize: context.sp(0.037),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  SizedBox(height: context.hp(0.004)),
                                  AppTextWidget(
                                    session.speakerRole,
                                    fontSize: context.sp(0.0275),
                                    color: context.palette.textSecondary,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Obx(
                      () => OutlinedButton.icon(
                        onPressed: controller.toggleFavorite,
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: context.palette.navy),
                          backgroundColor: controller.isFavorite.value
                              ? context.palette.tint(AppColors.softCream)
                              : context.palette.surface,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 18),
                        ),
                        icon: Icon(
                          controller.isFavorite.value
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: context.wp(0.045),
                          color: controller.isFavorite.value
                              ? AppColors.softCoral
                              : context.palette.navy,
                        ),
                        label: AppTextWidget(
                          controller.isFavorite.value
                              ? AppStrings.favorited
                              : AppStrings.addToFavorite,
                          fontSize: context.sp(0.03),
                          fontWeight: FontWeight.w500,
                          color: context.palette.navy,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: context.wp(0.03)),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _openReminderDialog(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.palette.navyFill,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 18),
                      ),
                      child: AppTextWidget(
                        AppStrings.setReminder,
                        fontSize: context.sp(0.032),
                        fontWeight: FontWeight.w500,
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

  Future<void> _openReminderDialog(BuildContext context) async {
    final DateTime? when = await showDialog<DateTime>(
      context: context,
      builder: (_) => const _ReminderDialog(),
    );
    if (when != null) {
      await controller.saveReminder(when);
    }
  }
}

/// Dialog that lets the user pick a date + time for a session reminder.
class _ReminderDialog extends StatefulWidget {
  const _ReminderDialog();

  @override
  State<_ReminderDialog> createState() => _ReminderDialogState();
}

class _ReminderDialogState extends State<_ReminderDialog> {
  DateTime? _date;
  TimeOfDay? _time;

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 730)),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _time ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() => _time = picked);
    }
  }

  String _dateLabel() => _date == null
      ? AppStrings.selectLabel
      : '${_date!.year}-${_date!.month.toString().padLeft(2, '0')}-'
            '${_date!.day.toString().padLeft(2, '0')}';

  String _timeLabel() =>
      _time == null ? AppStrings.selectLabel : _time!.format(context);

  @override
  Widget build(BuildContext context) {
    final bool ready = _date != null && _time != null;
    return AlertDialog(
      backgroundColor: context.palette.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: AppTextWidget(
        AppStrings.setAReminder,
        fontSize: context.sp(0.042),
        fontWeight: FontWeight.w600,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _ReminderRow(
            icon: Icons.calendar_today_rounded,
            label: AppStrings.reminderDate,
            value: _dateLabel(),
            onTap: _pickDate,
          ),
          SizedBox(height: context.hp(0.014)),
          _ReminderRow(
            icon: Icons.access_time_rounded,
            label: AppStrings.reminderTime,
            value: _timeLabel(),
            onTap: _pickTime,
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: AppTextWidget(
            AppStrings.cancel,
            fontSize: context.sp(0.032),
            color: context.palette.textSecondary,
          ),
        ),
        ElevatedButton(
          onPressed: ready
              ? () => Navigator.of(context).pop(
                  DateTime(
                    _date!.year,
                    _date!.month,
                    _date!.day,
                    _time!.hour,
                    _time!.minute,
                  ),
                )
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: context.palette.navyFill,
            disabledBackgroundColor: AppColors.softText,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          child: AppTextWidget(
            AppStrings.confirm,
            fontSize: context.sp(0.032),
            color: AppColors.white,
          ),
        ),
      ],
    );
  }
}

class _ReminderRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _ReminderRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.wp(0.035),
          vertical: context.hp(0.014),
        ),
        decoration: BoxDecoration(
          color: context.palette.surfaceSoft,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: <Widget>[
            Icon(icon, size: context.wp(0.045), color: context.palette.navy),
            SizedBox(width: context.wp(0.03)),
            AppTextWidget(
              label,
              fontSize: context.sp(0.03),
              color: context.palette.textSecondary,
            ),
            const Spacer(),
            AppTextWidget(
              value,
              fontSize: context.sp(0.03),
              fontWeight: FontWeight.w500,
              color: context.palette.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleBackButton extends StatelessWidget {
  final VoidCallback onTap;

  const _CircleBackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        width: context.wp(0.102),
        height: context.wp(0.102),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.palette.surface,
          border: Border.all(color: context.palette.primary),
        ),
        child: Center(
          child: SvgPicture.asset(
            AppAssets.backArrow,
            width: context.wp(0.04),
            height: context.wp(0.04),
            colorFilter: ColorFilter.mode(
              context.palette.primary,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  final VoidCallback onTap;

  const _ShareButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        width: context.wp(0.102),
        height: context.wp(0.102),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.palette.surface,
          border: Border.all(color: context.palette.primary),
        ),
        child: Icon(
          Icons.share_outlined,
          size: context.wp(0.048),
          color: context.palette.primary,
        ),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MetaItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: context.wp(0.036), color: context.palette.primary),
        SizedBox(width: context.wp(0.012)),
        AppTextWidget(
          text,
          fontSize: context.sp(0.0285),
          color: context.palette.textPrimary,
        ),
      ],
    );
  }
}

class _CardBubble extends StatelessWidget {
  final double size;

  const _CardBubble({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.palette.tint(Color(0xFFF3E2DB)).withValues(alpha: 0.9),
      ),
    );
  }
}
