import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/modules/group_detail/group_detail_model.dart';

class GroupDetailController extends GetxController {
  final RxString groupTitle = ''.obs;
  final RxString query = ''.obs;

  /// Members loaded from the `users` collection (the invited cohort).
  final RxList<GroupMemberModel> onlineMembers = <GroupMemberModel>[].obs;
  StreamSubscription<List<AppUser>>? _usersSub;

  /// Members filtered by the search query.
  List<GroupMemberModel> get filteredMembers {
    final String q = query.value.trim().toLowerCase();
    if (q.isEmpty) {
      return onlineMembers;
    }
    return onlineMembers
        .where((GroupMemberModel m) => m.name.toLowerCase().contains(q))
        .toList();
  }

  void onSearchChanged(String value) => query.value = value;

  void rename(String name) {
    final String trimmed = name.trim();
    if (trimmed.isEmpty) {
      return;
    }
    groupTitle.value = trimmed;
    _toast(AppStrings.groupRenamed);
  }

  void showAddMembersInfo() => _toast(AppStrings.addMembersInfo);

  void _toast(String message) {
    Get.snackbar(
      AppStrings.generalChannel,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppPalette.current.navyFill,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  /// Avatar palette cycled per member.
  static const List<List<Color>> _palette = <List<Color>>[
    <Color>[Color(0xFFDDEBFF), Color(0xFF5B8EEA)],
    <Color>[Color(0xFFDDF5E1), Color(0xFF56B66A)],
    <Color>[Color(0xFFFFEDC7), Color(0xFFC5932A)],
    <Color>[Color(0xFFFADDF6), Color(0xFFE065C2)],
    <Color>[Color(0xFFFFE3E4), Color(0xFFE4787D)],
  ];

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

  @override
  void onInit() {
    super.onInit();
    groupTitle.value = (Get.arguments as String?) ?? AppStrings.generalChannel;
    _usersSub = FirestoreService.to.users().listen((List<AppUser> users) {
      onlineMembers.assignAll(
        users.asMap().entries.map((MapEntry<int, AppUser> e) {
          final List<Color> colors = _palette[e.key % _palette.length];
          final AppUser u = e.value;
          return GroupMemberModel(
            initials: u.initials,
            name: u.name.isEmpty ? AppStrings.communityMember : u.name,
            role: u.selectedEventName.isEmpty
                ? AppStrings.communityMember
                : u.selectedEventName,
            avatarColor: colors[0],
            avatarTextColor: colors[1],
          );
        }).toList(),
      );
    });
  }

  @override
  void onClose() {
    _usersSub?.cancel();
    super.onClose();
  }
}
