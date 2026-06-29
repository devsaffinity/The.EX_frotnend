import 'package:get/get.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/update_detail/update_detail_binding.dart';
import 'package:gathera/modules/update_detail/update_detail_screen.dart';
import 'package:gathera/modules/updates/updates_model.dart';
import 'package:gathera/routes/app_routes.dart';

class UpdatesController extends GetxController {
  final RxInt currentNavIndex = 3.obs;
  final RxInt selectedTabIndex = 0.obs;

  final List<String> tabs = const <String>[
    AppStrings.all,
    AppStrings.logistics,
    AppStrings.announcementsTab,
    AppStrings.navSchedule,
  ];

  final List<UpdatesItemModel> updates = const <UpdatesItemModel>[
    UpdatesItemModel(
      tag: AppStrings.logistics,
      title: AppStrings.logisticsUpdateTitle,
      body: AppStrings.logisticsUpdateBody,
      time: '2 min ago',
      author: AppStrings.logisticsSpeaker,
      initials: 'MS',
      cardColor: AppColors.softCoralBackground,
      tagColor: AppColors.softCoral,
      tagTextColor: AppColors.white,
      avatarColor: AppColors.softCoral,
      avatarTextColor: AppColors.white,
      iconPath: AppAssets.whiteBox,
      isToday: true,
      detailIntro: AppStrings.logisticsDetailIntro,
      detailOutro: AppStrings.logisticsDetailOutro,
      detailDate: AppStrings.thursdayApr3,
      detailTime: AppStrings.updateDetailTime,
      detailVenue: AppStrings.updateDetailVenue,
      detailParking: AppStrings.parkingValue,
      authorRole: AppStrings.communityLeadShort,
    ),
    UpdatesItemModel(
      tag: AppStrings.announcementsTab,
      title: AppStrings.announcementUpdateTitle,
      body: AppStrings.announcementUpdateBody,
      time: '2 min ago',
      author: AppStrings.announcementSpeaker,
      initials: 'BT',
      cardColor: AppColors.softSkyBackground,
      tagColor: AppColors.skyBlue,
      tagTextColor: AppColors.white,
      avatarColor: AppColors.skyBlue,
      avatarTextColor: AppColors.white,
      iconPath: AppAssets.whiteAnnouncement,
      isToday: true,
      detailIntro: AppStrings.logisticsDetailIntro,
      detailOutro: AppStrings.logisticsDetailOutro,
      detailDate: AppStrings.thursdayApr3,
      detailTime: AppStrings.updateDetailTime,
      detailVenue: AppStrings.updateDetailVenue,
      detailParking: AppStrings.parkingValue,
      authorRole: AppStrings.communityLeadShort,
    ),
    UpdatesItemModel(
      tag: AppStrings.navSchedule,
      title: AppStrings.scheduleUpdateTitle,
      body: AppStrings.scheduleUpdateBody,
      time: AppStrings.yesterday,
      author: AppStrings.drHenryCole,
      initials: 'HC',
      cardColor: AppColors.softGreenBackground,
      tagColor: AppColors.successGreen,
      tagTextColor: AppColors.white,
      avatarColor: AppColors.successGreen,
      avatarTextColor: AppColors.white,
      iconPath: AppAssets.whiteSchedule,
      isToday: false,
      detailIntro: AppStrings.logisticsDetailIntro,
      detailOutro: AppStrings.logisticsDetailOutro,
      detailDate: AppStrings.thursdayApr3,
      detailTime: AppStrings.updateDetailTime,
      detailVenue: AppStrings.updateDetailVenue,
      detailParking: AppStrings.parkingValue,
      authorRole: AppStrings.communityLeadShort,
    ),
  ];

  List<UpdatesItemModel> get todayUpdates =>
      updates.where((UpdatesItemModel item) => item.isToday).toList();

  List<UpdatesItemModel> get yesterdayUpdates =>
      updates.where((UpdatesItemModel item) => !item.isToday).toList();

  void selectTab(int index) {
    selectedTabIndex.value = index;
  }

  void onNavTap(int index) {
    currentNavIndex.value = index;
    if (index == 0) {
      Get.offAllNamed(AppRoutes.home);
    } else if (index == 1) {
      Get.offNamed(AppRoutes.eventSchedule);
    } else if (index == 2) {
      Get.offNamed(AppRoutes.community);
    } else if (index == 4) {
      Get.offNamed(AppRoutes.profilePage);
    }
  }

  void openUpdateDetail(UpdatesItemModel item) {
    Get.to(
      () => const UpdateDetailScreen(),
      binding: UpdateDetailBinding(),
      arguments: item,
    );
  }
}
