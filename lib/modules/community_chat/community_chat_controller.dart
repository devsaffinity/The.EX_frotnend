import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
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

  /// Uids this member has blocked; their messages never reach [messages].
  final RxSet<String> blockedUserIds = <String>{}.obs;
  StreamSubscription<AppUser?>? _meSub;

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

  List<ChatMessage> _raw = const <ChatMessage>[];

  Future<void> _bind() async {
    _myName = (await FirestoreService.to.fetchCurrentUser())?.name ?? 'You';
    _meSub = FirestoreService.to.currentUser().listen((AppUser? me) {
      blockedUserIds
        ..clear()
        ..addAll(me?.blockedUserIds ?? const <String>[]);
      _applyFilter();
    });
    _sub = FirestoreService.to.channelMessages(_channelId).listen((
      List<ChatMessage> data,
    ) {
      _raw = data;
      _applyFilter();
      isLoading.value = false;
    }, onError: (Object _) => isLoading.value = false);
  }

  /// Rebuilds the visible list, dropping anything from a blocked member.
  /// Runs on both streams, because either can change independently.
  void _applyFilter() {
    messages.assignAll(
      _raw
          .where((ChatMessage m) => !blockedUserIds.contains(m.senderId))
          .map(_toViewModel)
          .toList(),
    );
  }

  CommunityMessageModel _toViewModel(ChatMessage m) {
    final bool isMine = _myUid != null && m.senderId == _myUid;
    final List<Color> palette =
        _avatarPalette[m.senderId.hashCode.abs() % _avatarPalette.length];
    return CommunityMessageModel(
      messageId: m.id,
      senderId: m.senderId,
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

  /// Terms that are never acceptable in a faith community's channels. Kept
  /// deliberately short and word-boundary matched so ordinary words that
  /// merely contain one of them are not caught.
  static final RegExp _objectionable = RegExp(
    r'\b(fuck\w*|shit\w*|bitch\w*|cunt\w*|whore|slut|faggot|nigger|retard\w*)\b',
    caseSensitive: false,
  );

  bool _isObjectionable(String text) => _objectionable.hasMatch(text);

  Future<void> sendMessage() async {
    final String text = messageController.text.trim();
    if (text.isEmpty) {
      return;
    }
    if (_isObjectionable(text)) {
      _toast(AppStrings.messageBlockedByFilter, isError: true);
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

  /// Long-pressing a message opens this. Pin is available on anything; report
  /// and block only make sense on someone else's message.
  void openMessageActions(CommunityMessageModel message) {
    final bool isMine = message.isCurrentUser;
    Get.bottomSheet<void>(
      SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: AppPalette.current.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.push_pin_outlined),
                title: Text(
                  pinnedMessage.value?.messageId == message.messageId
                      ? AppStrings.unpinMessage
                      : AppStrings.pinMessage,
                ),
                onTap: () {
                  Get.back<void>();
                  togglePinMessage(message);
                },
              ),
              if (!isMine) ...<Widget>[
                ListTile(
                  leading: const Icon(Icons.flag_outlined),
                  title: const Text(AppStrings.reportMessage),
                  onTap: () {
                    Get.back<void>();
                    _confirmReport(message);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.block, color: AppColors.softCoral),
                  title: const Text(
                    AppStrings.blockMember,
                    style: TextStyle(color: AppColors.softCoral),
                  ),
                  onTap: () {
                    Get.back<void>();
                    _confirmBlock(message);
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _confirmReport(CommunityMessageModel message) {
    final TextEditingController reason = TextEditingController();
    Get.dialog<void>(
      AlertDialog(
        backgroundColor: AppPalette.current.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(AppStrings.reportTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              AppStrings.reportBody,
              style: TextStyle(
                color: AppPalette.current.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: reason,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: AppStrings.reportReasonHint,
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Get.back<void>(),
            child: Text(
              AppStrings.cancel,
              style: TextStyle(color: AppPalette.current.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              Get.back<void>();
              await FirestoreService.to.reportMessage(
                channelId: _channelId,
                messageId: message.messageId,
                reportedUid: message.senderId,
                reportedName: message.sender,
                body: message.body,
                reason: reason.text.trim(),
              );
              _toast(AppStrings.reportThanks, isError: false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppPalette.current.navyFill,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: const Text(
              AppStrings.reportSubmit,
              style: TextStyle(color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmBlock(CommunityMessageModel message) {
    Get.dialog<void>(
      AlertDialog(
        backgroundColor: AppPalette.current.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(AppStrings.blockTitle),
        content: Text(
          AppStrings.blockBody,
          style: TextStyle(
            color: AppPalette.current.textSecondary,
            height: 1.4,
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Get.back<void>(),
            child: Text(
              AppStrings.cancel,
              style: TextStyle(color: AppPalette.current.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              Get.back<void>();
              await FirestoreService.to.blockUser(message.senderId);
              _toast(AppStrings.blockedDone, isError: false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.softCoral,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: const Text(
              AppStrings.blockConfirm,
              style: TextStyle(color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }

  void togglePinMessage(CommunityMessageModel message) {
    final CommunityMessageModel? current = pinnedMessage.value;
    if (current != null && current.messageId == message.messageId) {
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

  void _toast(String message, {bool isError = true}) {
    Get.snackbar(
      channelTitle,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isError ? AppColors.softCoral : AppColors.actionNavy,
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
    _meSub?.cancel();
    _recordTimer?.cancel();
    _recorder.dispose();
    messageController.dispose();
    super.onClose();
  }
}
