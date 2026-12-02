import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/community_chat/community_chat_controller.dart';
import 'package:gathera/modules/community_chat/community_chat_model.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/community_message_bubble.dart';
import 'package:get/get.dart';

class CommunityChatScreen extends GetView<CommunityChatController> {
  const CommunityChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  _CircleBackButton(onTap: Get.back),
                  SizedBox(width: context.wp(0.03)),
                  Expanded(
                    child: InkWell(
                      onTap: controller.openGroupDetail,
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: context.hp(0.004),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            AppTextWidget(
                              controller.channelTitle,
                              fontSize: context.sp(0.046),
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: context.hp(0.002)),
                            AppTextWidget(
                              AppStrings.communityOnline,
                              fontSize: context.sp(0.027),
                              color: context.palette.textSecondary,
                            ),
                          ],
                        ),
                      ),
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
                    onSelected: controller.onChatMenu,
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                            value: AppStrings.communityInfo,
                            child: AppTextWidget(
                              AppStrings.communityInfo,
                              fontSize: context.sp(0.031),
                              color: context.palette.textPrimary,
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.search,
                            child: AppTextWidget(
                              AppStrings.search,
                              fontSize: context.sp(0.031),
                              color: context.palette.textPrimary,
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.muteNotifications,
                            child: AppTextWidget(
                              AppStrings.muteNotifications,
                              fontSize: context.sp(0.031),
                              color: context.palette.textPrimary,
                            ),
                          ),
                          PopupMenuItem<String>(
                            value: AppStrings.exitGroup,
                            child: AppTextWidget(
                              AppStrings.exitGroup,
                              fontSize: context.sp(0.031),
                              color: context.palette.textPrimary,
                            ),
                          ),
                        ],
                    child: _MenuCircleButton(size: context.wp(0.1)),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.02)),
              Obx(() {
                final CommunityMessageModel? pinned =
                    controller.pinnedMessage.value;
                if (pinned == null) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: EdgeInsets.only(bottom: context.hp(0.014)),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: context.wp(0.032),
                      vertical: context.hp(0.012),
                    ),
                    decoration: BoxDecoration(
                      color: context.palette.tint(Color(0xFFFCEAEA)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: <Widget>[
                        Icon(
                          Icons.push_pin_rounded,
                          size: context.wp(0.034),
                          color: const Color(0xFFE38B8B),
                        ),
                        SizedBox(width: context.wp(0.018)),
                        Expanded(
                          child: AppTextWidget(
                            '${pinned.sender}: ${pinned.body}',
                            fontSize: context.sp(0.025),
                            color: context.palette.textPrimary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: context.wp(0.018)),
                        InkWell(
                          onTap: controller.clearPin,
                          child: Icon(
                            Icons.close_rounded,
                            size: context.wp(0.04),
                            color: context.palette.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              Row(
                children: <Widget>[
                  Expanded(child: Divider(color: context.palette.border)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: context.wp(0.03)),
                    child: AppTextWidget(
                      AppStrings.today,
                      fontSize: context.sp(0.027),
                      color: context.palette.textSecondary,
                    ),
                  ),
                  Expanded(child: Divider(color: context.palette.border)),
                ],
              ),
              SizedBox(height: context.hp(0.016)),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: context.palette.navy,
                      ),
                    );
                  }
                  if (controller.messages.isEmpty) {
                    return Center(
                      child: AppTextWidget(
                        AppStrings.noMessagesYet,
                        fontSize: context.sp(0.03),
                        color: context.palette.textSecondary,
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: controller.messages.length,
                    itemBuilder: (BuildContext context, int index) {
                      final CommunityMessageModel message =
                          controller.messages[index];
                      return CommunityMessageBubble(
                        sender: message.sender,
                        initials: message.initials,
                        body: message.body,
                        time: message.time,
                        isCurrentUser: message.isCurrentUser,
                        badge: message.badge,
                        type: message.type,
                        mediaUrl: message.mediaUrl,
                        durationMs: message.durationMs,
                        avatarBackgroundColor: message.avatarBackgroundColor,
                        avatarTextColor: message.avatarTextColor,
                        reactions: message.reactions,
                        onLongPress: () =>
                            controller.openMessageActions(message),
                      );
                    },
                  );
                }),
              ),
              SizedBox(height: context.hp(0.012)),
              Obx(() {
                if (controller.isRecording.value) {
                  return _RecordingBar(
                    label: controller.recordTimeLabel,
                    onCancel: controller.cancelRecording,
                    onSend: controller.stopRecordingAndSend,
                  );
                }
                return Row(
                  children: <Widget>[
                    InkWell(
                      onTap: controller.isSending.value
                          ? null
                          : controller.attachImage,
                      borderRadius: BorderRadius.circular(40),
                      child: _ActionCircleButton(
                        icon: Icons.add_rounded,
                        size: context.wp(0.102),
                      ),
                    ),
                    SizedBox(width: context.wp(0.022)),
                    Expanded(
                      child: Container(
                        height: context.hp(0.062),
                        padding: EdgeInsets.symmetric(
                          horizontal: context.wp(0.04),
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: context.palette.navy.withValues(alpha: 0.5),
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: TextField(
                            controller: controller.messageController,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: AppStrings.messageHint,
                              isCollapsed: true,
                            ),
                            style: TextStyle(
                              fontSize: context.sp(0.03),
                              color: context.palette.textPrimary,
                              fontFamily: AppStrings.fontFamily,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: context.wp(0.022)),
                    InkWell(
                      onTap: controller.isSending.value
                          ? null
                          : controller.startRecording,
                      borderRadius: BorderRadius.circular(40),
                      child: _ActionCircleButton(
                        icon: Icons.mic_none_rounded,
                        size: context.wp(0.102),
                      ),
                    ),
                    SizedBox(width: context.wp(0.022)),
                    InkWell(
                      onTap: controller.isSending.value
                          ? null
                          : controller.sendMessage,
                      borderRadius: BorderRadius.circular(40),
                      child: Container(
                        width: context.wp(0.102),
                        height: context.wp(0.102),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.palette.navyFill,
                        ),
                        child: controller.isSending.value
                            ? Padding(
                                padding: EdgeInsets.all(context.wp(0.028)),
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppColors.white,
                                  ),
                                ),
                              )
                            : Icon(
                                Icons.send_rounded,
                                size: context.wp(0.046),
                                color: AppColors.white,
                              ),
                      ),
                    ),
                  ],
                );
              }),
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
          border: Border.all(color: context.palette.navy),
        ),
        child: Center(
          child: SvgPicture.asset(
            AppAssets.backArrow,
            width: context.wp(0.038),
            height: context.wp(0.038),
            colorFilter: ColorFilter.mode(
              context.palette.navy,
              BlendMode.srcIn,
            ),
          ),
        ),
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
        border: Border.all(color: context.palette.navy),
      ),
      child: Icon(
        Icons.menu_rounded,
        size: size * 0.52,
        color: context.palette.navy,
      ),
    );
  }
}

