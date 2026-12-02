import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/models/speaker_doc.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/speakers/speakers_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/network_avatar.dart';
import 'package:get/get.dart';

/// Soft pastel palette cycled through for speaker expertise tags.
const List<Color> _kTagColors = <Color>[
  Color(0xFFF3E7B6),
  Color(0xFFF6D7D7),
  Color(0xFFDCEAF8),
  Color(0xFFDDF5DF),
];

class SpeakersScreen extends GetView<SpeakersController> {
  const SpeakersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.045, vertical: 0.02),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  _CircleIconButton(
                    onTap: Get.back,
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
                  SizedBox(width: context.wp(0.03)),
                  Expanded(
                    child: AppTextWidget(
                      AppStrings.allSpeakers,
                      fontSize: context.sp(0.046),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  PopupMenuButton<String>(
                    color: context.palette.surface,
                    surfaceTintColor: context.palette.surface,
                    position: PopupMenuPosition.under,
                    padding: EdgeInsets.zero,
                    offset: const Offset(-12, 18),
                    constraints: const BoxConstraints(
                      minWidth: 170,
                      maxWidth: 170,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 6,
                    onSelected: controller.onMenuSelected,
                    itemBuilder: (BuildContext context) {
                      return controller.menuItems
                          .map(
                            (String item) => PopupMenuItem<String>(
                              value: item,
                              height: 38,
                              child: AppTextWidget(
                                item,
                                fontSize: context.sp(0.03),
                                color: context.palette.textPrimary,
                              ),
                            ),
                          )
                          .toList();
                    },
                    child: _CircleIconButton(
                      onTap: null,
                      child: Icon(
                        Icons.menu_rounded,
                        size: 18,
                        color: context.palette.primary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.02)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.wp(0.04),
                  vertical: context.hp(0.015),
                ),
                decoration: BoxDecoration(
                  color: context.palette.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: context.palette.border),
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.search_rounded,
                      size: 18,
                      color: context.palette.primary,
                    ),
                    SizedBox(width: context.wp(0.025)),
                    AppTextWidget(
                      AppStrings.searchSpeaker,
                      fontSize: context.sp(0.03),
                      color: context.palette.textSecondary,
                    ),
                  ],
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
                  if (controller.speakers.isEmpty) {
                    return Center(
                      child: AppTextWidget(
                        AppStrings.noSpeakersYet,
                        fontSize: context.sp(0.032),
                        color: context.palette.textSecondary,
                      ),
                    );
                  }
                  return ListView.separated(
                    itemCount: controller.speakers.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: context.hp(0.016)),
                    itemBuilder: (BuildContext context, int index) {
                      final SpeakerDoc item = controller.speakers[index];
                      final String tag = item.expertise.isNotEmpty
                          ? item.expertise.first
                          : item.topic;
                      final String role = item.company.isEmpty
                          ? item.role
                          : '${item.role}, ${item.company}';
                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.wp(0.035),
                          vertical: context.hp(0.018),
                        ),
                        decoration: BoxDecoration(
                          color: context.palette.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: context.palette.border),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            NetworkAvatar(
                              imageUrl: item.avatar,
                              size: context.wp(0.12),
                              initials: item.initials,
                            ),
                            SizedBox(width: context.wp(0.03)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  AppTextWidget(
                                    item.name,
                                    fontSize: context.sp(0.039),
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: context.hp(0.003)),
                                  AppTextWidget(
                                    role,
                                    fontSize: context.sp(0.028),
                                    color: context.palette.textSecondary,
                                    height: 1.3,
                                  ),
                                  SizedBox(height: context.hp(0.014)),
                                  Row(
                                    children: <Widget>[
                                      if (tag.isNotEmpty)
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: context.wp(0.03),
                                            vertical: context.hp(0.006),
                                          ),
                                          decoration: BoxDecoration(
                                            color: context.palette.tint(
                                              _kTagColors[index %
                                                  _kTagColors.length],
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          child: AppTextWidget(
                                            tag,
                                            fontSize: context.sp(0.024),
                                            color: context.palette.textPrimary,
                                          ),
                                        ),
                                      const Spacer(),
                                      InkWell(
                                        onTap: () =>
                                            controller.onViewProfileTap(item),
                                        child: AppTextWidget(
                                          AppStrings.viewProfile,
                                          fontSize: context.sp(0.028),
                                          fontWeight: FontWeight.w600,
                                          color: context.palette.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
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
        color: context.palette.surface,
        border: Border.all(color: context.palette.primary),
      ),
      child: Center(child: child),
    );

    if (onTap == null) {
      return button;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: button,
    );
  }
}
