import 'package:get/get.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/event_schedule/event_schedule_binding.dart';
import 'package:gathera/modules/event_schedule/event_schedule_screen.dart';
import 'package:gathera/modules/home/home_model.dart';
import 'package:gathera/modules/session_detail/session_detail_model.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_binding.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_screen.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_binding.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_screen.dart';
import 'package:gathera/routes/app_routes.dart';

class HomeController extends GetxController {
  final RxInt currentNavIndex = 0.obs;
  final RxBool isNewUser = false.obs;

  @override
  void onInit() {
    super.onInit();
    final dynamic args = Get.arguments;
    if (args is Map<String, dynamic> && args['isNewUser'] is bool) {
      isNewUser.value = args['isNewUser'] as bool;
    }
  }

  final HomeModel homeData = HomeModel(
    userName: AppStrings.welcomeSarah,
    greeting: AppStrings.goodMorning,
    daysLeft: 12,
    quickActions: <HomeQuickActionModel>[
      HomeQuickActionModel(
        title: AppStrings.buyTicket,
        subtitle: AppStrings.buyTicketSubtitle,
        cta: AppStrings.purchaseNow,
        iconPath: AppAssets.ticket_bold,
      ),
       HomeQuickActionModel(
        title: AppStrings.bookHotel,
        subtitle: AppStrings.bookHotelSubtitle,
        cta: AppStrings.viewOptions,
        iconPath: AppAssets.mingcute_hotelfill,
      ),
    ],
    speakers: const <HomeSpeakerModel>[
      HomeSpeakerModel(
        imagePath: AppAssets.speakerOne,
        label: AppStrings.featuredSpeaker,
        name: AppStrings.drMayaChen,
        role: AppStrings.coFounderTechSummit,
      ),
      HomeSpeakerModel(
        imagePath: AppAssets.speakerTwo,
        label: AppStrings.featuredSpeaker,
        name: AppStrings.drMayaChen,
        role: AppStrings.coFounderTechSummit,
      ),
    ],
    schedule: <HomeScheduleModel>[
      HomeScheduleModel(
        time: AppStrings.scheduleNine,
        period: AppStrings.am,
        title: AppStrings.leadershipSession,
        subtitle: AppStrings.drMayaChen,
        tag: AppStrings.keynote,
      ),
      HomeScheduleModel(
        time: AppStrings.scheduleEleven,
        period: AppStrings.am,
        title: AppStrings.workshopSession,
        subtitle: AppStrings.jamesRivera,
        tag: AppStrings.workshop,
      ),
    ],
    bottomNavItems: const <HomeBottomNavModel>[
      HomeBottomNavModel(
        iconPath: AppAssets.home,
        label: AppStrings.navHome,
      ),
      HomeBottomNavModel(
        iconPath: AppAssets.schedule,
        label: AppStrings.navSchedule,
      ),
      HomeBottomNavModel(
        iconPath: AppAssets.community,
        label: AppStrings.navCommunity,
      ),
      HomeBottomNavModel(
        iconPath: AppAssets.updates,
        label: AppStrings.navUpdates,
      ),
      HomeBottomNavModel(
        iconPath: AppAssets.user,
        label: AppStrings.navProfile,
      ),
    ],
  );

  void onNavTap(int index) {
    currentNavIndex.value = index;
    if (index == 1) {
      Get.toNamed(AppRoutes.eventSchedule);
    } else if (index == 2) {
      Get.toNamed(AppRoutes.community);
    } else if (index == 3) {
      Get.toNamed(AppRoutes.updatesPage);
    } else if (index == 4) {
      Get.toNamed(AppRoutes.profilePage);
    }
  }

  void toggleUserState() {
    isNewUser.value = !isNewUser.value;
  }

  void onNotificationTap() {
    Get.toNamed(AppRoutes.notification);
  }

  void onScheduleTap() {
    Get.to(
      () => const EventScheduleScreen(),
      binding: EventScheduleBinding(),
    );
  }

  void onBuyTicketTap() {
    Get.to(
      () => const TicketPurchaseScreen(),
      binding: TicketPurchaseBinding(),
    );
  }

  void onBookHotelTap() {
    Get.to(
      () => const HotelBookingScreen(),
      binding: HotelBookingBinding(),
    );
  }

  void onSpeakerTap(HomeSpeakerModel speaker) {
    Get.toNamed(
      AppRoutes.speakerProfile,
      arguments: <String, dynamic>{
        'name': speaker.name,
        'role': speaker.role,
        'imagePath': speaker.imagePath,
      },
    );
  }

  void onScheduleItemTap(HomeScheduleModel item) {
    final bool isLeadership = item.title == AppStrings.leadershipSession;
    Get.toNamed(
      AppRoutes.sessionDetail,
      arguments: SessionDetailModel(
        title: isLeadership
            ? AppStrings.buildingEmotionalStrength
            : AppStrings.buildingScalableAi,
        time: AppStrings.sessionTimeRange,
        day: AppStrings.day1,
        location: AppStrings.hallLevelTwo,
        speakerName: item.subtitle,
        speakerRole: isLeadership
            ? AppStrings.coFounderTechSummit
            : AppStrings.vpEngineering,
        speakerImage: isLeadership ? AppAssets.speakerOne : AppAssets.speakerTwo,
        description: AppStrings.sessionBioOne,
        descriptionTwo: AppStrings.sessionBioTwo,
      ),
    );
  }

  void onLatestUpdateTap() {
    Get.toNamed(AppRoutes.updatesPage);
  }

  void onStayConnectedTap() {
    Get.toNamed(AppRoutes.membershipPage);
  }

  void resetToHomeTab() {
    currentNavIndex.value = 0;
  }

  void onViewAllSpeakersTap() {
    Get.toNamed('/speakers');
  }
}
