import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/group_detail/group_detail_controller.dart';
import 'package:gathera/modules/group_detail/group_detail_model.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/group_member_tile.dart';
import 'package:get/get.dart';

class GroupDetailScreen extends GetView<GroupDetailController> {
  const GroupDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  _CircleIconButton(
                    onTap: Get.back,
                    child: SvgPicture.asset(
                      AppAssets.backArrow,
                      width: context.wp(0.04),
                      height: context.wp(0.04),
                      colorFilter: const ColorFilter.mode(
                        AppColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  const Spacer(),
                  PopupMenuButton<String>(
                    color: AppColors.white,
                    elevation: 8,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    offset: Offset(-context.wp(0.03), context.hp(0.055)),
                    onSelected: (String value) {
                      if (value == AppStrings.changeName) {
                        _openRenameDialog(context);
                      } else if (value == AppStrings.addMembers) {
                        controller.showAddMembersInfo();
                      }
                    },
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                            value: AppStrings.addMembers,
                            child: AppTextWidget(
                              AppStrings.addMembers,
                              fontSize: context.sp(0.031),
                              color: AppColors.textPrimary,
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.changeName,
                            child: AppTextWidget(
                              AppStrings.changeName,
                              fontSize: context.sp(0.031),
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                    child: _CircleIconButton(
                      onTap: null,
                      child: Icon(
                        Icons.menu_rounded,
                        size: context.wp(0.052),
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.022)),
              Container(
                width: context.wp(0.19),
                height: context.wp(0.19),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFFCE2E3),
                ),
                child: Icon(
                  Icons.chat_bubble_rounded,
                  size: context.wp(0.074),
                  color: const Color(0xFFE97575),
                ),
              ),
              SizedBox(height: context.hp(0.018)),
              Obx(
                () => AppTextWidget(
                  controller.groupTitle.value,
                  fontSize: context.sp(0.056),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: context.hp(0.007)),
              AppTextWidget(
                AppStrings.communityOnline,
                fontSize: context.sp(0.032),
                color: AppColors.textSecondary,
              ),
              SizedBox(height: context.hp(0.012)),
              AppTextWidget(
                AppStrings.createdBy,
                fontSize: context.sp(0.029),
                color: AppColors.textSecondary,
              ),
              SizedBox(height: context.hp(0.022)),
              Container(
                height: context.hp(0.058),
                padding: EdgeInsets.symmetric(horizontal: context.wp(0.038)),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.search_rounded,
                      size: context.wp(0.045),
                      color: AppColors.primary,
                    ),
                    SizedBox(width: context.wp(0.02)),
                    Expanded(
                      child: TextField(
                        onChanged: controller.onSearchChanged,
                        style: TextStyle(
                          fontFamily: AppStrings.fontFamily,
                          fontSize: context.sp(0.029),
                          color: AppColors.textPrimary,
                        ),
                        decoration: const InputDecoration(
                          isCollapsed: true,
                          border: InputBorder.none,
                          hintText: AppStrings.searchMembersHint,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.hp(0.022)),
              Expanded(
                child: Obx(
                  () => ListView(
                    children: <Widget>[
                      _SectionTitle(title: AppStrings.adminsModerators),
                      SizedBox(height: context.hp(0.012)),
                      ...controller.adminMembers.map(
                        (GroupMemberModel member) => GroupMemberTile(
                          initials: member.initials,
                          name: member.name,
                          role: member.role,
                          avatarColor: member.avatarColor,
                          avatarTextColor: member.avatarTextColor,
                        ),
                      ),
                      SizedBox(height: context.hp(0.01)),
                      _SectionTitle(title: AppStrings.onlineCount),
                      SizedBox(height: context.hp(0.012)),
                      ...controller.filteredMembers.map(
                        (GroupMemberModel member) => GroupMemberTile(
                          initials: member.initials,
                          name: member.name,
                          role: member.role,
                          avatarColor: member.avatarColor,
                          avatarTextColor: member.avatarTextColor,
                        ),
                      ),
                      SizedBox(height: context.hp(0.008)),
                      Center(
                        child: AppTextWidget(
                          AppStrings.viewMoreMembers,
                          fontSize: context.sp(0.031),
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: context.hp(0.02)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openRenameDialog(BuildContext context) async {
    final TextEditingController field = TextEditingController(
      text: controller.groupTitle.value,
    );
    await showDialog<void>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          backgroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: AppTextWidget(
            AppStrings.renameGroup,
            fontSize: context.sp(0.042),
            fontWeight: FontWeight.w600,
          ),
          content: TextField(
            controller: field,
            autofocus: true,
            style: TextStyle(
              fontFamily: AppStrings.fontFamily,
              fontSize: context.sp(0.032),
              color: AppColors.textPrimary,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.whiteSoft,
              hintText: AppStrings.groupName,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: AppTextWidget(
                AppStrings.cancel,
                fontSize: context.sp(0.032),
                color: AppColors.textSecondary,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                controller.rename(field.text);
                Navigator.of(ctx).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.actionNavy,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: AppTextWidget(
                AppStrings.save,
                fontSize: context.sp(0.032),
                color: AppColors.white,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;

  const _CircleIconButton({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    final Widget button = Container(
      width: context.wp(0.1),
      height: context.wp(0.1),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.white,
        border: Border.all(color: AppColors.primary),
      ),
      child: Center(child: child),
    );

    if (onTap == null) {
      return button;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: button,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return AppTextWidget(
      title,
      fontSize: context.sp(0.031),
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
    );
  }
}
