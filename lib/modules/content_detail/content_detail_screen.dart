import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/content_detail/content_detail_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class ContentDetailScreen extends GetView<ContentDetailController> {
  const ContentDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final content = controller.content;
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
                  Expanded(
                    child: AppTextWidget(
                      AppStrings.contentTitle,
                      fontSize: context.sp(0.047),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Obx(
                    () => InkWell(
                      onTap: controller.toggleSave,
                      borderRadius: BorderRadius.circular(40),
                      child: Container(
                        width: context.wp(0.1),
                        height: context.wp(0.1),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.palette.surface,
                          border: Border.all(color: context.palette.navy),
                        ),
                        child: Icon(
                          controller.isSaved.value
                              ? Icons.bookmark
                              : Icons.bookmark_border_rounded,
                          size: context.wp(0.05),
                          color: context.palette.navy,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.024)),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: <Widget>[
                    AppTextWidget(
                      content.title,
                      fontSize: context.sp(0.055),
                      fontWeight: FontWeight.w700,
                      color: context.palette.textPrimary,
                      height: 1.25,
                    ),
                    SizedBox(height: context.hp(0.012)),
                    Row(
                      children: <Widget>[
                        if (content.speaker.isNotEmpty)
                          Expanded(
                            child: AppTextWidget(
                              '${AppStrings.byAuthor} ${content.speaker}',
                              fontSize: context.sp(0.032),
                              fontWeight: FontWeight.w500,
                              color: context.palette.textSecondary,
                            ),
                          ),
                        if (content.category.isNotEmpty)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.wp(0.03),
                              vertical: context.hp(0.006),
                            ),
                            decoration: BoxDecoration(
                              color: context.palette.tint(AppColors.softCream),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: context.palette.border),
                            ),
                            child: AppTextWidget(
                              content.category,
                              fontSize: context.sp(0.026),
                              color: context.palette.textPrimary,
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: context.hp(0.024)),
                    AppTextWidget(
                      content.description,
                      fontSize: context.sp(0.032),
                      color: context.palette.textPrimary,
                      height: 1.6,
                      textAlign: TextAlign.start,
                    ),
                    SizedBox(height: context.hp(0.02)),
                  ],
                ),
              ),
              // PDF download disabled per client request.
              /*
              SizedBox(
                width: double.infinity,
                height: context.hp(0.066),
                child: Obx(
                  () => ElevatedButton.icon(
                    onPressed: controller.isDownloading.value
                        ? null
                        : controller.downloadPdf,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.palette.navyFill,
                      disabledBackgroundColor: context.palette.navyFill,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                      ),
                    ),
                    icon: controller.isDownloading.value
                        ? SizedBox(
                            width: context.wp(0.045),
                            height: context.wp(0.045),
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.white,
                              ),
                            ),
                          )
                        : Icon(
                            Icons.download_rounded,
                            size: context.wp(0.05),
                            color: AppColors.white,
                          ),
                    label: AppTextWidget(
                      controller.isDownloading.value
                          ? AppStrings.preparingPdf
                          : AppStrings.downloadPdf,
                      fontSize: context.sp(0.037),
                      fontWeight: FontWeight.w500,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
              */
            ],
          ),
        ),
      ),
    );
  }
}
