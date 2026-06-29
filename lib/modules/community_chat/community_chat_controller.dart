import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/community_chat/community_chat_model.dart';
import 'package:gathera/routes/app_routes.dart';

class CommunityChatController extends GetxController {
  final TextEditingController messageController = TextEditingController();
  final RxnInt pinnedMessageIndex = RxnInt();

  late final String channelTitle;

  final RxList<CommunityMessageModel> messages = <CommunityMessageModel>[
    CommunityMessageModel(
      sender: AppStrings.johnDoe,
      initials: 'JD',
      body: AppStrings.goodMorningSession,
      time: '8:47 AM',
      isCurrentUser: false,
      badge: AppStrings.ready,
      avatarBackgroundColor: const Color(0xFFEAF3FF),
      avatarTextColor: const Color(0xFF5F91D7),
      reactions: const <CommunityMessageReactionModel>[
        CommunityMessageReactionModel(
          emoji: '❤️',
          count: '7',
          backgroundColor: Color(0xFFFFF0F0),
        ),
        CommunityMessageReactionModel(
          emoji: '🙌',
          count: '5',
          backgroundColor: Color(0xFFFFF7E6),
        ),
        CommunityMessageReactionModel(
          emoji: '💪',
          count: '6',
          backgroundColor: Color(0xFFF3F4FF),
        ),
      ],
    ),
    CommunityMessageModel(
      sender: AppStrings.jamesT,
      initials: 'JT',
      body: AppStrings.yesLastWeek,
      time: '8:47 AM',
      isCurrentUser: false,
      avatarBackgroundColor: const Color(0xFFFFF0C7),
      avatarTextColor: const Color(0xFFD6A62E),
      reactions: const <CommunityMessageReactionModel>[
        CommunityMessageReactionModel(
          emoji: '❤️',
          count: '7',
          backgroundColor: Color(0xFFFFF0F0),
        ),
        CommunityMessageReactionModel(
          emoji: '🙌',
          count: '5',
          backgroundColor: Color(0xFFFFF7E6),
        ),
        CommunityMessageReactionModel(
          emoji: '💪',
          count: '6',
          backgroundColor: Color(0xFFF3F4FF),
        ),
      ],
    ),
    CommunityMessageModel(
      sender: AppStrings.nuhaS,
      initials: 'NS',
      body: AppStrings.joiningCall,
      time: '8:47 AM',
      isCurrentUser: false,
      avatarBackgroundColor: const Color(0xFFFFEFF1),
      avatarTextColor: const Color(0xFFEA8C92),
      reactions: const <CommunityMessageReactionModel>[
        CommunityMessageReactionModel(
          emoji: '❤️',
          count: '7',
          backgroundColor: Color(0xFFFFF0F0),
        ),
        CommunityMessageReactionModel(
          emoji: '🙌',
          count: '5',
          backgroundColor: Color(0xFFFFF7E6),
        ),
        CommunityMessageReactionModel(
          emoji: '💪',
          count: '6',
          backgroundColor: Color(0xFFF3F4FF),
        ),
      ],
    ),
    CommunityMessageModel(
      sender: 'You',
      initials: 'YS',
      body: AppStrings.thereNow,
      time: '8:47 AM',
      isCurrentUser: true,
      avatarBackgroundColor: AppColors.dustyRose,
      avatarTextColor: AppColors.white,
      reactions: const <CommunityMessageReactionModel>[
        CommunityMessageReactionModel(
          emoji: '❤️',
          count: '7',
          backgroundColor: Color(0xFFE98C8C),
        ),
        CommunityMessageReactionModel(
          emoji: '🙌',
          count: '5',
          backgroundColor: Color(0xFFE6A1A1),
        ),
      ],
    ),
    CommunityMessageModel(
      sender: AppStrings.jamesT,
      initials: 'JT',
      body: AppStrings.yesLastWeek,
      time: '8:47 AM',
      isCurrentUser: false,
      avatarBackgroundColor: const Color(0xFFFFF0C7),
      avatarTextColor: const Color(0xFFD6A62E),
      reactions: const <CommunityMessageReactionModel>[
        CommunityMessageReactionModel(
          emoji: '❤️',
          count: '7',
          backgroundColor: Color(0xFFFFF0F0),
        ),
        CommunityMessageReactionModel(
          emoji: '🙌',
          count: '5',
          backgroundColor: Color(0xFFFFF7E6),
        ),
        CommunityMessageReactionModel(
          emoji: '💪',
          count: '6',
          backgroundColor: Color(0xFFF3F4FF),
        ),
      ],
    ),
  ].obs;

  @override
  void onInit() {
    super.onInit();
    channelTitle = (Get.arguments as String?) ?? AppStrings.generalChannel;
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }

  void sendMessage() {
    final String text = messageController.text.trim();
    if (text.isEmpty) {
      return;
    }
    messages.add(
      CommunityMessageModel(
        sender: 'You',
        initials: 'YS',
        body: text,
        time: _formattedTime(),
        isCurrentUser: true,
        avatarBackgroundColor: AppColors.dustyRose,
        avatarTextColor: AppColors.white,
        reactions: const <CommunityMessageReactionModel>[],
      ),
    );
    messageController.clear();
  }

  void togglePinMessage(int index) {
    if (pinnedMessageIndex.value == index) {
      pinnedMessageIndex.value = null;
      return;
    }
    pinnedMessageIndex.value = index;
  }

  String _formattedTime() {
    final DateTime now = DateTime.now();
    final int hour = now.hour > 12 ? now.hour - 12 : (now.hour == 0 ? 12 : now.hour);
    final String minute = now.minute.toString().padLeft(2, '0');
    final String suffix = now.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $suffix';
  }

  CommunityMessageModel? get pinnedMessage {
    final int? index = pinnedMessageIndex.value;
    if (index == null || index < 0 || index >= messages.length) {
      return null;
    }
    return messages[index];
  }

  void openGroupDetail() {
    Get.toNamed(
      AppRoutes.groupDetail,
      arguments: channelTitle,
    );
  }
}
