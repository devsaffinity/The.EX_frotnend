import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/data/models/chat_message.dart';

class CommunityMessageReactionModel {
  final String emoji;
  final String count;
  final Color backgroundColor;

  const CommunityMessageReactionModel({
    required this.emoji,
    required this.count,
    required this.backgroundColor,
  });
}

class CommunityMessageModel {
  /// Firestore document id, and the uid of whoever sent it. Both are needed to
  /// report or block from the message itself.
  final String messageId;
  final String senderId;
  final String sender;
  final String initials;
  final String body;
  final String time;
  final bool isCurrentUser;
  final String? badge;
  final ChatMessageType type;
  final String mediaUrl;
  final int durationMs;
  final Color? _avatarBackgroundColor;
  final Color? _avatarTextColor;
  final List<CommunityMessageReactionModel>? _reactions;

  Color get avatarBackgroundColor {
    final Color? color = _avatarBackgroundColor;
    if (color != null) {
      return color;
    }
    return isCurrentUser ? AppColors.dustyRose : const Color(0xFFEAF3FF);
  }

  Color get avatarTextColor {
    final Color? color = _avatarTextColor;
    if (color != null) {
      return color;
    }
    return isCurrentUser ? AppColors.white : const Color(0xFF5F91D7);
  }

  List<CommunityMessageReactionModel> get reactions =>
      _reactions ?? const <CommunityMessageReactionModel>[];

  const CommunityMessageModel({
    this.messageId = '',
    this.senderId = '',
    required this.sender,
    required this.initials,
    required this.body,
    required this.time,
    required this.isCurrentUser,
    this.type = ChatMessageType.text,
    this.mediaUrl = '',
    this.durationMs = 0,
    Color? avatarBackgroundColor,
    Color? avatarTextColor,
    List<CommunityMessageReactionModel>? reactions,
    this.badge,
  }) : _avatarBackgroundColor = avatarBackgroundColor,
       _avatarTextColor = avatarTextColor,
       _reactions = reactions;
}
