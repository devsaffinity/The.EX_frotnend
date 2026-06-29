import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/session_detail/session_detail_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/network_avatar.dart';
import 'package:get/get.dart';

class SessionDetailScreen extends GetView<SessionDetailController> {
  const SessionDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = controller.session;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.018),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  _CircleBackButton(onTap: Get.back),
                  SizedBox(width: context.wp(0.035)),
                  AppTextWidget(
                    AppStrings.sessionDetail,
                    fontSize: context.sp(0.046),
                    fontWeight: FontWeight.w500,
                  ),
                  const Spacer(),
                  const _ShareButton(),
                ],
              ),
              SizedBox(height: context.hp(0.026)),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.only(bottom: context.hp(0.02)),
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.fromLTRB(
                        context.wp(0.045),
                        context.hp(0.016),
                        context.wp(0.045),
                        context.hp(0.02),
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEFBF4),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Stack(
                        children: <Widget>[
                          Positioned(
                            top: -context.wp(0.004),
                            right: context.wp(0.16),
                            child: _CardBubble(size: context.wp(0.072)),
                          ),
                          Positioned(
                            top: -context.wp(0.002),
                            right: -context.wp(0.012),
                            child: _CardBubble(size: context.wp(0.17)),
                          ),
                          Positioned(
                            top: context.wp(0.085),
                            right: context.wp(0.155),
                            child: _CardBubble(size: context.wp(0.046)),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: context.wp(0.03),
                                  vertical: context.hp(0.0065),
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.actionNavy,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    const Icon(
                                      Icons.circle,
                                      size: 7,
                                      color: AppColors.white,
                                    ),
                                    SizedBox(width: context.wp(0.015)),
                                    AppTextWidget(
                                      <String>[session.tag, session.location]
                                              .where((String e) => e.isNotEmpty)
                                              .join(' · ')
                                              .isEmpty
                                          ? AppStrings.sessionDetail
                                          : <String>[
                                                  session.tag,
                                                  session.location,
                                                ]
                                                .where(
                                                  (String e) => e.isNotEmpty,
                                                )
                                                .join(' · '),
                                      fontSize: context.sp(0.0245),
                                      color: AppColors.white,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: context.hp(0.018)),
                              SizedBox(
                                width: context.wp(0.72),
                                child: AppTextWidget(
                                  session.title,
                                  fontSize: context.sp(0.0415),
                                  fontWeight: FontWeight.w500,
                                  height: 1.22,
                                ),
                              ),
                              SizedBox(height: context.hp(0.015)),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Row(
                                    children: <Widget>[
                                      _MetaItem(
                                        icon: Icons.location_on_rounded,
                                        text: session.location,
                                      ),
                                      SizedBox(width: context.wp(0.06)),
                                      _MetaItem(
                                        icon: Icons.calendar_today_rounded,
                                        text: session.day,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: context.hp(0.01)),
                                  _MetaItem(
                                    icon: Icons.access_time_filled_rounded,
                                    text: session.time,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: context.hp(0.024)),
                    AppTextWidget(
                      AppStrings.aboutThisSession,
                      fontSize: context.sp(0.034),
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(height: context.hp(0.012)),
                    AppTextWidget(
                      session.description,
                      fontSize: context.sp(0.03),
                      color: AppColors.textPrimary,
                      height: 1.48,
                    ),
                    SizedBox(height: context.hp(0.018)),
                    AppTextWidget(
                      session.descriptionTwo,
                      fontSize: context.sp(0.03),
                      color: AppColors.textPrimary,
                      height: 1.48,
                    ),
                    SizedBox(height: context.hp(0.028)),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: AppTextWidget(
                            AppStrings.aboutTheSpeaker,
                            fontSize: context.sp(0.034),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        InkWell(
                          onTap: controller.onViewProfileTap,
                          child: AppTextWidget(
                            AppStrings.viewProfile,
                            fontSize: context.sp(0.028),
                            fontWeight: FontWeight.w500,
                            color: AppColors.actionNavy,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.hp(0.012)),
                    InkWell(
                      onTap: controller.onViewProfileTap,
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: <Widget>[
                            NetworkAvatar(
                              imageUrl: session.speakerImage,
                              size: context.wp(0.11),
                              fallbackAsset: AppAssets.speakerOne,
                            ),
                            SizedBox(width: context.wp(0.03)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  AppTextWidget(
                                    session.speakerName,
                                    fontSize: context.sp(0.037),
                                    fontWeight: FontWeight.w500,
                                  ),
                                  SizedBox(height: context.hp(0.004)),
                                  AppTextWidget(
                                    session.speakerRole,
                                    fontSize: context.sp(0.0275),
                                    color: AppColors.textSecondary,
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
              ),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.actionNavy),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 18),
                      ),
                      child: AppTextWidget(
                        AppStrings.addToFavorite,
                        fontSize: context.sp(0.032),
                        fontWeight: FontWeight.w500,
                        color: AppColors.actionNavy,
                      ),
                    ),
                  ),
                  SizedBox(width: context.wp(0.03)),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.actionNavy,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 18),
                      ),
                      child: AppTextWidget(
                        AppStrings.setReminder,
                        fontSize: context.sp(0.032),
                        fontWeight: FontWeight.w500,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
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
        width: context.wp(0.102),
        height: context.wp(0.102),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.white,
          border: Border.all(color: AppColors.primary),
        ),
        child: Center(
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
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  const _ShareButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.wp(0.102),
      height: context.wp(0.102),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.white,
        border: Border.all(color: AppColors.primary),
      ),
      child: Icon(
        Icons.share_outlined,
        size: context.wp(0.048),
        color: AppColors.primary,
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MetaItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: context.wp(0.036), color: AppColors.primary),
        SizedBox(width: context.wp(0.012)),
        AppTextWidget(
          text,
          fontSize: context.sp(0.0285),
          color: AppColors.textPrimary,
        ),
      ],
    );
  }
}

class _CardBubble extends StatelessWidget {
  final double size;

  const _CardBubble({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFFF3E2DB).withOpacity(0.9),
      ),
    );
  }
}
