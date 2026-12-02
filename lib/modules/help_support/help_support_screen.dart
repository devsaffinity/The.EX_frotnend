import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/help_support/help_support_controller.dart';
import 'package:gathera/modules/help_support/help_support_model.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpSupportScreen extends GetView<HelpSupportController> {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.018),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const _HelpSupportHeader(),
                SizedBox(height: context.hp(0.04)),
                AppTextWidget(
                  AppStrings.quickHelp,
                  fontSize: context.sp(0.047),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: context.hp(0.018)),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.quickHelpItems.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: context.wp(0.025),
                    mainAxisSpacing: context.hp(0.016),
                    childAspectRatio: 1.42,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    return _QuickHelpCard(
                      item: controller.quickHelpItems[index],
                    );
                  },
                ),
                SizedBox(height: context.hp(0.034)),
                AppTextWidget(
                  AppStrings.contactUs,
                  fontSize: context.sp(0.047),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: context.hp(0.014)),
                ...controller.contactItems.map(
                  (HelpSupportItemModel item) =>
                      _ContactSupportTile(item: item),
                ),
                SizedBox(height: context.hp(0.02)),
                const _ReportIssueCard(),
                SizedBox(height: context.hp(0.03)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HelpSupportHeader extends StatelessWidget {
  const _HelpSupportHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const AppBackButton(),
        SizedBox(width: context.wp(0.04)),
        AppTextWidget(
          AppStrings.helpSupport,
          fontSize: context.sp(0.052),
          fontWeight: FontWeight.w400,
          color: context.palette.textPrimary,
        ),
      ],
    );
  }
}

class _QuickHelpCard extends StatelessWidget {
  final HelpSupportItemModel item;

  const _QuickHelpCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.symmetricPadding(horizontal: 0.030, vertical: 0.014),
      decoration: BoxDecoration(
        color: context.palette.tint(Color(0xFFFCFAF3)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Container(
            width: context.wp(0.09),
            height: context.wp(0.09),
            decoration: BoxDecoration(
              color: context.palette.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: SvgPicture.asset(
                item.iconPath,
                width: context.wp(0.043),
                height: context.wp(0.043),
                colorFilter: ColorFilter.mode(
                  context.palette.textPrimary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          SizedBox(height: context.hp(0.016)),
          AppTextWidget(
            item.title,
            fontSize: context.sp(0.034),
            fontWeight: FontWeight.w400,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: context.hp(0.003)),
          AppTextWidget(
            item.subtitle,
            fontSize: context.sp(0.029),
            fontWeight: FontWeight.w400,
            color: context.palette.textPrimary,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ContactSupportTile extends StatelessWidget {
  final HelpSupportItemModel item;

  const _ContactSupportTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final String? link = item.link;
    return InkWell(
      onTap: link == null ? null : () => launchUrl(Uri.parse(link)),
      child: Container(
        height: context.hp(0.09),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: context.palette.divider)),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: context.wp(0.09),
              height: context.wp(0.09),
              decoration: BoxDecoration(
                color: context.palette.navyFill,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Center(
                child: SvgPicture.asset(
                  item.iconPath,
                  width: context.wp(0.052),
                  height: context.wp(0.052),
                  colorFilter: const ColorFilter.mode(
                    AppColors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
            SizedBox(width: context.wp(0.032)),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  AppTextWidget(
                    item.title,
                    fontSize: context.sp(0.040),
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: context.hp(0.003)),
                  AppTextWidget(
                    item.subtitle,
                    fontSize: context.sp(0.034),
                    color: context.palette.textPrimary,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: context.wp(0.06),
              color: context.palette.navy,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportIssueCard extends StatelessWidget {
  const _ReportIssueCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.symmetricPadding(horizontal: 0.034, vertical: 0.018),
      decoration: BoxDecoration(
        color: context.palette.tint(Color(0xFFFFF4F4)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: context.wp(0.078),
            height: context.wp(0.078),
            decoration: BoxDecoration(
              color: context.palette.surface,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Center(
              child: SvgPicture.asset(
                AppAssets.outlinePlan,
                width: context.wp(0.047),
                height: context.wp(0.047),
                colorFilter: const ColorFilter.mode(
                  AppColors.softCoral,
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
                  AppStrings.reportIssue,
                  fontSize: context.sp(0.041),
                  fontWeight: FontWeight.w600,
                  color: AppColors.softCoral,
                ),
                SizedBox(height: context.hp(0.003)),
                AppTextWidget(
                  AppStrings.reportIssueSubtitle,
                  fontSize: context.sp(0.032),
                  color: AppColors.softCoral,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            size: context.wp(0.06),
            color: AppColors.softCoral,
          ),
        ],
      ),
    );
  }
}
