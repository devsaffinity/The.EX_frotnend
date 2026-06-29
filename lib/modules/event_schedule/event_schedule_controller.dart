import 'package:get/get.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/event_schedule/event_schedule_model.dart';
import 'package:gathera/modules/session_detail/session_detail_model.dart';
import 'package:gathera/routes/app_routes.dart';

class EventScheduleController extends GetxController {
  final RxInt selectedDayIndex = 0.obs;
  final RxInt currentNavIndex = 1.obs;

  final EventScheduleModel event = const EventScheduleModel(
    title: AppStrings.techSummitGlobal,
    description: AppStrings.techSummitDescription,
    location: AppStrings.mainSeminarHall,
    dateRange: AppStrings.juneDates,
    attendeeImages: <String>[
      AppAssets.malePath,
      AppAssets.femalePath,
      AppAssets.speakerOne,
      AppAssets.speakerTwo,
    ],
    sessions: <ScheduleSessionModel>[
      ScheduleSessionModel(
        time: '10:00 AM',
        title: AppStrings.Building,
        speakerName: AppStrings.marcusReid,
        speakerRole: AppStrings.coFounder,
        speakerImage: AppAssets.malePath,
        venue: 'Main Hall',
        isFavorite: false,
      ),
      ScheduleSessionModel(
        time: '10:00 AM',
        title: AppStrings.buildingScalableAi,
        speakerName: AppStrings.mayaChen,
        speakerRole: AppStrings.vpEngineering,
        speakerImage: AppAssets.speakerOne,
        venue: 'Main Hall',
        isFavorite: true,
      ),
      ScheduleSessionModel(
        time: '10:00 AM',
        title: AppStrings.deepTechMentorship,
        speakerName: AppStrings.drMayaChen,
        speakerRole: AppStrings.productLead,
        speakerImage: AppAssets.speakerTwo,
        venue: 'Main Hall',
        isFavorite: false,
      ),
    ],
  );

  late final RxList<ScheduleSessionModel> sessions;

  @override
  void onInit() {
    super.onInit();
    sessions = <ScheduleSessionModel>[...event.sessions].obs;
  }

  void selectDay(int index) {
    selectedDayIndex.value = index;
  }

  void onNavTap(int index) {
    currentNavIndex.value = index;
    if (index == 0) {
      Get.offAllNamed(AppRoutes.home);
    } else if (index == 2) {
      Get.offNamed(AppRoutes.community);
    } else if (index == 3) {
      Get.offNamed(AppRoutes.updatesPage);
    } else if (index == 4) {
      Get.offNamed(AppRoutes.profilePage);
    }
  }

  void toggleFavorite(int index) {
    final ScheduleSessionModel item = sessions[index];
    sessions[index] = item.copyWith(isFavorite: !item.isFavorite);
  }

  void onViewAllSpeakersTap() {
    Get.toNamed(AppRoutes.speakers);
  }

  void onSessionTap(ScheduleSessionModel session) {
    Get.toNamed(
      AppRoutes.sessionDetail,
      arguments: SessionDetailModel(
        title: AppStrings.buildingEmotionalStrength,
        time: AppStrings.sessionTimeRange,
        day: AppStrings.day1,
        location: AppStrings.hallLevelTwo,
        speakerName: session.speakerName,
        speakerRole: session.speakerRole,
        speakerImage: session.speakerImage,
        description: AppStrings.sessionBioOne,
        descriptionTwo: AppStrings.sessionBioTwo,
      ),
    );
  }

  void onSpeakerTap(ScheduleSessionModel session) {
    Get.toNamed(
      AppRoutes.speakerProfile,
      arguments: <String, dynamic>{
        'name': session.speakerName,
        'role': session.speakerRole,
        'imagePath': session.speakerImage,
      },
    );
  }
}
