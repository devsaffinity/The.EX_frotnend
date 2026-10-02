import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gathera/data/firestore_parsers.dart';

/// A document from the `users` collection. The document id is the Firebase
/// Auth UID of the signed-in user.
class AppUser {
  final String uid;
  final String applicantId;
  final String name;
  final String email;
  final String phone;
  final String gender;
  final String role;
  final String status;
  final String selectedEventId;
  final String selectedEventName;
  final String accessCode;
  final String appDownloadLink;
  final String photoUrl;

  /// The community path the user chose after their first login:
  /// 0 = GAL.EX (women's), 1 = MAN.EX (men's), -1 = not chosen yet.
  final int communityPathIndex;
  final DateTime? invitedAt;

  /// Uids this user has blocked. Their messages are hidden from every
  /// community channel this user opens.
  final List<String> blockedUserIds;

  const AppUser({
    required this.uid,
    required this.applicantId,
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    required this.role,
    required this.status,
    required this.selectedEventId,
    required this.selectedEventName,
    required this.accessCode,
    required this.appDownloadLink,
    required this.photoUrl,
    required this.communityPathIndex,
    required this.invitedAt,
    this.blockedUserIds = const <String>[],
  });

  /// Whether the user has already chosen a community path.
  bool get hasCommunityPath =>
      communityPathIndex == 0 || communityPathIndex == 1;

  /// Initials for an avatar placeholder, derived from [name].
  String get initials {
    if (name.trim().isEmpty) {
      return 'U';
    }
    return name
        .trim()
        .split(RegExp(r'\s+'))
        .take(2)
        .map((String w) => w[0].toUpperCase())
        .join();
  }

  factory AppUser.fromSnap(DocumentSnapshot<Map<String, dynamic>> snap) {
    final Map<String, dynamic> d = snap.data() ?? <String, dynamic>{};
    return AppUser(
      uid: Parse.str(d, <String>['uid'], fallback: snap.id),
      applicantId: Parse.str(d, <String>['applicantId']),
      name: Parse.str(d, <String>['name', 'Name', 'fullName']),
      email: Parse.str(d, <String>['email', 'Email']),
      phone: Parse.str(d, <String>['phone', 'Phone']),
      gender: Parse.str(d, <String>['gender', 'Gender']),
      role: Parse.str(d, <String>['role'], fallback: 'user'),
      status: Parse.str(d, <String>['status']),
      selectedEventId: Parse.str(d, <String>['selectedEventId']),
      selectedEventName: Parse.str(d, <String>['selectedEventName']),
      accessCode: Parse.str(d, <String>['accessCode']),
      appDownloadLink: Parse.str(d, <String>['appDownloadLink']),
      photoUrl: Parse.str(d, <String>['photoUrl', 'avatar', 'photoURL']),
      communityPathIndex:
          Parse.intOr(d, <String>['communityPathIndex'], -1),
      invitedAt: Parse.dateTime(d, <String>['invitedAt']),
      blockedUserIds: (d['blockedUserIds'] as List<dynamic>? ?? <dynamic>[])
          .map((dynamic e) => e.toString())
          .where((String e) => e.isNotEmpty)
          .toList(growable: false),
    );
  }
}
