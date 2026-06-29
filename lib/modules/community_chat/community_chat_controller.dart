import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/chat_message.dart';
import 'package:gathera/modules/community_chat/community_chat_model.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';

class CommunityChatController extends GetxController {
  final TextEditingController messageController = TextEditingController();
  final Rxn<CommunityMessageModel> pinnedMessage = Rxn<CommunityMessageModel>();
  final RxList<CommunityMessageModel> messages = <CommunityMessageModel>[].obs;
  final RxBool isLoading = true.obs;

  late final String channelTitle;
  late final String _channelId;
  String _myName = 'You';
  String? _myUid;

  StreamSubscription<List<ChatMessage>>? _sub;

  /// Soft avatar palette cycled per sender.
  static const List<List<Color>> _avatarPalette = <List<Color>>[
    <Color>[Color(0xFFEAF3FF), Color(0xFF5F91D7)],
    <Color>[Color(0xFFFFF0C7), Color(0xFFD6A62E)],
    <Color>[Color(0xFFFFEFF1), Color(0xFFEA8C92)],
    <Color>[Color(0xFFE2F6DE), Color(0xFF59B86B)],
    <Color>[Color(0xFFF3F4FF), Color(0xFF6B73C7)],
  ];

  @override
  void onInit() {
    super.onInit();
    channelTitle = (Get.arguments as String?) ?? AppStrings.generalChannel;
    // Separate men's and women's channels even when titles match.
    final String prefix = CommunityPathService.isMensPath ? 'm' : 'w';
    _channelId = '${prefix}_${_slug(channelTitle)}';
    _myUid = FirestoreService.to.currentUid;
    _bind();
  }

  Future<void> _bind() async {
    _myName = (await FirestoreService.to.fetchCurrentUser())?.name ?? 'You';
    _sub = FirestoreService.to.channelMessages(_channelId).listen((
      List<ChatMessage> data,
    ) {
      messages.assignAll(data.map(_toViewModel).toList());
      isLoading.value = false;
    }, onError: (Object _) => isLoading.value = false);
  }

  CommunityMessageModel _toViewModel(ChatMessage m) {
    final bool isMine = _myUid != null && m.senderId == _myUid;
    final List<Color> palette =
        _avatarPalette[m.senderId.hashCode.abs() % _avatarPalette.length];
    return CommunityMessageModel(
      sender: isMine ? 'You' : m.senderName,
      initials: m.initials,
      body: m.text,
      time: _formatTime(m.createdAt),
      isCurrentUser: isMine,
      avatarBackgroundColor: isMine ? AppColors.dustyRose : palette[0],
      avatarTextColor: isMine ? AppColors.white : palette[1],
      reactions: const <CommunityMessageReactionModel>[],
    );
  }

  Future<void> sendMessage() async {
    final String text = messageController.text.trim();
    if (text.isEmpty) {
      return;
    }
    messageController.clear();
    await FirestoreService.to.sendChannelMessage(
      channelId: _channelId,
      text: text,
      senderName: _myName,
    );
  }

  void togglePinMessage(CommunityMessageModel message) {
    final CommunityMessageModel? current = pinnedMessage.value;
    if (current != null &&
        current.sender == message.sender &&
        current.body == message.body) {
      pinnedMessage.value = null;
    } else {
      pinnedMessage.value = message;
    }
  }

  void clearPin() {
    pinnedMessage.value = null;
  }

  void openGroupDetail() {
    Get.toNamed(AppRoutes.groupDetail, arguments: channelTitle);
  }

  String _slug(String input) {
    return input
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
  }

  String _formatTime(DateTime? dt) {
    if (dt == null) {
      return '';
    }
    final int hour = dt.hour > 12
        ? dt.hour - 12
        : (dt.hour == 0 ? 12 : dt.hour);
    final String minute = dt.minute.toString().padLeft(2, '0');
    final String suffix = dt.hour >= 12 ? AppStrings.pm : AppStrings.am;
    return '$hour:$minute $suffix';
  }

  @override
  void onClose() {
    _sub?.cancel();
    messageController.dispose();
    super.onClose();
  }
}
