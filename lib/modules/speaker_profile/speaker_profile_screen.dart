import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/models/content_doc.dart';
import 'package:gathera/data/models/session_doc.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/speaker_profile/speaker_profile_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/network_avatar.dart';
import 'package:get/get.dart';

class SpeakerProfileScreen extends GetView<SpeakerProfileController> {
  const SpeakerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Color> topicColors = <Color>[
      const Color(0xFFF7EAC0),
      const Color(0xFFF7DDE3),
      const Color(0xFFDDF5E1),
    ];

    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.018),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  _CircleBackButton(onTap: Get.back),
                  SizedBox(width: context.wp(0.03)),
                  Expanded(
                    child: AppTextWidget(
                      AppStrings.speakerDetail,
                      fontSize: context.sp(0.044),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  _ShareButton(size: context.wp(0.1), onTap: controller.share),
                ],
              ),
              SizedBox(height: context.hp(0.02)),
              Expanded(
                child: Obx(() {
                  final SpeakerDoc? s = controller.speaker.value;
                  final List<String> topics = s?.expertise ?? <String>[];
                  return ListView(
                    padding: EdgeInsets.only(bottom: context.hp(0.02)),
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.wp(0.042),
                          vertical: context.hp(0.022),
                        ),
                        decoration: BoxDecoration(
                          color: context.palette.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: context.palette.border),
                        ),
                        child: Column(
                          children: <Widget>[
                            NetworkAvatar(
                              imageUrl: controller.displayImageUrl,
                              size: context.wp(0.17),
                              fallbackAsset: AppAssets.speakerOne,
                              initials: s?.initials ?? '',
                            ),
                            SizedBox(height: context.hp(0.016)),
                            AppTextWidget(
                              controller.displayName,
                              fontSize: context.sp(0.046),
                              fontWeight: FontWeight.w500,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: context.hp(0.0035)),
                            AppTextWidget(
                              controller.displayRole,
                              fontSize: context.sp(0.029),
                              color: context.palette.textSecondary,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: context.hp(0.016)),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                if (controller.hasLinkedin)
                                  _SocialChip(
                                    label: AppStrings.linkedin,
                                    iconPath: AppAssets.mdiLinkedin,
                                    backgroundColor: context.palette.navyFill,
                                    onTap: controller.openLinkedin,
                                  ),
                                if (controller.hasLinkedin &&
                                    controller.hasTwitter)
                                  SizedBox(width: context.wp(0.024)),
                                if (controller.hasTwitter)
                                  _SocialChip(
                                    label: AppStrings.xTwitter,
                                    iconPath: AppAssets.primeTwitter,
                                    backgroundColor: AppColors.dustyRose,
                                    onTap: controller.openTwitter,
                                  ),
                              ],
                            ),
                            SizedBox(height: context.hp(0.02)),
                            Row(
                              children: <Widget>[
                                Expanded(
                                  child: _StatCard(
                                    value: (s?.experience ?? 0) > 0
                                        ? '${s!.experience}+'
                                        : '—',
                                    label: AppStrings.yearsExperience,
                                  ),
                                ),
                                SizedBox(width: context.wp(0.02)),
                                Expanded(
                                  child: _StatCard(
                                    value: (s?.countries ?? 0) > 0
                                        ? '${s!.countries}+'
                                        : '—',
                                    label: AppStrings.countries,
                                  ),
                                ),
                                SizedBox(width: context.wp(0.02)),
                                Expanded(
                                  child: _StatCard(
                                    value: (s?.category.isNotEmpty ?? false)
                                        ? s!.category
                                        : AppStrings.keynote,
                                    label: AppStrings.category,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: context.hp(0.02)),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.wp(0.04),
                          vertical: context.hp(0.016),
                        ),
                        decoration: BoxDecoration(
                          color: context.palette.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: context.palette.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            if ((s?.bio ?? '').isNotEmpty) ...<Widget>[
                              AppTextWidget(
                                AppStrings.bio,
                                fontSize: context.sp(0.031),
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(height: context.hp(0.012)),
                              AppTextWidget(
                                s!.bio,
                                fontSize: context.sp(0.0255),
                                color: context.palette.textPrimary,
                                height: 1.42,
                              ),
                              SizedBox(height: context.hp(0.022)),
                            ],
                            if (topics.isNotEmpty) ...<Widget>[
                              AppTextWidget(
                                AppStrings.topics,
                                fontSize: context.sp(0.031),
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(height: context.hp(0.012)),
                              Wrap(
                                spacing: context.wp(0.02),
                                runSpacing: context.hp(0.008),
                                children: topics.asMap().entries.map((
                                  MapEntry<int, String> entry,
                                ) {
                                  return Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: context.wp(0.03),
                                      vertical: context.hp(0.007),
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          topicColors[entry.key %
                                              topicColors.length],
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: AppTextWidget(
                                      entry.value,
                                      fontSize: context.sp(0.024),
                                      color: context.palette.textPrimary,
                                    ),
                                  );
                                }).toList(),
                              ),
                              SizedBox(height: context.hp(0.022)),
                            ],
                            AppTextWidget(
                              '${AppStrings.sessionsLabel} (${controller.sessions.length})',
                              fontSize: context.sp(0.028),
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(height: context.hp(0.012)),
                            if (controller.sessions.isEmpty)
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: context.hp(0.01),
                                ),
                                child: AppTextWidget(
                                  AppStrings.noSessionsYet,
                                  fontSize: context.sp(0.026),
                                  color: context.palette.textSecondary,
                                ),
                              )
                            else
                              Column(
                                children: controller.sessions
                                    .asMap()
                                    .entries
                                    .map((MapEntry<int, SessionDoc> entry) {
                                      final SessionDoc session = entry.value;
                                      return _SpeakerSessionTile(
                                        title: session.name,
                                        subtitle:
                                            <String>[
                                                  session.date,
                                                  session.time,
                                                  session.location,
                                                ]
                                                .where(
                                                  (String e) => e.isNotEmpty,
                                                )
                                                .join(' · '),
                                        iconPath: entry.key % 3 == 2
                                            ? AppAssets.group35
                                            : entry.key % 3 == 1
                                            ? AppAssets.mingcuteMicAiFill
                                            : AppAssets.mingcuteAiFill,
                                        onTap: () =>
                                            controller.onSessionTap(session),
                                      );
                                    })
                                    .toList(),
                              ),
                            if (controller.contents.isNotEmpty) ...<Widget>[
                              SizedBox(height: context.hp(0.022)),
                              AppTextWidget(
                                '${AppStrings.contentsLabel} (${controller.contents.length})',
                                fontSize: context.sp(0.028),
                                fontWeight: FontWeight.w500,
                              ),
                              SizedBox(height: context.hp(0.012)),
                              Column(
                                children: controller.contents
                                    .map(
                                      (ContentDoc c) => _SpeakerContentTile(
                                        title: c.title,
                                        subtitle: c.category.isEmpty
                                            ? '${AppStrings.byAuthor} ${c.speaker}'
                                            : c.category,
                                        onTap: () => controller.onContentTap(c),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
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

class _CircleBackButton extends StatelessWidget {
  final VoidCallback onTap;

  const _CircleBackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        width: context.wp(0.1),
        height: context.wp(0.1),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.palette.surface,
          border: Border.all(color: context.palette.primary),
        ),
        child: Center(
          child: SvgPicture.asset(
            AppAssets.backArrow,
            width: context.wp(0.038),
            height: context.wp(0.038),
            colorFilter: ColorFilter.mode(
              context.palette.primary,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  final double size;
  final VoidCallback onTap;

  const _ShareButton({required this.size, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.palette.surface,
          border: Border.all(color: context.palette.primary),
        ),
        child: Icon(
          Icons.share_outlined,
          size: size * 0.48,
          color: context.palette.primary,
        ),
      ),
    );
  }
}

class _SocialChip extends StatelessWidget {
  final String label;
  final String iconPath;
  final Color backgroundColor;
  final VoidCallback onTap;

  const _SocialChip({
    required this.label,
    required this.iconPath,
    required this.backgroundColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.wp(0.04),
          vertical: context.hp(0.01),
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SvgPicture.asset(
              iconPath,
              width: context.wp(0.035),
              height: context.wp(0.035),
              colorFilter: const ColorFilter.mode(
                AppColors.white,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: context.wp(0.016)),
            AppTextWidget(
              label,
              fontSize: context.sp(0.0245),
              color: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.014),
        vertical: context.hp(0.016),
      ),
      decoration: BoxDecoration(
        color: context.palette.cardSelected,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: <Widget>[
          AppTextWidget(
            value,
            fontSize: context.sp(0.036),
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.hp(0.004)),
          AppTextWidget(
            label,
            fontSize: context.sp(0.022),
            color: context.palette.textSecondary,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _SpeakerSessionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String iconPath;
  final VoidCallback onTap;

  const _SpeakerSessionTile({
    required this.title,
    required this.subtitle,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isGroupIcon = iconPath == AppAssets.group35;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(0.012)),
        padding: EdgeInsets.symmetric(vertical: context.hp(0.003)),
        child: Row(
          children: <Widget>[
            Container(
              width: context.wp(0.092),
              height: context.wp(0.092),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.palette.tint(AppColors.softCoralBackground),
              ),
              child: Center(
                child: SvgPicture.asset(
                  iconPath,
                  width: isGroupIcon ? context.wp(0.038) : context.wp(0.04),
                  height: isGroupIcon ? context.wp(0.038) : context.wp(0.04),
                  colorFilter: isGroupIcon
                      ? null
                      : const ColorFilter.mode(
                          AppColors.dustyRose,
                          BlendMode.srcIn,
                        ),
                ),
              ),
            ),
            SizedBox(width: context.wp(0.032)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    title,
                    fontSize: context.sp(0.032),
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF64779A),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle.isNotEmpty) ...<Widget>[
                    SizedBox(height: context.hp(0.0035)),
                    AppTextWidget(
                      subtitle,
                      fontSize: context.sp(0.024),
                      color: context.palette.textSecondary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: context.wp(0.018)),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: context.wp(0.043),
              color: context.palette.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}

class _SpeakerContentTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SpeakerContentTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: EdgeInsets.only(bottom: context.hp(0.012)),
        padding: EdgeInsets.symmetric(vertical: context.hp(0.003)),
        child: Row(
          children: <Widget>[
            Container(
              width: context.wp(0.092),
              height: context.wp(0.092),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.palette.tint(AppColors.softCoralBackground),
              ),
              child: Icon(
                Icons.menu_book_rounded,
                size: context.wp(0.042),
                color: AppColors.dustyRose,
              ),
            ),
            SizedBox(width: context.wp(0.032)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    title,
                    fontSize: context.sp(0.032),
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF64779A),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle.isNotEmpty) ...<Widget>[
                    SizedBox(height: context.hp(0.0035)),
                    AppTextWidget(
                      subtitle,
                      fontSize: context.sp(0.024),
                      color: context.palette.textSecondary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: context.wp(0.018)),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: context.wp(0.043),
              color: context.palette.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}
