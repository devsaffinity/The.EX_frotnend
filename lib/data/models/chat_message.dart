import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_parsers.dart';

/// A single message in a community channel
/// (`communities/{channelId}/messages/{id}`).
class ChatMessage {
  final String id;
  final String senderId;
  final String senderName;
  final String text;
  final DateTime? createdAt;

  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.text,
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

  factory ChatMessage.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    return ChatMessage(
      id: snap.id,
      senderId: Parse.str(d, <String>['senderId']),
      senderName: Parse.str(d, <String>['senderName'], fallback: 'Member'),
      text: Parse.str(d, <String>['text']),
      createdAt: Parse.dateTime(d, <String>['createdAt']),
    );
  }
}
