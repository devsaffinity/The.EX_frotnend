import 'package:get/get.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/session_detail/session_detail_model.dart';
import 'package:gathera/modules/speaker_profile/speaker_profile_model.dart';
import 'package:gathera/routes/app_routes.dart';

class SpeakerProfileController extends GetxController {
  late final SpeakerProfileModel profile;

  @override
  void onInit() {
    super.onInit();
    final Map<String, dynamic>? args = Get.arguments as Map<String, dynamic>?;
    profile = SpeakerProfileModel(
      name: args?['name'] as String? ?? AppStrings.drMayaChen,
      role: args?['role'] as String? ?? AppStrings.chiefAiOfficer,
      imagePath: args?['imagePath'] as String? ?? '',
      bio: AppStrings.speakerBio,
      topics: const <String>[
        AppStrings.emotionalGrowth,
        AppStrings.innovation,
        AppStrings.growthMindset,
      ],
      sessions: const <String>[
        AppStrings.openingKeynote,
        AppStrings.buildingScalableAi,
        AppStrings.deepTechMentorship,
      ],
    );
  }

  void onSessionTap(String title) {
    Get.toNamed(
      AppRoutes.sessionDetail,
      arguments: SessionDetailModel(
        title: title,
        time: AppStrings.sessionTimeRange,
        day: AppStrings.day1,
        location: AppStrings.hallLevelTwo,
        speakerName: profile.name,
        speakerRole: profile.role,
        speakerImage: profile.imagePath,
        description: AppStrings.sessionBioOne,
        descriptionTwo: AppStrings.sessionBioTwo,
      ),
    );
  }
}
