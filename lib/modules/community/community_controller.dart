import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/community/community_model.dart';
import 'package:gathera/modules/community_chat/community_chat_binding.dart';
import 'package:gathera/modules/community_chat/community_chat_screen.dart';
import 'package:gathera/modules/group_detail/group_detail_binding.dart';
import 'package:gathera/modules/group_detail/group_detail_screen.dart';
import 'package:gathera/routes/app_nav.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/services/community_path_service.dart';

class CommunityController extends GetxController {
  final RxInt currentNavIndex = 2.obs;

  /// Set true when the user taps "Read all"; clears the unread indicators.
  final RxBool allRead = false.obs;

  void onCommunityMenu(String value) {
    if (value == AppStrings.readAll) {
      allRead.value = true;
      _toast(AppStrings.allMarkedRead);
    } else if (value == AppStrings.pinned) {
      _toast(AppStrings.noPinnedYet);
    } else if (value == AppStrings.newCommunity) {
      _toast(AppStrings.communityAdminManaged);
    } else if (value == AppStrings.blocked) {
      openBlockedMembers();
    }
  }

  /// The blocked list, so a member can undo a block. Reached from the
  /// community menu; blocking itself happens on a message in a channel.
  Future<void> openBlockedMembers() async {
    final AppUser? me = await FirestoreService.to.fetchCurrentUser();
    final List<String> blocked = me?.blockedUserIds ?? const <String>[];
    if (blocked.isEmpty) {
      _toast(AppStrings.noBlockedMembers);
      return;
    }
    final List<AppUser> people = await FirestoreService.to.usersByIds(blocked);
    Get.dialog<void>(
      AlertDialog(
        backgroundColor: AppPalette.current.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(AppStrings.blockedMembers),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: people.length,
            itemBuilder: (BuildContext context, int i) {
              final AppUser u = people[i];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(u.name.isEmpty ? u.email : u.name),
                trailing: TextButton(
                  onPressed: () async {
                    await FirestoreService.to.unblockUser(u.uid);
                    Get.back<void>();
                    _toast(AppStrings.unblockedDone);
                  },
                  child: const Text(AppStrings.unblockMember),
                ),
              );
            },
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Get.back<void>(),
            child: const Text(AppStrings.done),
          ),
        ],
      ),
    );
  }

  void _toast(String message) {
    Get.snackbar(
      AppStrings.yourCommunity,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppPalette.current.navyFill,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  List<CommunitySectionModel> get sections => <CommunitySectionModel>[
    CommunitySectionModel(
      title: AppStrings.mainChannels,
      channels: const <CommunityChannelModel>[
        CommunityChannelModel(
          title: AppStrings.announcements,
          subtitle: AppStrings.announcementsBody,
          time: '2m',
          icon: Icons.campaign_rounded,
          iconBackground: Color(0xFFF9ECD0),
          iconColor: Color(0xFFE0A63E),
        ),
        CommunityChannelModel(
          title: AppStrings.generalChannel,
          subtitle: AppStrings.generalBody,
          time: '5m',
          icon: Icons.play_circle_fill_rounded,
          iconBackground: Color(0xFFF9DCDD),
          iconColor: Color(0xFFE26A6A),
        ),
        CommunityChannelModel(
          title: AppStrings.resources,
          subtitle: AppStrings.resourcesBody,
          time: '1h',
          icon: Icons.language_rounded,
          iconBackground: Color(0xFFD9EEFF),
          iconColor: Color(0xFF4D8CEB),
        ),
      ],
    ),
    CommunitySectionModel(
      title: AppStrings.subGroups,
      channels: <CommunityChannelModel>[
        CommunityChannelModel(
          title: CommunityPathService.primarySubGroup,
          subtitle: CommunityPathService.primarySubGroupBody,
          time: '2m',
          icon: Icons.settings_rounded,
          iconBackground: Color(0xFFFCE0E0),
          iconColor: Color(0xFFE16E74),
        ),
        CommunityChannelModel(
          title: CommunityPathService.secondarySubGroup,
          subtitle: CommunityPathService.secondarySubGroupBody,
          time: '2m',
          icon: Icons.lightbulb_rounded,
          iconBackground: Color(0xFFE2F6DE),
          iconColor: Color(0xFF59B86B),
        ),
        CommunityChannelModel(
          title: AppStrings.fitnessCrew,
          subtitle: AppStrings.fitnessCrewBody,
          time: '2m',
          icon: Icons.favorite_rounded,
          iconBackground: Color(0xFFDCEAF8),
          iconColor: Color(0xFF5487E8),
        ),
        CommunityChannelModel(
          title: AppStrings.artsCrafts,
          subtitle: AppStrings.artsCraftsBody,
          time: '2m',
          icon: Icons.palette_rounded,
          iconBackground: Color(0xFFFADAF7),
          iconColor: Color(0xFFEA62C8),
        ),
      ],
    ),
  ];

  void onNavTap(int index) {
    currentNavIndex.value = index;
    if (index == 0) {
      AppNav.backToHome();
    } else if (index == 1) {
      Get.offNamed(AppRoutes.eventSchedule);
    } else if (index == 3) {
      Get.offNamed(AppRoutes.updatesPage);
    } else if (index == 4) {
      Get.offNamed(AppRoutes.profilePage);
    }
  }

  void openChannel(CommunityChannelModel channel) {
    Get.to(
      () => const CommunityChatScreen(),
      binding: CommunityChatBinding(),
      arguments: channel.title,
    );
  }

  void openGroupDetail() {
    Get.to(
      () => const GroupDetailScreen(),
      binding: GroupDetailBinding(),
      arguments: AppStrings.generalChannel,
    );
  }
}
