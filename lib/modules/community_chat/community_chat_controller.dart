import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/chat_message.dart';
import 'package:gathera/data/storage_service.dart';
import 'package:gathera/modules/community_chat/community_chat_model.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class CommunityChatController extends GetxController {
  final TextEditingController messageController = TextEditingController();
  final Rxn<CommunityMessageModel> pinnedMessage = Rxn<CommunityMessageModel>();
  final RxList<CommunityMessageModel> messages = <CommunityMessageModel>[].obs;
  final RxBool isLoading = true.obs;

  /// True while a media file (image/voice) is uploading + sending.
  final RxBool isSending = false.obs;

  /// Voice recording state.
  final RxBool isRecording = false.obs;
  final RxInt recordSeconds = 0.obs;

  late final String channelTitle;
  late final String _channelId;
  String _myName = 'You';
  String? _myUid;

  final ImagePicker _picker = ImagePicker();
  final AudioRecorder _recorder = AudioRecorder();
  StreamSubscription<List<ChatMessage>>? _sub;
  Timer? _recordTimer;
  String? _recordPath;
  DateTime? _recordStart;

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
      type: m.type,
      mediaUrl: m.mediaUrl,
      durationMs: m.durationMs,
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

  // --- Image attachment ---------------------------------------------------

  Future<void> attachImage() async {
    if (isSending.value) {
      return;
    }
    try {
      final XFile? picked = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 80,
      );
      if (picked == null) {
        return;
      }
      isSending.value = true;
      final int stamp = DateTime.now().millisecondsSinceEpoch;
      final String url = await StorageService.to.uploadChatMedia(
        channelId: _channelId,
        file: File(picked.path),
        extension: 'jpg',
        stamp: stamp,
        contentType: 'image/jpeg',
      );
      await FirestoreService.to.sendChannelMessage(
        channelId: _channelId,
        senderName: _myName,
        type: 'image',
        mediaUrl: url,
      );
    } catch (_) {
      _toast('Could not send image.');
    } finally {
      if (!isClosed) {
        isSending.value = false;
      }
    }
  }

  // --- Voice notes --------------------------------------------------------

  Future<void> startRecording() async {
    if (isRecording.value || isSending.value) {
      return;
    }
    try {
      if (!await _recorder.hasPermission()) {
        _toast('Microphone permission denied.');
        return;
      }
      final Directory dir = await getTemporaryDirectory();
      final String path =
          '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
      await _recorder.start(const RecordConfig(), path: path);
      _recordPath = path;
      _recordStart = DateTime.now();
      recordSeconds.value = 0;
      isRecording.value = true;
      _recordTimer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => recordSeconds.value++,
      );
    } catch (_) {
      _toast('Could not start recording.');
      await _resetRecording();
    }
  }

  Future<void> stopRecordingAndSend() async {
    if (!isRecording.value) {
      return;
    }
    _recordTimer?.cancel();
    isRecording.value = false;
    final int ms = _recordStart == null
        ? 0
        : DateTime.now().difference(_recordStart!).inMilliseconds;
    String? path;
    try {
      path = await _recorder.stop();
    } catch (_) {
      path = _recordPath;
    }
    recordSeconds.value = 0;
    if (path == null || ms < 700) {
      // Too short to be a real note.
      return;
    }
    try {
      isSending.value = true;
      final String url = await StorageService.to.uploadChatMedia(
        channelId: _channelId,
        file: File(path),
        extension: 'm4a',
        stamp: DateTime.now().millisecondsSinceEpoch,
        contentType: 'audio/mp4',
      );
      await FirestoreService.to.sendChannelMessage(
        channelId: _channelId,
        senderName: _myName,
        type: 'audio',
        mediaUrl: url,
        durationMs: ms,
      );
    } catch (_) {
      _toast('Could not send voice note.');
    } finally {
      if (!isClosed) {
        isSending.value = false;
      }
    }
  }

  Future<void> cancelRecording() async {
    _recordTimer?.cancel();
    await _resetRecording();
  }

  Future<void> _resetRecording() async {
    try {
      if (await _recorder.isRecording()) {
        await _recorder.stop();
      }
    } catch (_) {
      // ignore
    }
    isRecording.value = false;
    recordSeconds.value = 0;
  }

  String get recordTimeLabel {
    final int s = recordSeconds.value;
    final String mm = (s ~/ 60).toString().padLeft(2, '0');
    final String ss = (s % 60).toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  // --- Pin & navigation ---------------------------------------------------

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

  final RxBool isMuted = false.obs;

  void openGroupDetail() {
    Get.toNamed(AppRoutes.groupDetail, arguments: channelTitle);
  }

  void onChatMenu(String value) {
    if (value == AppStrings.communityInfo) {
      openGroupDetail();
    } else if (value == AppStrings.exitGroup) {
      Get.back<void>();
    } else if (value == AppStrings.muteNotifications) {
      isMuted.toggle();
      _toast(
        isMuted.value
            ? AppStrings.notificationsMuted
            : AppStrings.notificationsUnmuted,
      );
    } else if (value == AppStrings.search) {
      _toast('Type a message to search this channel');
    }
  }

  // --- Helpers ------------------------------------------------------------

  void _toast(String message) {
    Get.snackbar(
      'Chat',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.softCoral,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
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
    _recordTimer?.cancel();
    _recorder.dispose();
    messageController.dispose();
    super.onClose();
  }
}
