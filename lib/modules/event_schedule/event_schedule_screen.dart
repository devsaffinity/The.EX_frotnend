import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/constants/track_theme.dart';
import 'package:gathera/data/models/event_doc.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/event_schedule/event_schedule_controller.dart';
import 'package:gathera/modules/home/home_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/event_schedule_session_card.dart';
import 'package:gathera/widgets/home_bottom_nav.dart';
import 'package:get/get.dart';

class EventScheduleScreen extends GetView<EventScheduleController> {
  const EventScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      bottomNavigationBar: Obx(
        () => HomeBottomNav(
          currentIndex: controller.currentNavIndex.value,
          items: const <HomeBottomNavItemData>[
            HomeBottomNavItemData(
              iconPath: AppAssets.home,
              label: AppStrings.navHome,
            ),
            HomeBottomNavItemData(
              iconPath: AppAssets.schedule,
              label: AppStrings.navSchedule,
            ),
            HomeBottomNavItemData(
              iconPath: AppAssets.community,
              label: AppStrings.navCommunity,
            ),
            HomeBottomNavItemData(
              iconPath: AppAssets.updates,
              label: AppStrings.navUpdates,
            ),
            HomeBottomNavItemData(
              iconPath: AppAssets.user,
              label: AppStrings.navProfile,
            ),
          ],
          onTap: controller.onNavTap,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.018),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  if (controller.showBackButton)
                    InkWell(
                      onTap: () {
                        if (Get.isRegistered<HomeController>()) {
                          Get.find<HomeController>().resetToHomeTab();
                        }
                        Get.back();
                      },
                      borderRadius: BorderRadius.circular(40),
                      child: Container(
                        width: context.wp(0.1),
                        height: context.wp(0.1),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.palette.surface,
                          border: Border.all(color: context.palette.primary),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            AppAssets.backArrow,
                            width: context.wp(0.038),
                            height: context.wp(0.038),
                            colorFilter: ColorFilter.mode(
                              context.palette.primary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    )
                  else
                    SizedBox(width: context.wp(0.1)),
                  Expanded(
                    child: AppTextWidget(
                      AppStrings.eventSchedule,
                      fontSize: context.sp(0.044),
                      fontWeight: FontWeight.w500,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(width: context.wp(0.1)),
                ],
              ),
              SizedBox(height: context.hp(0.02)),
              Expanded(
                child: Obx(() {
                  final EventDoc? e = controller.event.value;
                  // GAL.EX: burgundy and pink. MAN.EX: navy blue and black.
                  final TrackTheme track = TrackTheme.of(context);
                  final String dateRange = e == null ? '' : e.dateLabel;
                  final List<String> days = controller.dayDates;
                  final List<SessionDoc> sessions = controller.visibleSessions;
                  return ListView(
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.wp(0.04),
                          vertical: context.hp(0.018),
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: <Color>[track.deep, track.deeper],
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Stack(
                          children: <Widget>[
                            Positioned(
                              top: -context.wp(0.004),
                              right: context.wp(0.16),
                              child: _FeaturedBubble(
                                size: context.wp(0.08),
                                color: track.decor,
                              ),
                            ),
                            Positioned(
                              top: -context.wp(0.002),
                              right: -context.wp(0.012),
                              child: _FeaturedBubble(
                                size: context.wp(0.17),
                                color: track.decor,
                              ),
                            ),
                            Positioned(
                              top: context.wp(0.085),
                              right: context.wp(0.155),
                              child: _FeaturedBubble(
                                size: context.wp(0.046),
                                color: track.decor,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: context.wp(0.03),
                                        vertical: context.hp(0.007),
                                      ),
                                      decoration: BoxDecoration(
                                        color: track.chipBg,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: AppTextWidget(
                                        (e?.type ?? '').isNotEmpty
                                            ? e!.type
                                            : AppStrings.featuredEvent,
                                        fontSize: context.sp(0.0235),
                                        color: track.chipFg,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: context.wp(0.02)),
                                    // Which track this schedule is for.
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: context.wp(0.03),
                                        vertical: context.hp(0.007),
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: track.onDeepAccent,
                                        ),
                                      ),
                                      child: AppTextWidget(
                                        track.name,
                                        fontSize: context.sp(0.0235),
                                        color: track.onDeepAccent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: context.hp(0.014)),
                                AppTextWidget(
                                  e?.title ?? '',
                                  fontSize: context.sp(0.042),
                                  fontWeight: FontWeight.w500,
                                  color: track.onDeep,
                                ),
                                if ((e?.description ?? '')
                                    .isNotEmpty) ...<Widget>[
                                  SizedBox(height: context.hp(0.008)),
                                  AppTextWidget(
                                    e!.description,
                                    fontSize: context.sp(0.0245),
                                    color: track.onDeepMuted,
                                    height: 1.4,
                                  ),
                                ],
                                SizedBox(height: context.hp(0.015)),
                                Row(
                                  children: <Widget>[
                                    if ((e?.room ?? '').isNotEmpty) ...<Widget>[
                                      _MetaItem(
                                        icon: Icons.location_on_rounded,
                                        label: e!.room,
                                        iconColor: track.onDeepAccent,
                                        textColor: track.onDeep,
                                      ),
                                      SizedBox(width: context.wp(0.035)),
                                    ],
                                    if (dateRange.isNotEmpty)
                                      _MetaItem(
                                        icon: Icons.calendar_month_rounded,
                                        label: dateRange,
                                        iconColor: track.onDeepAccent,
                                        textColor: track.onDeep,
                                      ),
                                  ],
                                ),
                                SizedBox(height: context.hp(0.018)),
                                Row(
                                  children: <Widget>[
                                    SizedBox(
                                      width: context.wp(0.2),
                                      height: context.hp(0.04),
                                      child: Stack(
                                        children: <Widget>[
                                          ...List<Widget>.generate(
                                            controller.attendeeImages.length,
                                            (int index) => Positioned(
                                              left: context.wp(0.035) * index,
                                              child: CircleAvatar(
                                                radius: context.wp(0.029),
                                                backgroundColor:
                                                    context.palette.surface,
                                                child: CircleAvatar(
                                                  radius: context.wp(0.025),
                                                  backgroundImage: AssetImage(
                                                    controller
                                                        .attendeeImages[index],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            left: context.wp(0.105),
                                            child: Container(
                                              width: context.wp(0.06),
                                              height: context.wp(0.06),
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color:
                                                    context.palette.surfaceSoft,
                                                border: Border.all(
                                                  color:
                                                      context.palette.surface,
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: Center(
                                                child: AppTextWidget(
                                                  '+12',
                                                  fontSize: context.sp(0.024),
                                                  color: context
                                                      .palette
                                                      .textPrimary,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: AppTextWidget(
                                        AppStrings.peopleJoined,
                                        fontSize: context.sp(0.028),
                                        color: track.onDeepMuted,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: controller.onViewAllSpeakersTap,
                                      child: AppTextWidget(
                                        AppStrings.viewAllSpeakersShort,
                                        fontSize: context.sp(0.028),
                                        fontWeight: FontWeight.w500,
                                        color: track.onDeepAccent,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: context.hp(0.018)),
                      if (days.length > 1) ...<Widget>[
                        Row(
                          children: List<Widget>.generate(days.length, (
                            int index,
                          ) {
                            final bool isSelected =
                                controller.selectedDayIndex.value == index;
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: index == days.length - 1 ? 0 : 10,
                                ),
                                child: InkWell(
                                  onTap: () => controller.selectDay(index),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? track.deep
                                          : context.palette.surface,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: isSelected
                                            ? track.accent
                                            : context.palette.border,
                                      ),
                                    ),
                                    child: AppTextWidget(
                                      'Day ${index + 1}',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      textAlign: TextAlign.center,
                                      color: isSelected
                                          ? track.onDeep
                                          : context.palette.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                        SizedBox(height: context.hp(0.018)),
                      ],
                      if (controller.isLoading.value)
                        Padding(
                          padding: EdgeInsets.only(top: context.hp(0.06)),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: context.palette.primary,
                            ),
                          ),
                        )
                      else if (sessions.isEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: context.hp(0.04)),
                          child: Center(
                            child: AppTextWidget(
                              AppStrings.noSessionsYet,
                              fontSize: context.sp(0.032),
                              color: context.palette.textSecondary,
                            ),
                          ),
                        )
                      else
                        Column(
                          children: sessions.map((SessionDoc session) {
                            final SpeakerDoc? sp = controller.speakerFor(
                              session,
                            );
                            final String role = sp == null
                                ? ''
                                : (sp.company.isEmpty
                                      ? sp.role
                                      : '${sp.role}, ${sp.company}');
                            final String venue = session.location.isEmpty
                                ? session.eventSchedule
                                : session.location;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: EventScheduleSessionCard(
                                time: session.displayTime,
                                title: session.name,
                                speakerName: session.speaker.isEmpty
                                    ? (sp?.name ?? '')
                                    : session.speaker,
                                speakerRole: role,
                                speakerImage: sp?.avatar ?? '',
                                venue: venue,
                                isFavorite: controller.isFavorite(session.id),
                                onFavoriteTap: () =>
                                    controller.toggleFavorite(session),
                                onTap: () => controller.onSessionTap(session),
                                onSpeakerTap: () =>
                                    controller.onSpeakerTap(session),
                                accentColor: track.accent,
                                // "Shared" for sessions both tracks attend,
                                // otherwise the track's own label.
                                label: session.sharedAcrossTracks
                                    ? AppStrings.sharedSession
                                    : track.name,
                                labelBackground: session.sharedAcrossTracks
                                    ? null
                                    : track.chipBg,
                                labelForeground: session.sharedAcrossTracks
                                    ? null
                                    : track.chipFg,
                              ),
                            );
                          }).toList(),
                        ),
                    ],
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturedBubble extends StatelessWidget {
  final double size;
  final Color color;

  const _FeaturedBubble({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  final Color textColor;

  const _MetaItem({
    required this.icon,
    required this.label,
    required this.iconColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: context.wp(0.033), color: iconColor),
        SizedBox(width: context.wp(0.01)),
        AppTextWidget(label, fontSize: context.sp(0.027), color: textColor),
      ],
    );
  }
}
