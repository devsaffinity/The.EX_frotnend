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

  /// People whose account role is above a regular attendee (admins,
  /// moderators), taken from the same `users` documents.
  final RxList<GroupMemberModel> adminMembers = <GroupMemberModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    groupTitle.value = (Get.arguments as String?) ?? AppStrings.generalChannel;
    _usersSub = FirestoreService.to.users().listen((List<AppUser> users) {
      final List<GroupMemberModel> admins = <GroupMemberModel>[];
      final List<GroupMemberModel> members = <GroupMemberModel>[];
      for (int i = 0; i < users.length; i++) {
        final AppUser u = users[i];
        final List<Color> colors = _palette[i % _palette.length];
        final String role = u.role.trim().toLowerCase();
        final bool isStaff = role.isNotEmpty && role != 'user';
        final GroupMemberModel member = GroupMemberModel(
          initials: u.initials,
          name: u.name.isEmpty ? AppStrings.communityMember : u.name,
          role: isStaff
              ? role[0].toUpperCase() + role.substring(1)
              : (u.selectedEventName.isEmpty
                    ? AppStrings.communityMember
                    : u.selectedEventName),
          avatarColor: colors[0],
          avatarTextColor: colors[1],
        );
        (isStaff ? admins : members).add(member);
      }
      adminMembers.assignAll(admins);
      onlineMembers.assignAll(members);
    });
  }

  @override
  void onClose() {
    _usersSub?.cancel();
    super.onClose();
  }
}
