import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/speakers/speakers_controller.dart';
import 'package:gathera/modules/speakers/speakers_model.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class SpeakersScreen extends GetView<SpeakersController> {
  const SpeakersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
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
                      colorFilter: const ColorFilter.mode(
                        AppColors.primary,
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
                    color: AppColors.white,
                    surfaceTintColor: AppColors.white,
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
                                color: AppColors.textPrimary,
                              ),
                            ),
                          )
                          .toList();
                    },
                    child: _CircleIconButton(
                      onTap: null,
                      child: const Icon(
                        Icons.menu_rounded,
                        size: 18,
                        color: AppColors.primary,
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
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.search_rounded,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: context.wp(0.025)),
                    AppTextWidget(
                      AppStrings.searchSpeaker,
                      fontSize: context.sp(0.03),
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.hp(0.02)),
              Expanded(
                child: ListView.separated(
                  itemCount: controller.speakers.length,
                  separatorBuilder: (_, __) => SizedBox(height: context.hp(0.016)),
                  itemBuilder: (BuildContext context, int index) {
                    final SpeakersModel item = controller.speakers[index];
                    return Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.wp(0.035),
                        vertical: context.hp(0.018),
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            width: context.wp(0.12),
                            height: context.wp(0.12),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage(item.imagePath),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(width: context.wp(0.03)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Expanded(
                                      child: AppTextWidget(
                                        item.name,
                                        fontSize: context.sp(0.039),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    AppTextWidget(
                                      item.time,
                                      fontSize: context.sp(0.026),
                                      color: AppColors.textPrimary,
                                    ),
                                  ],
                                ),
                                SizedBox(height: context.hp(0.003)),
                                AppTextWidget(
                                  item.role,
                                  fontSize: context.sp(0.028),
                                  color: AppColors.textSecondary,
                                  height: 1.3,
                                ),
                                SizedBox(height: context.hp(0.014)),
                                Row(
                                  children: <Widget>[
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: context.wp(0.03),
                                        vertical: context.hp(0.006),
                                      ),
                                      decoration: BoxDecoration(
                                        color: item.tagColor,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: AppTextWidget(
                                        item.tag,
                                        fontSize: context.sp(0.024),
                                        color: AppColors.textPrimary,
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
                                        color: AppColors.primary,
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
                ),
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

  const _CircleIconButton({
    required this.onTap,
    required this.child,
  });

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
      borderRadius: BorderRadius.circular(40),
      child: button,
    );
  }
}
