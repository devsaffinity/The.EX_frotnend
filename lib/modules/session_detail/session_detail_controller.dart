import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/modules/session_detail/session_detail_model.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class SessionDetailController extends GetxController {
  late final SessionDetailModel session;

  final RxBool isFavorite = false.obs;
  StreamSubscription<bool>? _favSub;

  @override
  void onInit() {
    super.onInit();
    session = Get.arguments as SessionDetailModel;
    if (session.sessionId.isNotEmpty) {
      _favSub = FirestoreService.to
          .isFavorite(session.sessionId)
          .listen((bool v) => isFavorite.value = v);
    }
  }

  void onViewProfileTap() {
    Get.toNamed(
      AppRoutes.speakerProfile,
      arguments: <String, dynamic>{
        'id': session.speakerId,
        'name': session.speakerName,
        'role': session.speakerRole,
        'imageUrl': session.speakerImage,
      },
    );
  }

  Future<void> toggleFavorite() async {
    if (session.sessionId.isEmpty) {
      _toast('This session can\'t be favorited.', error: true);
      return;
    }
    final bool nowFav = await FirestoreService.to.toggleFavorite(
      sessionId: session.sessionId,
      data: <String, dynamic>{
        'title': session.title,
        'location': session.location,
        'day': session.day,
        'time': session.time,
        'speaker': session.speakerName,
      },
    );
    _toast(nowFav ? 'Added to favorites.' : 'Removed from favorites.');
  }

  Future<void> saveReminder(DateTime when) async {
    if (session.sessionId.isEmpty) {
      _toast('This session can\'t be reminded.', error: true);
      return;
    }
    await FirestoreService.to.setReminder(
      sessionId: session.sessionId,
      title: session.title,
      when: when,
      location: session.location,
    );
    _toast('Reminder set for ${_formatWhen(when)}.');
  }

  Future<void> share() async {
    final StringBuffer buffer = StringBuffer()..writeln(session.title);
    final String meta = <String>[
      session.day,
      session.time,
      session.location,
    ].where((String e) => e.isNotEmpty).join(' · ');
    if (meta.isNotEmpty) {
      buffer.writeln(meta);
    }
    if (session.speakerName.isNotEmpty) {
      buffer.writeln('Speaker: ${session.speakerName}');
    }
    if (session.description.isNotEmpty) {
      buffer
        ..writeln()
        ..writeln(session.description);
    }
    await SharePlus.instance.share(ShareParams(text: buffer.toString().trim()));
  }

  String _formatWhen(DateTime dt) {
    final String mm = dt.minute.toString().padLeft(2, '0');
    final int h12 = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final String suffix = dt.hour >= 12 ? 'PM' : 'AM';
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-'
        '${dt.day.toString().padLeft(2, '0')} $h12:$mm $suffix';
  }

  void _toast(String message, {bool error = false}) {
    Get.snackbar(
      error ? 'Error' : 'Reminder',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: error
          ? AppColors.softCoral
          : AppPalette.current.navyFill,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  void onClose() {
    _favSub?.cancel();
    super.onClose();
  }
}
