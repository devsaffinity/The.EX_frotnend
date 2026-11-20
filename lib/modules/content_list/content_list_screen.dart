import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/models/content_doc.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/content_list/content_list_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class ContentListScreen extends GetView<ContentListController> {
  const ContentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.055, vertical: 0.018),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  const AppBackButton(size: 40),
                  SizedBox(width: context.wp(0.04)),
                  AppTextWidget(
                    AppStrings.contentLibrary,
                    fontSize: context.sp(0.047),
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.024)),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: context.palette.primary,
                      ),
                    );
                  }
                  if (controller.items.isEmpty) {
                    return Center(
                      child: AppTextWidget(
                        AppStrings.noContentYet,
                        fontSize: context.sp(0.032),
                        color: context.palette.textSecondary,
                      ),
                    );
                  }
                  return ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    itemCount: controller.items.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: context.hp(0.014)),
                    itemBuilder: (BuildContext context, int index) {
                      final ContentDoc item = controller.items[index];
                      return _ContentCard(
                        item: item,
                        onTap: () => controller.openDetail(item),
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

class _ContentCard extends StatelessWidget {
  final ContentDoc item;
  final VoidCallback onTap;

  const _ContentCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.02),
        decoration: BoxDecoration(
          color: context.palette.tint(Color(0xFFFCFAF3)),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: context.palette.border),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: context.wp(0.11),
              height: context.wp(0.11),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.palette.navyFill,
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppAssets.solarLibrary,
                  width: context.wp(0.05),
                  height: context.wp(0.05),
                  colorFilter: const ColorFilter.mode(
                    AppColors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(width: context.wp(0.035)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    item.title,
                    fontSize: context.sp(0.037),
                    fontWeight: FontWeight.w600,
                    color: context.palette.textPrimary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (item.speaker.isNotEmpty) ...<Widget>[
                    SizedBox(height: context.hp(0.005)),
                    AppTextWidget(
                      '${AppStrings.byAuthor} ${item.speaker}',
                      fontSize: context.sp(0.03),
                      color: context.palette.textSecondary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: context.wp(0.04),
              color: context.palette.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
