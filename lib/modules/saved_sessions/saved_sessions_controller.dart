import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/saved_sessions/saved_session_model.dart';
import 'package:get/get.dart';

class SavedSessionsController extends GetxController {
  final List<SavedSessionModel> sessions = const <SavedSessionModel>[
    SavedSessionModel(
      title: AppStrings.openingKeynote,
      speaker: AppStrings.marcusReid,
      role: AppStrings.coFounderTechSummit,
      imagePath: AppAssets.speakerOne,
      isFavorite: true,
    ),
    SavedSessionModel(
      title: AppStrings.buildingScalableAi,
      speaker: AppStrings.mayaChen,
      role: AppStrings.vpEngineering,
      imagePath: AppAssets.speakerTwo,
      isFavorite: true,
    ),
    SavedSessionModel(
      title: AppStrings.deepTechMentorship,
      speaker: AppStrings.mayaChen,
      role: AppStrings.productLead,
      imagePath: AppAssets.speakerTwo,
      isFavorite: true,
    ),
  ];
}
