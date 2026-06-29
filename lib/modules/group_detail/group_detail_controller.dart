import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/group_detail/group_detail_model.dart';

class GroupDetailController extends GetxController {
  late final String groupTitle;

  final List<GroupMemberModel> adminMembers = const <GroupMemberModel>[
    GroupMemberModel(
      initials: 'SR',
      name: AppStrings.sarahRahman,
      role: AppStrings.communityLead,
      avatarColor: Color(0xFFFFEAB8),
      avatarTextColor: Color(0xFFB7831F),
    ),
    GroupMemberModel(
      initials: 'MH',
      name: AppStrings.mikeHassan,
      role: AppStrings.moderator,
      avatarColor: Color(0xFFFFD9DB),
      avatarTextColor: Color(0xFFE06C75),
    ),
  ];

  final List<GroupMemberModel> onlineMembers = const <GroupMemberModel>[
    GroupMemberModel(
      initials: 'AK',
      name: AppStrings.amiraKhalil,
      role: AppStrings.sectionView3,
      avatarColor: Color(0xFFDDEBFF),
      avatarTextColor: Color(0xFF5B8EEA),
    ),
    GroupMemberModel(
      initials: 'JT',
      name: AppStrings.jacobTorres,
      role: AppStrings.sectionView5,
      avatarColor: Color(0xFFDDF5E1),
      avatarTextColor: Color(0xFF56B66A),
    ),
    GroupMemberModel(
      initials: 'NS',
      name: AppStrings.nuhaSaeid,
      role: AppStrings.sectionView3,
      avatarColor: Color(0xFFFFEDC7),
      avatarTextColor: Color(0xFFC5932A),
    ),
    GroupMemberModel(
      initials: 'FA',
      name: AppStrings.fatimaAlAmin,
      role: AppStrings.sectionView3,
      avatarColor: Color(0xFFFADDF6),
      avatarTextColor: Color(0xFFE065C2),
    ),
    GroupMemberModel(
      initials: 'SR',
      name: AppStrings.sarahRahmanAlt,
      role: AppStrings.sectionView3,
      avatarColor: Color(0xFFFFE3E4),
      avatarTextColor: Color(0xFFE4787D),
    ),
    GroupMemberModel(
      initials: 'MH',
      name: AppStrings.mikeHassanAlt,
      role: AppStrings.sectionView3,
      avatarColor: Color(0xFFDCEBFF),
      avatarTextColor: Color(0xFF6896F0),
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    groupTitle = (Get.arguments as String?) ?? AppStrings.generalChannel;
  }
}
