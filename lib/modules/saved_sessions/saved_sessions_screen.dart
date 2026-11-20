import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/saved_sessions/saved_session_model.dart';
import 'package:gathera/modules/saved_sessions/saved_sessions_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class SavedSessionsScreen extends GetView<SavedSessionsController> {
  const SavedSessionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.055, vertical: 0.018),
          child: Column(
            children: <Widget>[
              const _SavedPageHeader(title: AppStrings.savedSessions),
              SizedBox(height: context.hp(0.026)),
              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: controller.sessions.length,
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(height: context.hp(0.016));
                  },
                  itemBuilder: (BuildContext context, int index) {
                    return _SavedSessionCard(session: controller.sessions[index]);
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

class _SavedPageHeader extends StatelessWidget {
  final String title;

  const _SavedPageHeader({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const AppBackButton(size: 40),
        SizedBox(width: context.wp(0.04)),
        AppTextWidget(
          title,
          fontSize: context.sp(0.047),
          fontWeight: FontWeight.w600,
          color: context.palette.textPrimary,
        ),
      ],
    );
  }
}

class _SavedSessionCard extends StatelessWidget {
  final SavedSessionModel session;

  const _SavedSessionCard({
    required this.session,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.014),
      decoration: BoxDecoration(
        color: context.palette.tint(Color(0xFFFCFAF3)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                Icons.watch_later_rounded,
                size: context.wp(0.041),
                color: context.palette.navy,
              ),
              SizedBox(width: context.wp(0.018)),
              AppTextWidget(
                '10:00 AM',
                fontSize: context.sp(0.03),
                fontWeight: FontWeight.w400,
              ),
              const Spacer(),
              Icon(
                session.isFavorite ? Icons.favorite : Icons.favorite_border_rounded,
                size: context.wp(0.044),
                color: AppColors.dustyRose,
              ),
            ],
          ),
          SizedBox(height: context.hp(0.014)),
          AppTextWidget(
            session.title,
            fontSize: context.sp(0.039),
            fontWeight: FontWeight.w500,
            color: context.palette.textPrimary,
          ),
          SizedBox(height: context.hp(0.013)),
          Row(
            children: <Widget>[
              ClipOval(
                child: Image.asset(
                  session.imagePath,
                  width: context.wp(0.075),
                  height: context.wp(0.075),
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: context.wp(0.026)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    AppTextWidget(
                      session.speaker,
                      fontSize: context.sp(0.03),
                      fontWeight: FontWeight.w400,
                    ),
                    SizedBox(height: context.hp(0.003)),
                    AppTextWidget(
                      session.role,
                      fontSize: context.sp(0.026),
                      color: context.palette.textPrimary,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.location_on_rounded,
                size: context.wp(0.038),
                color: context.palette.navy,
              ),
              SizedBox(width: context.wp(0.014)),
              AppTextWidget(
                'Main Hall',
                fontSize: context.sp(0.028),
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
