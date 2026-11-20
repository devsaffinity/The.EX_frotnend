import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/home/home_controller.dart';
import 'package:gathera/modules/home/home_model.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/home_bottom_nav.dart';
// Quick-action cards (Buy Ticket / Book Hotel) hidden.
import 'package:gathera/widgets/home_quick_action_card.dart';
import 'package:gathera/widgets/home_schedule_card.dart';
import 'package:gathera/widgets/home_search_bar.dart';
import 'package:gathera/widgets/home_section_header.dart';
import 'package:gathera/widgets/home_speaker_card.dart';
import 'package:get/get.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeModel model = controller.homeData;

    return Scaffold(
      backgroundColor: context.palette.background,
      bottomNavigationBar: Obx(
        () => HomeBottomNav(
          currentIndex: controller.currentNavIndex.value,
          items: model.bottomNavItems
              .map(
                (HomeBottomNavModel e) =>
                    HomeBottomNavItemData(iconPath: e.iconPath, label: e.label),
              )
              .toList(),
          onTap: controller.onNavTap,
        ),
      ),
      body: SafeArea(
        child: Obx(
          () => ListView(
            padding: context.symmetricPadding(
              horizontal: 0.048,
              vertical: 0.018,
            ),
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        AppTextWidget(
                          controller.userName,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                        const SizedBox(height: 1.5),
                        AppTextWidget(
                          controller.greeting,
                          fontSize: 12.5,
                          color: context.palette.textSecondary,
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: controller.onNotificationTap,
                    borderRadius: BorderRadius.circular(40),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: context.palette.navy),
                        color: context.palette.surface,
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.notification,
                          width: 18,
                          height: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.014)),
              const HomeSearchBar(hintText: AppStrings.searchHint),
              SizedBox(height: context.hp(0.013)),
              controller.isNewUser.value
                  ? const _NewUserEventCard()
                  : _HomeCountdownCard(daysLeft: controller.daysLeft),
              SizedBox(height: context.hp(0.012)),
              Obx(
                () => _HomeContentCard(
                  onTap: controller.onContentTap,
                  locked: !PurchaseService.to.isPremium.value,
                ),
              ),
              SizedBox(height: context.hp(0.012)),
              // Buy Ticket / Book Hotel quick actions (Firebase-driven).
              SizedBox(
                height: context.hp(0.132),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: HomeQuickActionCard(
                        title: AppStrings.buyTicket,
                        subtitle: AppStrings.buyTicketSubtitle,
                        cta: AppStrings.viewTickets,
                        iconPath: AppAssets.ticket_bold,
                        onTap: controller.onBuyTicketTap,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: HomeQuickActionCard(
                        title: AppStrings.bookHotel,
                        subtitle: AppStrings.bookHotelSubtitle,
                        cta: AppStrings.viewHotels,
                        iconPath: AppAssets.mingcute_hotelfill,
                        onTap: controller.onBookHotelTap,
                      ),
                    ),
                  ],
                ),
              ),
              if (!controller.isNewUser.value) ...<Widget>[
                SizedBox(height: context.hp(0.014)),
                HomeSectionHeader(
                  title: AppStrings.eventSpeakers,
                  actionText: AppStrings.viewAllSpeakers,
                  onTap: controller.onViewAllSpeakersTap,
                ),
                SizedBox(height: context.hp(0.009)),
                SizedBox(
                  height: context.hp(0.118),
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.featuredSpeakers.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (BuildContext context, int index) {
                      final SpeakerDoc speaker =
                          controller.featuredSpeakers[index];
                      return HomeSpeakerCard(
                        imagePath: AppAssets.speakerOne,
                        imageUrl: speaker.avatar,
                        label: AppStrings.featuredSpeaker,
                        name: speaker.name,
                        role: speaker.company.isEmpty
                            ? speaker.role
                            : '${speaker.role}, ${speaker.company}',
                        onTap: () => controller.onSpeakerTap(speaker),
                      );
                    },
                  ),
                ),
                SizedBox(height: context.hp(0.012)),
                HomeSectionHeader(
                  title: AppStrings.eventSchedule,
                  actionText: AppStrings.viewSchedule,
                  onTap: controller.onScheduleTap,
                ),
                SizedBox(height: context.hp(0.008)),
                ...controller.scheduleSessions.map(
                  (SessionDoc item) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: HomeScheduleCard(
                      time: controller.scheduleTime(item),
                      period: controller.schedulePeriod(item),
                      title: item.name,
                      subtitle: item.speaker,
                      tag: (controller.event.value?.type ?? '').isNotEmpty
                          ? controller.event.value!.type
                          : AppStrings.navSchedule,
                      onTap: () => controller.onScheduleItemTap(item),
                    ),
                  ),
                ),
              ],
              _LatestUpdateCard(
                onTap: controller.onLatestUpdateTap,
                body:
                    controller.latestUpdate.value?.title ??
                    AppStrings.updateBody,
              ),
              SizedBox(height: context.hp(0.01)),
              _StayConnectedCard(onTap: controller.onStayConnectedTap),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeContentCard extends StatelessWidget {
  final VoidCallback onTap;
  final bool locked;

  const _HomeContentCard({required this.onTap, this.locked = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.wp(0.045),
          vertical: context.hp(0.02),
        ),
        decoration: BoxDecoration(
          color: context.palette.tint(Color(0xFFFEFBF4)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: <Widget>[
            Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                Container(
                  width: context.wp(0.12),
                  height: context.wp(0.12),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.palette.navyFill,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppAssets.solarLibrary,
                      width: context.wp(0.055),
                      height: context.wp(0.055),
                      colorFilter: const ColorFilter.mode(
                        AppColors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                if (locked)
                  Positioned(
                    right: -context.wp(0.005),
                    bottom: -context.wp(0.005),
                    child: Container(
                      padding: EdgeInsets.all(context.wp(0.01)),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.dustyRose,
                        border: Border.all(
                          color: context.palette.tint(const Color(0xFFFEFBF4)),
                          width: 1.5,
                        ),
                      ),
                      child: Icon(
                        Icons.lock_rounded,
                        size: context.wp(0.03),
                        color: AppColors.white,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: context.wp(0.035)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    AppStrings.contentLibrary,
                    fontSize: context.sp(0.038),
                    fontWeight: FontWeight.w600,
                    color: context.palette.textPrimary,
                  ),
                  SizedBox(height: context.hp(0.004)),
                  AppTextWidget(
                    locked
                        ? AppStrings.contentLibraryLockedSubtitle
                        : AppStrings.contentLibrarySubtitle,
                    fontSize: context.sp(0.03),
                    color: context.palette.textSecondary,
                  ),
                  SizedBox(height: context.hp(0.008)),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      AppTextWidget(
                        locked ? AppStrings.unlock : AppStrings.browse,
                        fontSize: context.sp(0.03),
                        fontWeight: FontWeight.w600,
                        color: context.palette.navy,
                      ),
                      SizedBox(width: context.wp(0.012)),
                      Icon(
                        locked
                            ? Icons.lock_open_rounded
                            : Icons.arrow_forward_rounded,
                        size: context.wp(0.04),
                        color: context.palette.navy,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LatestUpdateCard extends StatelessWidget {
  final VoidCallback onTap;
  final String body;

  const _LatestUpdateCard({required this.onTap, required this.body});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.screenWidth * 0.04,
          vertical: context.screenHeight * 0.015,
        ),
        decoration: BoxDecoration(
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.palette.navy, width: 1.2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: context.screenWidth * 0.075,
                  height: context.screenWidth * 0.075,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.palette.navyFill,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppAssets.lastUpdates,
                      width: context.screenWidth * 0.04,
                      height: context.screenWidth * 0.04,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: context.screenWidth * 0.03),
                AppTextWidget(
                  AppStrings.latestUpdate,
                  fontSize: context.screenWidth * 0.031,
                  fontWeight: FontWeight.w500,
                  color: context.palette.textPrimary,
                ),
                const Spacer(),
                AppTextWidget(
                  AppStrings.updateTime,
                  fontSize: context.screenWidth * 0.022,
                  color: context.palette.textSecondary,
                ),
              ],
            ),
            SizedBox(height: context.screenHeight * 0.01),
            AppTextWidget(
              body,
              fontSize: context.screenWidth * 0.024,
              color: context.palette.textSecondary,
              height: 1.35,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: context.screenHeight * 0.01),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                AppTextWidget(
                  AppStrings.Updates,
                  fontSize: context.screenWidth * 0.0245,
                  fontWeight: FontWeight.w500,
                  color: context.palette.navy,
                ),
                SizedBox(width: context.screenWidth * 0.01),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: context.palette.navy,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NewUserEventCard extends StatelessWidget {
  const _NewUserEventCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.screenWidth * 0.042,
        vertical: context.screenHeight * 0.02,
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
            child: _DecorBubble(
              size: context.wp(0.072),
              color: const Color(0xFFF4E5DE),
            ),
          ),
          Positioned(
            top: -context.wp(0.002),
            right: -context.wp(0.012),
            child: _DecorBubble(
              size: context.wp(0.17),
              color: const Color(0xFFF7E8E2),
            ),
          ),
          Positioned(
            top: context.wp(0.085),
            right: context.wp(0.155),
            child: _DecorBubble(
              size: context.wp(0.046),
              color: const Color(0xFFF2E1DA),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Container(
                  width: context.screenWidth * 0.095,
                  height: context.screenWidth * 0.095,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.palette.navyFill,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      AppAssets.schedule,
                      width: context.screenWidth * 0.04,
                      height: context.screenWidth * 0.04,
                      colorFilter: const ColorFilter.mode(
                        AppColors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: context.screenHeight * 0.022),
                AppTextWidget(
                  AppStrings.noUpcomingEvent,
                  fontSize: context.screenWidth * 0.043,
                  fontWeight: FontWeight.w600,
                  color: context.palette.textPrimary,
                  textAlign: TextAlign.center,
                ),
                // Book Event button hidden.
                // SizedBox(height: context.screenHeight * 0.026),
                // InkWell(
                //   onTap: Get.find<HomeController>().onBuyTicketTap,
                //   borderRadius: BorderRadius.circular(50),
                //   child: Container(
                //     padding: EdgeInsets.symmetric(
                //       horizontal: context.screenWidth * 0.062,
                //       vertical: context.screenHeight * 0.010,
                //     ),
                //     decoration: BoxDecoration(
                //       color: AppColors.actionNavy,
                //       borderRadius: BorderRadius.circular(50),
                //     ),
                //     child: Row(
                //       mainAxisSize: MainAxisSize.min,
                //       children: <Widget>[
                //         SvgPicture.asset(
                //           AppAssets.mynaui_calendar,
                //           width: context.screenWidth * 0.043,
                //           height: context.screenWidth * 0.043,
                //           colorFilter: const ColorFilter.mode(
                //             AppColors.white,
                //             BlendMode.srcIn,
                //           ),
                //         ),
                //         SizedBox(width: context.screenWidth * 0.02),
                //         AppTextWidget(
                //           AppStrings.bookEvent,
                //           fontSize: context.screenWidth * 0.033,
                //           fontWeight: FontWeight.w500,
                //           color: AppColors.white,
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StayConnectedCard extends StatelessWidget {
  final VoidCallback onTap;

  const _StayConnectedCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.screenWidth * 0.04,
          vertical: context.screenHeight * 0.015,
        ),
        decoration: BoxDecoration(
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.palette.navy, width: 1.2),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: context.screenWidth * 0.075,
              height: context.screenWidth * 0.075,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.palette.navyFill,
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppAssets.plugsConnected,
                  width: context.screenWidth * 0.04,
                  height: context.screenWidth * 0.04,
                ),
              ),
            ),
            SizedBox(width: context.screenWidth * 0.03),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    AppStrings.stayConnected,
                    fontSize: context.screenWidth * 0.03,
                    fontWeight: FontWeight.w500,
                    color: context.palette.textPrimary,
                  ),
                  SizedBox(height: context.screenHeight * 0.004),
                  AppTextWidget(
                    AppStrings.stayconnected,
                    fontSize: context.screenWidth * 0.0225,
                    color: context.palette.textSecondary,
                    height: 1.3,
                  ),
                ],
              ),
            ),
            Container(
              width: context.screenWidth * 0.075,
              height: context.screenWidth * 0.075,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: context.palette.navy, width: 1.2),
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: context.palette.navy,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeCountdownCard extends StatelessWidget {
  final int daysLeft;

  const _HomeCountdownCard({required this.daysLeft});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.screenWidth * 0.038,
        vertical: context.screenHeight * 0.018,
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
            child: _DecorBubble(
              size: context.wp(0.072),
              color: const Color(0xFFF4E5DE),
            ),
          ),
          Positioned(
            top: -context.wp(0.002),
            right: -context.wp(0.012),
            child: _DecorBubble(
              size: context.wp(0.17),
              color: const Color(0xFFF7E8E2),
            ),
          ),
          Positioned(
            top: context.wp(0.085),
            right: context.wp(0.155),
            child: _DecorBubble(
              size: context.wp(0.046),
              color: const Color(0xFFF2E1DA),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.wp(0.032),
                  vertical: context.hp(0.008),
                ),
                decoration: BoxDecoration(
                  color: context.palette.surface,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    SvgPicture.asset(
                      AppAssets.upcoming,
                      width: context.wp(0.037),
                      height: context.wp(0.037),
                      colorFilter: ColorFilter.mode(
                        context.palette.textSecondary,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: context.wp(0.02)),
                    AppTextWidget(
                      AppStrings.upcoming,
                      fontSize: context.sp(0.043),
                      fontWeight: FontWeight.w500,
                      color: context.palette.textPrimary,
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.screenHeight * 0.024),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  AppTextWidget(
                    '$daysLeft',
                    fontSize: context.screenWidth * 0.102,
                    fontWeight: FontWeight.w700,
                    color: context.palette.textPrimary,
                    height: 1,
                  ),
                  SizedBox(width: context.wp(0.018)),
                  Padding(
                    padding: EdgeInsets.only(bottom: context.hp(0.006)),
                    child: AppTextWidget(
                      AppStrings.daysLeft,
                      fontSize: context.screenWidth * 0.056,
                      fontWeight: FontWeight.w400,
                      color: context.palette.textPrimary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.screenHeight * 0.024),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  height: context.screenHeight * 0.013,
                  child: Stack(
                    children: <Widget>[
                      Container(color: context.palette.tint(Color(0xFFFFF9F8))),
                      FractionallySizedBox(
                        widthFactor: 0.73,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: <Color>[
                                context.palette.tint(Color(0xFFD88C8C)),
                                context.palette.tint(Color(0xFFEBBEBE)),
                                context.palette.tint(Color(0xFFFFF1F1)),
                              ],
                              stops: <double>[0.003, 0.5462, 1.0],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: context.screenHeight * 0.026),
              InkWell(
                onTap: Get.find<HomeController>().onScheduleTap,
                borderRadius: BorderRadius.circular(50),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.screenWidth * 0.068,
                    vertical: context.screenHeight * 0.012,
                  ),
                  decoration: BoxDecoration(
                    color: context.palette.navyFill,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.calendar_today_outlined,
                        size: context.screenWidth * 0.034,
                        color: AppColors.white,
                      ),
                      SizedBox(width: context.screenWidth * 0.024),
                      AppTextWidget(
                        AppStrings.viewSchedule,
                        fontSize: context.screenWidth * 0.037,
                        fontWeight: FontWeight.w500,
                        color: AppColors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DecorBubble extends StatelessWidget {
  final double size;
  final Color? color;

  const _DecorBubble({required this.size, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color == null
            ? context.palette.softFill.withValues(alpha: 0.6)
            : context.palette.tint(color!),
      ),
    );
  }
}
