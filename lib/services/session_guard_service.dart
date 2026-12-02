import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Enforces a single active session per account ("last login wins").
///
/// On login a device generates a random [sessionId], stores it locally and
/// writes it to `users/{uid}.activeSessionId`. Every device listens to that
/// field; when a newer login overwrites it, the older device is signed out
/// automatically. Validation also runs on cold start and on app resume so a
/// device that was offline/backgrounded during the takeover still gets kicked.
class SessionGuardService extends GetxService with WidgetsBindingObserver {
  static SessionGuardService get to => Get.find<SessionGuardService>();

  final GetStorage _box = GetStorage();
  static const String _kSessionId = 'session_id';
  static const String _kDeviceId = 'device_id';

  StreamSubscription<String>? _sub;
  String? _guardedUid;
  bool _loggingOut = false;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _sub?.cancel();
    super.onClose();
  }

  // ---- Local identifiers -------------------------------------------------

  String get _localSessionId => (_box.read<String>(_kSessionId) ?? '');

  String get _deviceId {
    final String existing = _box.read<String>(_kDeviceId) ?? '';
    if (existing.isNotEmpty) {
      return existing;
    }
    final String id = _randomId();
    _box.write(_kDeviceId, id);
    return id;
  }

  String get _platform {
    if (Platform.isAndroid) {
      return 'Android';
    }
    if (Platform.isIOS) {
      return 'iOS';
    }
    return 'Other';
  }

  String _randomId() {
    final Random r = Random.secure();
    final List<int> bytes = List<int>.generate(18, (_) => r.nextInt(256));
    return base64Url.encode(bytes);
  }

  // ---- Public API --------------------------------------------------------

  /// Called right after a successful login: claims the account for this device
  /// (invalidating any other device) and starts guarding.
  Future<void> claimSession(String uid) async {
    if (uid.isEmpty) {
      return;
    }
    _loggingOut = false;
    final String sessionId = _randomId();
    await _box.write(_kSessionId, sessionId);
    try {
      await FirestoreService.to.writeActiveSession(
        uid,
        sessionId: sessionId,
        deviceId: _deviceId,
        platform: _platform,
      );
    } catch (_) {
      // Offline/permission: keep the local session; the listener + resume
      // check will reconcile once connectivity returns.
    }
    _startListening(uid);
  }

  /// Called on cold start when a Firebase session already exists. Returns true
  /// when this device still owns (or can adopt) the session, false when another
  /// device has taken over (caller should sign out).
  Future<bool> validateOnStartup(String uid) async {
    if (uid.isEmpty) {
      return false;
    }
    _loggingOut = false;
    String remote;
    try {
      remote = await FirestoreService.to.readActiveSession(uid);
    } catch (_) {
      // Can't verify (offline) — don't lock the user out; guard reactively.
      _startListening(uid);
      return true;
    }
    final String local = _localSessionId;

    if (remote.isEmpty) {
      // Unclaimed (e.g. first run after this feature shipped) — adopt it.
      await claimSession(uid);
      return true;
    }
    if (local.isNotEmpty && local == remote) {
      _startListening(uid);
      return true;
    }
    // Someone else owns the session (or this install lost its local id).
    return false;
  }

  /// Normal, user-initiated sign-out: stop guarding and release the claim if it
  /// is still ours (never clobber a newer device's claim).
  Future<void> endSession() async {
    _loggingOut = true;
    await _sub?.cancel();
    _sub = null;
    final String uid =
        _guardedUid ?? FirebaseAuth.instance.currentUser?.uid ?? '';
    final String local = _localSessionId;
    _guardedUid = null;
    await _box.remove(_kSessionId);
    if (uid.isNotEmpty && local.isNotEmpty) {
      await FirestoreService.to.clearActiveSessionIfMine(uid, local);
    }
  }

  // ---- Internals ---------------------------------------------------------

  void _startListening(String uid) {
    if (_guardedUid == uid && _sub != null) {
      return;
    }
    _sub?.cancel();
    _guardedUid = uid;
    _sub = FirestoreService.to
        .activeSessionStream(uid)
        .listen(
          (String remote) {
            // Empty means unset/cleared (our own logout or an admin reset) — ignore
            // to avoid false positives; a real takeover writes a new id.
            if (remote.isEmpty) {
              return;
            }
            if (remote != _localSessionId) {
              forceLogout();
            }
          },
          onError: (_) {
            // Ignore transient listener errors; resume-check will reconcile.
          },
        );
  }

  /// Re-checks ownership when the app returns to the foreground (the snapshot
  /// listener may have been suspended while backgrounded).
  Future<void> _revalidate() async {
    final String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty || _loggingOut) {
      return;
    }
    final String local = _localSessionId;
    if (local.isEmpty) {
      return;
    }
    String remote;
    try {
      remote = await FirestoreService.to.readActiveSession(uid);
    } catch (_) {
      return;
    }
    if (remote.isNotEmpty && remote != local) {
      forceLogout();
    } else if (_sub == null) {
      _startListening(uid);
    }
  }

  Future<void> forceLogout() async {
    if (_loggingOut) {
      return;
    }
    _loggingOut = true;
    await _sub?.cancel();
    _sub = null;
    _guardedUid = null;
    await _box.remove(_kSessionId);
    try {
      await PurchaseService.to.logoutUser();
    } catch (_) {}
    try {
      await FirebaseAuth.instance.signOut();
    } catch (_) {}
    Get.offAllNamed(AppRoutes.login);
    Get.snackbar(
      AppStrings.signedOutTitle,
      AppStrings.signedOutOtherDevice,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppPalette.current.navyFill,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 5),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _revalidate();
    }
  }
}