class _RecordingBar extends StatelessWidget {
  final String label;
  final VoidCallback onCancel;
  final VoidCallback onSend;

  const _RecordingBar({
    required this.label,
    required this.onCancel,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        InkWell(
          onTap: onCancel,
          borderRadius: BorderRadius.circular(40),
          child: Container(
            width: context.wp(0.102),
            height: context.wp(0.102),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.palette.surface,
              border: Border.all(color: AppColors.softCoral),
            ),
            child: Icon(
              Icons.delete_outline_rounded,
              size: context.wp(0.05),
              color: AppColors.softCoral,
            ),
          ),
        ),
        SizedBox(width: context.wp(0.022)),
        Expanded(
          child: Container(
            height: context.hp(0.062),
            padding: EdgeInsets.symmetric(horizontal: context.wp(0.04)),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: context.palette.navy.withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: context.wp(0.025),
                  height: context.wp(0.025),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.softCoral,
                  ),
                ),
                SizedBox(width: context.wp(0.025)),
                AppTextWidget(
                  '${AppStrings.recording}  $label',
                  fontSize: context.sp(0.03),
                  color: context.palette.textPrimary,
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: context.wp(0.022)),
        InkWell(
          onTap: onSend,
          borderRadius: BorderRadius.circular(40),
          child: Container(
            width: context.wp(0.102),
            height: context.wp(0.102),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.palette.navyFill,
            ),
            child: Icon(
              Icons.send_rounded,
              size: context.wp(0.046),
              color: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionCircleButton extends StatelessWidget {
  final IconData icon;
  final double size;

  const _ActionCircleButton({required this.icon, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.palette.surface,
        border: Border.all(color: context.palette.navy.withValues(alpha: 0.6)),
      ),
      child: Icon(icon, size: size * 0.5, color: context.palette.navy),
    );
  }
}
