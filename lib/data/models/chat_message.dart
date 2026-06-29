import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_parsers.dart';

/// The kind of content a chat message carries.
enum ChatMessageType { text, image, audio }

/// A single message in a community channel
/// (`communities/{channelId}/messages/{id}`).
class ChatMessage {
  final String id;
  final String senderId;
  final String senderName;
  final String text;
  final ChatMessageType type;
  final String mediaUrl;
  final int durationMs;
  final DateTime? createdAt;

  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.text,
    required this.type,
    required this.mediaUrl,
    required this.durationMs,
    required this.createdAt,
  });

  String get initials {
    if (senderName.trim().isEmpty) {
      return '?';
    }
    return senderName
        .trim()
        .split(RegExp(r'\s+'))
        .take(2)
        .map((String w) => w[0].toUpperCase())
        .join();
  }

  static ChatMessageType _typeFrom(String raw) {
    switch (raw) {
      case 'image':
        return ChatMessageType.image;
      case 'audio':
        return ChatMessageType.audio;
      default:
        return ChatMessageType.text;
    }
  }

  factory ChatMessage.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    return ChatMessage(
      id: snap.id,
      senderId: Parse.str(d, <String>['senderId']),
      senderName: Parse.str(d, <String>['senderName'], fallback: 'Member'),
      text: Parse.str(d, <String>['text']),
      type: _typeFrom(Parse.str(d, <String>['type'], fallback: 'text')),
      mediaUrl: Parse.str(d, <String>['mediaUrl']),
      durationMs: Parse.intOr(d, <String>['durationMs'], 0),
      createdAt: Parse.dateTime(d, <String>['createdAt']),
    );
  }
}
