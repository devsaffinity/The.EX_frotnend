import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/constants/brand_theme.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/community/community_controller.dart';
import 'package:gathera/modules/community/community_model.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/community_channel_tile.dart';
import 'package:gathera/widgets/home_bottom_nav.dart';
import 'package:get/get.dart';

class CommunityScreen extends GetView<CommunityController> {
  const CommunityScreen({super.key});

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
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        AppTextWidget(
                          AppStrings.yourCommunity,
                          fontSize: context.sp(0.058),
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: context.hp(0.002)),
                        AppTextWidget(
                          AppStrings.communitySubtitle,
                          fontSize: context.sp(0.032),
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
                    onSelected: controller.onCommunityMenu,
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                            value: AppStrings.newCommunity,
                            child: AppTextWidget(
                              AppStrings.newCommunity,
                              fontSize: context.sp(0.031),
                              color: context.palette.textPrimary,
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.pinned,
                            child: AppTextWidget(
                              AppStrings.pinned,
                              fontSize: context.sp(0.031),
                              color: context.palette.textPrimary,
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.readAll,
                            child: AppTextWidget(
                              AppStrings.readAll,
                              fontSize: context.sp(0.031),
                              color: context.palette.textPrimary,
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.blocked,
                            child: AppTextWidget(
                              AppStrings.blocked,
                              fontSize: context.sp(0.031),
                              color: context.palette.textPrimary,
                            ),
                          ),
                        ],
                    child: _MenuCircleButton(size: context.wp(0.1)),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.018)),
              InkWell(
                onTap: controller.openGroupDetail,
                borderRadius: BorderRadius.circular(16),
                child: _CommunityHeaderCard(),
              ),
              SizedBox(height: context.hp(0.014)),
              const _CommunityIntroCard(),
              SizedBox(height: context.hp(0.02)),
              Expanded(
                child: ListView.builder(
                  itemCount: controller.sections.length,
                  itemBuilder: (BuildContext context, int index) {
                    final CommunitySectionModel section =
                        controller.sections[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: context.hp(0.018)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          AppTextWidget(
                            section.title,
                            fontSize: context.sp(0.039),
                            fontWeight: FontWeight.w600,
                          ),
                          SizedBox(height: context.hp(0.008)),
                          ...section.channels.map(
                            (CommunityChannelModel channel) => Obx(
                              () => CommunityChannelTile(
                                title: channel.title,
                                subtitle: channel.subtitle,
                                time: channel.time,
                                icon: channel.icon,
                                iconBackground: channel.iconBackground,
                                iconColor: channel.iconColor,
                                hasUnreadDot:
                                    channel.hasUnreadDot &&
                                    !controller.allRead.value,
                                onTap: () => controller.openChannel(channel),
                              ),
                            ),
                          ),
                        ],
                      ),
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

class _CommunityHeaderCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: context.hp(0.108),
      padding: EdgeInsets.only(left: context.wp(0.045)),
      decoration: BoxDecoration(
        // Dark mode uses the palette's own card color (burgundy-black on the
        // GAL.EX side) rather than a darkened cream.
        color: context.palette.isDark
            ? context.palette.card
            : context.palette.tint(Color(0xFFFEFBF4)),
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: <Widget>[
          Positioned(
            top: -context.wp(0.01),
            right: context.wp(0.18),
            child: _Bubble(
              size: context.wp(0.078),
              color: context.palette.isDark
                  ? context.palette.surfaceSoft
                  : const Color(0xFFF3E4DB),
            ),
          ),
          Positioned(
            top: -context.wp(0.008),
            right: -context.wp(0.03),
            child: _Bubble(
              size: context.wp(0.19),
              color: context.palette.isDark
                  ? context.palette.surfaceSoft
                  : const Color(0xFFF6E9E2),
            ),
          ),
          Positioned(
            top: context.wp(0.09),
            right: context.wp(0.14),
            child: _Bubble(
              size: context.wp(0.05),
              color: context.palette.isDark
                  ? context.palette.surfaceSoft
                  : const Color(0xFFF1E0D8),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              width: context.wp(0.69),
              child: Row(
                children: <Widget>[
                  Container(
                    width: context.wp(0.13),
                    height: context.hp(0.06),
                    // The logo is dark artwork: give it a light backing in dark mode.
                    padding: context.palette.isDark
                        ? const EdgeInsets.all(4)
                        : EdgeInsets.zero,
                    decoration: context.palette.isDark
                        ? BoxDecoration(
                            color: CommunityPathService.isMensPath
                                ? AppColors.manExCard
                                : AppColors.galExCard,
                            borderRadius: BorderRadius.circular(12),
                          )
                        : null,
                    child: Image.asset(
                      CommunityPathService.communityLogo,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: context.wp(0.035)),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        AppTextWidget(
                          CommunityPathService.communityTitle,
                          fontSize: context.sp(0.041),
                          fontWeight: FontWeight.w600,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: context.hp(0.009)),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Icon(
                              Icons.people_alt_rounded,
                              size: context.wp(0.034),
                              color: context.palette.navy,
                            ),
                            SizedBox(width: context.wp(0.009)),
                            AppTextWidget(
                              AppStrings.membersCount,
                              fontSize: context.sp(0.027),
                              fontWeight: FontWeight.w400,
                              color: context.palette.textPrimary,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(width: context.wp(0.032)),
                            Icon(
                              Icons.access_time_filled_rounded,
                              size: context.wp(0.033),
                              color: context.palette.navy,
                            ),
                            SizedBox(width: context.wp(0.009)),
                            Flexible(
                              child: AppTextWidget(
                                AppStrings.establishedDate,
                                fontSize: context.sp(0.027),
                                fontWeight: FontWeight.w400,
                                color: context.palette.textPrimary,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuCircleButton extends StatelessWidget {
  final double size;

  const _MenuCircleButton({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.palette.surface,
        border: Border.all(color: context.palette.primary),
      ),
      child: Icon(
        Icons.menu_rounded,
        size: size * 0.52,
        color: context.palette.primary,
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  final double size;
  final Color? color;

  const _Bubble({required this.size, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color ?? context.palette.softFill.withValues(alpha: 0.8),
      ),
    );
  }
}

/// A short "what this community is" introduction shown at the top of the
/// community tab, themed for MAN.EX / GAL.EX. Copy is placeholder pending the
/// client's final content.
class _CommunityIntroCard extends StatelessWidget {
  const _CommunityIntroCard();

  @override
  Widget build(BuildContext context) {
    final BrandTheme brand = BrandTheme.current();
    return Container(
      width: double.infinity,
      padding: context.symmetricPadding(horizontal: 0.045, vertical: 0.02),
      decoration: BoxDecoration(
        color: brand.bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              AppTextWidget(
                brand.name,
                fontSize: context.sp(0.042),
                fontWeight: FontWeight.w700,
                color: brand.accent,
              ),
              SizedBox(width: context.wp(0.02)),
              Expanded(
                child: AppTextWidget(
                  brand.tagline,
                  fontSize: context.sp(0.026),
                  fontWeight: FontWeight.w500,
                  color: AppColors.white.withValues(alpha: 0.85),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(0.01)),
          AppTextWidget(
            brand.about,
            fontSize: context.sp(0.03),
            color: AppColors.white,
            height: 1.45,
          ),
        ],
      ),
    );
  }
}
