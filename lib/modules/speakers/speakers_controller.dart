import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/speakers/speakers_model.dart';
import 'package:gathera/routes/app_routes.dart';

class SpeakersController extends GetxController {
  final List<String> menuItems = const <String>[
    AppStrings.viewEventSchedule,
    AppStrings.viewAllSessions,
    AppStrings.hideSpeaker,
    AppStrings.report,
  ];

  final List<SpeakersModel> speakers = const <SpeakersModel>[
    SpeakersModel(
      imagePath: AppAssets.speakerOne,
      name: AppStrings.drMayaChen,
      role: AppStrings.chiefAiOfficer,
      label: AppStrings.featuredSpeaker,
      time: AppStrings.day1Short,
      tag: AppStrings.emotionalGrowth,
      tagColor: Color(0xFFF3E7B6),
    ),
    SpeakersModel(
      imagePath: AppAssets.speakerTwo,
      name: AppStrings.marcusReid,
      role: AppStrings.productDirectorGoogle,
      label: AppStrings.featuredSpeaker,
      time: AppStrings.day1Short,
      tag: AppStrings.innovation,
      tagColor: Color(0xFFF6D7D7),
    ),
    SpeakersModel(
      imagePath: AppAssets.femalePath,
      name: 'Aisha Lim',
      role: AppStrings.uxResearcher,
      label: AppStrings.featuredSpeaker,
      time: AppStrings.day1Short,
      tag: AppStrings.humanCentered,
      tagColor: Color(0xFFDCEAF8),
    ),
    SpeakersModel(
      imagePath: AppAssets.malePath,
      name: 'James Kim',
      role: AppStrings.startupFounder,
      label: AppStrings.featuredSpeaker,
      time: AppStrings.day1Short,
      tag: AppStrings.growthMindset,
      tagColor: Color(0xFFDDF5DF),
    ),
  ];

  void onMenuSelected(String value) {
    if (value == AppStrings.viewEventSchedule) {
      Get.toNamed(AppRoutes.eventSchedule);
    }
  }

  void onViewProfileTap(SpeakersModel speaker) {
    Get.toNamed(
      AppRoutes.speakerProfile,
      arguments: <String, dynamic>{
        'name': speaker.name,
        'role': speaker.role,
        'imagePath': speaker.imagePath,
      },
    );
  }
}
