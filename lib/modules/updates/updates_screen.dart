import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/updates/updates_controller.dart';
import 'package:gathera/modules/updates/updates_model.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/home_bottom_nav.dart';
import 'package:gathera/widgets/updates_card.dart';
import 'package:get/get.dart';

class UpdatesScreen extends GetView<UpdatesController> {
  const UpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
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
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        AppTextWidget(
                          AppStrings.allUpdates,
                          fontSize: context.sp(0.052),
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: context.hp(0.002)),
                        AppTextWidget(
                          AppStrings.sectionWave,
                          fontSize: context.sp(0.028),
                          color: context.palette.textSecondary,
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    color: context.palette.surface,
                    elevation: 8,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    offset: Offset(-context.wp(0.03), context.hp(0.055)),
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                            value: AppStrings.pinned,
                            child: SizedBox(
                              width: context.wp(0.28),
                              child: AppTextWidget(
                                AppStrings.pinned,
                                fontSize: context.sp(0.03),
                              ),
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.readAll,
                            child: SizedBox(
                              width: context.wp(0.28),
                              child: AppTextWidget(
                                AppStrings.readAll,
                                fontSize: context.sp(0.03),
                              ),
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.delete,
                            child: SizedBox(
                              width: context.wp(0.28),
                              child: AppTextWidget(
                                AppStrings.delete,
                                fontSize: context.sp(0.03),
                              ),
                            ),
                          ),
                        ],
                    child: Container(
                      width: context.wp(0.1),
                      height: context.wp(0.1),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.palette.surface,
                        border: Border.all(color: context.palette.navy),
                      ),
                      child: Icon(
                        Icons.menu_rounded,
                        size: context.wp(0.06),
                        color: context.palette.navy,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.018)),
              Obx(
                () => SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List<Widget>.generate(controller.tabs.length, (
                      int index,
                    ) {
                      final bool isSelected =
                          controller.selectedTabIndex.value == index;
                      return Padding(
                        padding: EdgeInsets.only(right: context.wp(0.02)),
                        child: InkWell(
                          onTap: () => controller.selectTab(index),
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.wp(0.035),
                              vertical: context.hp(0.01),
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? context.palette.navyFill
                                  : context.palette.surface,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: context.palette.navy),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                if (index > 0)
                                  Padding(
                                    padding: EdgeInsets.only(
                                      right: context.wp(0.014),
                                    ),
                                    child: SvgPicture.asset(
                                      index == 1
                                          ? AppAssets.boxes
                                          : index == 2
                                          ? AppAssets.announcement
                                          : AppAssets.solidSchedule,
                                      width: context.wp(0.034),
                                      height: context.wp(0.034),
                                      colorFilter: ColorFilter.mode(
                                        isSelected
                                            ? AppColors.white
                                            : context.palette.navy,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ),
                                AppTextWidget(
                                  controller.tabs[index],
                                  fontSize: context.sp(0.027),
                                  fontWeight: FontWeight.w400,
                                  color: isSelected
                                      ? AppColors.white
                                      : context.palette.navy,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
              SizedBox(height: context.hp(0.02)),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: context.palette.primary,
                      ),
                    );
                  }
                  final List<UpdatesItemModel> today = controller.todayUpdates;
                  final List<UpdatesItemModel> yesterday =
                      controller.yesterdayUpdates;
                  if (today.isEmpty && yesterday.isEmpty) {
                    return Center(
                      child: AppTextWidget(
                        AppStrings.noUpdatesYet,
                        fontSize: context.sp(0.032),
                        color: context.palette.textSecondary,
                      ),
                    );
                  }
                  return ListView(
                    children: <Widget>[
                      if (today.isNotEmpty) ...<Widget>[
                        AppTextWidget(
                          AppStrings.today,
                          fontSize: context.sp(0.031),
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: context.hp(0.012)),
                        ...today.map(
                          (UpdatesItemModel item) => Padding(
                            padding: EdgeInsets.only(bottom: context.hp(0.016)),
                            child: UpdatesCard(
                              tag: item.tag,
                              title: item.title,
                              body: item.body,
                              time: item.time,
                              author: item.author,
                              initials: item.initials,
                              cardColor: item.cardColor,
                              tagColor: item.tagColor,
                              tagTextColor: item.tagTextColor,
                              avatarColor: item.avatarColor,
                              avatarTextColor: item.avatarTextColor,
                              iconPath: item.iconPath,
                              onTap: () => controller.openUpdateDetail(item),
                            ),
                          ),
                        ),
                        SizedBox(height: context.hp(0.01)),
                      ],
                      if (yesterday.isNotEmpty) ...<Widget>[
                        AppTextWidget(
                          AppStrings.yesterday,
                          fontSize: context.sp(0.031),
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: context.hp(0.012)),
                        ...yesterday.map(
                          (UpdatesItemModel item) => Padding(
                            padding: EdgeInsets.only(bottom: context.hp(0.016)),
                            child: UpdatesCard(
                              tag: item.tag,
                              title: item.title,
                              body: item.body,
                              time: item.time,
                              author: item.author,
                              initials: item.initials,
                              cardColor: item.cardColor,
                              tagColor: item.tagColor,
                              tagTextColor: item.tagTextColor,
                              avatarColor: item.avatarColor,
                              avatarTextColor: item.avatarTextColor,
                              iconPath: item.iconPath,
                              onTap: () => controller.openUpdateDetail(item),
                            ),
                          ),
                        ),
                      ],
                    ],
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
