import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/saved_sessions/saved_session_model.dart';
import 'package:gathera/modules/saved_sessions/saved_sessions_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/network_avatar.dart';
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
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final List<SavedSessionModel> items = controller.sessions;
                  if (items.isEmpty) {
                    return const _EmptySaved();
                  }
                  return ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    itemCount: items.length,
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(height: context.hp(0.016));
                    },
                    itemBuilder: (BuildContext context, int index) {
                      return _SavedSessionCard(
                        session: items[index],
                        onUnsave: () => controller.unsave(items[index]),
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

class _EmptySaved extends StatelessWidget {
  const _EmptySaved();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.wp(0.08)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.favorite_border_rounded,
              size: context.wp(0.12),
              color: context.palette.textSecondary,
            ),
            SizedBox(height: context.hp(0.014)),
            AppTextWidget(
              AppStrings.noSavedSessions,
              fontSize: context.sp(0.04),
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.hp(0.008)),
            AppTextWidget(
              AppStrings.noSavedSessionsBody,
              fontSize: context.sp(0.032),
              color: context.palette.textSecondary,
              textAlign: TextAlign.center,
              height: 1.4,
            ),
          ],
        ),
      ),
    );
  }
}

class _SavedPageHeader extends StatelessWidget {
  final String title;

  const _SavedPageHeader({required this.title});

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
  final VoidCallback onUnsave;

  const _SavedSessionCard({required this.session, required this.onUnsave});

  @override
  Widget build(BuildContext context) {
    final String when = <String>[
      session.dayLabel,
      session.time,
    ].where((String e) => e.isNotEmpty).join(' · ');
    return Container(
      padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.014),
      decoration: BoxDecoration(
        color: context.palette.tint(const Color(0xFFFCFAF3)),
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
              Expanded(
                child: AppTextWidget(
                  when,
                  fontSize: context.sp(0.03),
                  fontWeight: FontWeight.w400,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              InkWell(
                onTap: onUnsave,
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    Icons.favorite,
                    size: context.wp(0.05),
                    color: AppColors.dustyRose,
                  ),
                ),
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
              NetworkAvatar(
                imageUrl: session.imageUrl,
                size: context.wp(0.075),
                initials: NetworkAvatar.initialsOf(session.speaker),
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
                    if (session.role.isNotEmpty) ...<Widget>[
                      SizedBox(height: context.hp(0.003)),
                      AppTextWidget(
                        session.role,
                        fontSize: context.sp(0.026),
                        color: context.palette.textSecondary,
                      ),
                    ],
                  ],
                ),
              ),
              if (session.venue.isNotEmpty) ...<Widget>[
                Icon(
                  Icons.location_on_rounded,
                  size: context.wp(0.038),
                  color: context.palette.navy,
                ),
                SizedBox(width: context.wp(0.014)),
                AppTextWidget(
                  session.venue,
                  fontSize: context.sp(0.028),
                  fontWeight: FontWeight.w400,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
