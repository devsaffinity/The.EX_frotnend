import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:gathera/services/session_guard_service.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _goNext();
  }

  /// Completed by the splash once the opening has played out — the end of the
  /// brand video, or of the built-in animation.
  final Completer<void> _opening = Completer<void>();

  /// Called by the splash when the opening finishes.
  void markOpeningComplete() {
    if (!_opening.isCompleted) {
      _opening.complete();
    }
  }

  Future<void> _goNext() async {
    // Wait for the opening rather than a fixed delay, so neither the
    // animation nor a longer brand film gets cut off. The timeout keeps
    // startup safe if a video stalls or fails to report completion.
    await Future.any(<Future<void>>[
      _opening.future,
      Future<void>.delayed(const Duration(seconds: 8)),
    ]);
    if (isClosed) {
      return;
    }
    final User? authUser = FirebaseAuth.instance.currentUser;
    if (authUser == null) {
      Get.offNamed(AppRoutes.login);
      return;
    }
    // Enforce single active session: if another device has taken over, sign out
    // and send the user back to login.
    final bool ownsSession = await SessionGuardService.to.validateOnStartup(
      authUser.uid,
    );
    if (!ownsSession) {
      if (isClosed) {
        return;
      }
      await SessionGuardService.to.forceLogout();
      return;
    }
    // Signed-in already: load the saved community path and route accordingly.
    final AppUser? user = await FirestoreService.to.fetchCurrentUser();
    if (user != null && user.hasCommunityPath) {
      CommunityPathService.selectPath(user.communityPathIndex);
      Get.offNamed(AppRoutes.home);
    } else {
      Get.offNamed(AppRoutes.accessCode);
    }
  }

  void skipSplash() {
    Get.offNamed(AppRoutes.login);
  }
}
