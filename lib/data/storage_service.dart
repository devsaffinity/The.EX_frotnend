import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

/// Uploads files (avatars, chat media) to Firebase Storage and returns their
/// public download URLs.
class StorageService extends GetxService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  static StorageService get to => Get.find<StorageService>();

  String get _uid => _auth.currentUser?.uid ?? 'anonymous';

  /// Uploads a profile avatar and returns its download URL.
  Future<String> uploadAvatar(File file) async {
    final Reference ref = _storage.ref('avatars/$_uid.jpg');
    await ref.putFile(file, SettableMetadata(contentType: 'image/jpeg'));
    return ref.getDownloadURL();
  }

  /// Uploads a chat attachment under the channel folder and returns its URL.
  /// [stamp] should be a unique value (e.g. `DateTime.now().millisecondsSinceEpoch`).
  Future<String> uploadChatMedia({
    required String channelId,
    required File file,
    required String extension,
    required int stamp,
    String contentType = 'application/octet-stream',
  }) async {
    final Reference ref = _storage.ref(
      'chat/$channelId/${_uid}_$stamp.$extension',
    );
    await ref.putFile(file, SettableMetadata(contentType: contentType));
    return ref.getDownloadURL();
  }
}
