import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/event_schedule/event_schedule_controller.dart';
import 'package:gathera/modules/event_schedule/event_schedule_model.dart';
import 'package:gathera/modules/home/home_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/event_schedule_session_card.dart';
import 'package:gathera/widgets/home_bottom_nav.dart';
import 'package:get/get.dart';

class EventScheduleScreen extends GetView<EventScheduleController> {
  const EventScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final EventScheduleModel event = controller.event;

    return Scaffold(
      backgroundColor: AppColors.white,
      bottomNavigationBar: Obx(
            () => HomeBottomNav(
          currentIndex: controller.currentNavIndex.value,
          items: const <HomeBottomNavItemData>[
            HomeBottomNavItemData(iconPath: AppAssets.home, label: AppStrings.navHome),
            HomeBottomNavItemData(
              iconPath: AppAssets.schedule,
              label: AppStrings.navSchedule,
            ),
            HomeBottomNavItemData(
              iconPath: AppAssets.community,
              label: AppStrings.navCommunity,
            ),
            HomeBottomNavItemData(iconPath: AppAssets.updates, label: AppStrings.navUpdates),
            HomeBottomNavItemData(iconPath: AppAssets.user, label: AppStrings.navProfile),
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
                        color: AppColors.white,
                        border: Border.all(color: AppColors.primary),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.backArrow,
                          width: context.wp(0.038),
                          height: context.wp(0.038),
                          colorFilter: const ColorFilter.mode(
                            AppColors.primary,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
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
                child: ListView(
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.wp(0.04),
                        vertical: context.hp(0.018),
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEFBF4),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Stack(
                        children: <Widget>[
                          Positioned(
                            top: -context.wp(0.004),
                            right: context.wp(0.16),
                            child: _FeaturedBubble(size: context.wp(0.08)),
                          ),
                          Positioned(
                            top: -context.wp(0.002),
                            right: -context.wp(0.012),
                            child: _FeaturedBubble(size: context.wp(0.17)),
                          ),
                          Positioned(
                            top: context.wp(0.085),
                            right: context.wp(0.155),
                            child: _FeaturedBubble(size: context.wp(0.046)),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: context.wp(0.03),
                                  vertical: context.hp(0.007),
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.actionNavy,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: AppTextWidget(
                                  AppStrings.featuredEvent,
                                  fontSize: context.sp(0.0235),
                                  color: AppColors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: context.hp(0.014)),
                              AppTextWidget(
                                event.title,
                                fontSize: context.sp(0.042),
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(height: context.hp(0.008)),
                              SizedBox(

                                child: AppTextWidget(
                                  event.description,
                                  fontSize: context.sp(0.0245),
                                  color: AppColors.textPrimary,
                                  height: 1.4,
                                ),
                              ),
                              SizedBox(height: context.hp(0.015)),
                              Row(
                                children: <Widget>[
                                  _MetaItem(
                                    icon: Icons.location_on_rounded,
                                    label: event.location,
                                  ),
                                  SizedBox(width: context.wp(0.035)),
                                  const _MetaItem(
                                    icon: Icons.schedule_rounded,
                                    label: '10:00 AM',
                                  ),
                                  SizedBox(width: context.wp(0.035)),
                                  _MetaItem(
                                    icon: Icons.calendar_month_rounded,
                                    label: event.dateRange,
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
                                          event.attendeeImages.length,
                                          (int index) => Positioned(
                                            left: context.wp(0.035) * index,
                                            child: CircleAvatar(
                                              radius: context.wp(0.029),
                                              backgroundColor: AppColors.white,
                                              child: CircleAvatar(
                                                radius: context.wp(0.025),
                                                backgroundImage: AssetImage(
                                                  event.attendeeImages[index],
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
                                              color: AppColors.whiteSoft,
                                              border: Border.all(
                                                color: AppColors.white,
                                                width: 1.5,
                                              ),
                                            ),
                                            child: Center(
                                              child: AppTextWidget(
                                                '+12',
                                                fontSize: context.sp(0.024),
                                                color: AppColors.textPrimary,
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
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  InkWell(
                                    onTap: controller.onViewAllSpeakersTap,
                                    child: AppTextWidget(
                                      AppStrings.viewAllSpeakersShort,
                                      fontSize: context.sp(0.028),
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.actionNavy,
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
                    Obx(
                          () => Row(
                        children: List<Widget>.generate(
                          3,
                              (int index) {
                            final bool isSelected =
                                controller.selectedDayIndex.value == index;
                            final List<String> labels = <String>[
                              AppStrings.day1,
                              AppStrings.day2,
                              AppStrings.day3,
                            ];
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(right: index == 2 ? 0 : 10),
                                child: InkWell(
                                  onTap: () => controller.selectDay(index),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: isSelected
                                            ? AppColors.actionNavy
                                            : AppColors.border,
                                      ),
                                    ),
                                    child: AppTextWidget(
                                      labels[index],
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: context.hp(0.018)),
                    Obx(
                      () => Column(
                        children: List<Widget>.generate(
                          controller.sessions.length,
                          (int index) {
                            final ScheduleSessionModel session =
                                controller.sessions[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: EventScheduleSessionCard(
                                time: session.time,
                                title: session.title,
                                speakerName: session.speakerName,
                                speakerRole: session.speakerRole,
                                speakerImage: session.speakerImage,
                                venue: session.venue,
                                isFavorite: session.isFavorite,
                                onFavoriteTap: () =>
                                    controller.toggleFavorite(index),
                                onTap: () => controller.onSessionTap(session),
                                onSpeakerTap: () =>
                                    controller.onSpeakerTap(session),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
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

  const _FeaturedBubble({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFF4E5DE).withOpacity(0.92),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaItem({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(
          icon,
          size: context.wp(0.033),
          color: AppColors.primary,
        ),
        SizedBox(width: context.wp(0.01)),
        AppTextWidget(
          label,
          fontSize: context.sp(0.027),
          color: AppColors.textPrimary,
        ),
      ],
    );
  }
}
