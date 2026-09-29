import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/profile/profile_controller.dart';
import 'package:gathera/modules/profile/profile_model.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/home_bottom_nav.dart';
import 'package:gathera/widgets/network_avatar.dart';
import 'package:get/get.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      bottomNavigationBar: Obx(
        () => HomeBottomNav(
          currentIndex: controller.currentNavIndex.value,
          items: const <HomeBottomNavItemData>[
            HomeBottomNavItemData(
              iconPath: AppAssets.home,
              label: AppStrings.navHome,
            ),
            HomeBottomNavItemData(
              iconPath: AppAssets.schedule,
              label: AppStrings.navSchedule,
            ),
            HomeBottomNavItemData(
              iconPath: AppAssets.community,
              label: AppStrings.navCommunity,
            ),
            HomeBottomNavItemData(
              iconPath: AppAssets.updates,
              label: AppStrings.navUpdates,
            ),
            HomeBottomNavItemData(
              iconPath: AppAssets.user,
              label: AppStrings.navProfile,
            ),
          ],
          onTap: controller.onNavTap,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.016),
          child: Column(
            children: <Widget>[
              Center(
                child: AppTextWidget(
                  AppStrings.profile,
                  fontSize: context.sp(0.06),
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: context.hp(0.025)),
              Row(
                children: <Widget>[
                  Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      Obx(
                        () => NetworkAvatar(
                          imageUrl: controller.photoUrl,
                          size: context.wp(0.20),
                          placeholderIcon: Icons.person,
                          backgroundColor: AppColors.whiteSoft,
                          textColor: AppColors.textSecondary,
                        ),
                      ),
                      Positioned(
                        right: -1,
                        top: 0,
                        child: Container(
                          width: context.wp(0.036),
                          height: context.wp(0.036),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.successGreen,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: context.wp(0.042)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Obx(
                          () => AppTextWidget(
                            controller.displayName,
                            fontSize: context.sp(0.050),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: context.hp(0.007)),
                        Obx(
                          () => AppTextWidget(
                            controller.displaySubtitle,
                            fontSize: context.sp(0.040),
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: controller.openEditProfile,
                    borderRadius: BorderRadius.circular(20),
                    child: Icon(Icons.edit_square, size: context.wp(0.045)),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.028)),
              Expanded(
                child: ListView.builder(
                  itemCount: controller.options.length + 1,
                  itemBuilder: (BuildContext context, int index) {
                    if (index == controller.options.length) {
                      return Padding(
                        padding: EdgeInsets.only(top: context.hp(0.022)),
                        child: _LogoutText(onTap: controller.showLogoutDialog),
                      );
                    }
                    final ProfileOptionModel item = controller.options[index];
                    return _ProfileLineTile(
                      title: item.title,
                      iconPath: item.iconPath,
                      onTap: item.title == AppStrings.notificationsSetting
                          ? controller.openNotificationSettings
                          // My Tickets disabled — module not reachable.
                          // : item.title == AppStrings.myTickets
                          // ? controller.openMyTickets
                          : item.title == AppStrings.subscription
                          ? controller.openSubscription
                          : item.title == AppStrings.cancelSubscription
                          ? controller.openCancelSubscription
                          : item.title == AppStrings.bookedSessions
                          ? controller.openSavedSessions
                          : item.title == AppStrings.savedContent
                          ? controller.openSavedContent
                          // Booked Hotels disabled — module not reachable.
                          // : item.title == AppStrings.bookedHotels
                          // ? controller.openSavedHotels
                          : item.title == AppStrings.privacyPolicy
                          ? controller.openLegalPolicies
                          : item.title == AppStrings.helpSupport
                          ? controller.openHelpSupport
                          : item.title == AppStrings.deleteAccount
                          ? controller.openDeleteAccount
                          : null,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileLineTile extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback? onTap;

  const _ProfileLineTile({
    required this.title,
    required this.iconPath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: context.hp(0.072),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.divider, width: 1),
          ),
        ),
        child: Row(
          children: <Widget>[
            SizedBox(width: context.wp(0.01)),
            SvgPicture.asset(
              iconPath,
              width: context.wp(0.048),
              height: context.wp(0.048),
              colorFilter: const ColorFilter.mode(
                AppColors.textPrimary,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: context.wp(0.04)),
            Expanded(
              child: AppTextWidget(
                title,
                fontSize: context.sp(0.037),
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogoutText extends StatelessWidget {
  final VoidCallback onTap;

  const _LogoutText({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.wp(0.04),
            vertical: context.hp(0.012),
          ),
          child: AppTextWidget(
            AppStrings.logout,
            fontSize: context.sp(0.042),
            fontWeight: FontWeight.w400,
            color: AppColors.softCoral,
          ),
        ),
      ),
    );
  }
}
