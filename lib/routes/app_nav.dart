import 'package:flutter/widgets.dart';
import 'package:gathera/modules/home/home_controller.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:get/get.dart';

class AppNav {
  AppNav._();

  /// The "Home" button of the bottom bar on Schedule, Community, Updates and
  /// Profile.
  ///
  /// Home opens each of those tabs on top of itself, so it is still on the
  /// stack underneath: go back to it. Replacing the whole stack with a new Home
  /// (the old behaviour) built a second Home controller and then closed it
  /// straight away, leaving Home on an empty, dead controller ("Welcome Sarah",
  /// 0 days, no speakers or sessions) until the app was restarted.
  ///
  /// When Home is not on the stack, a fresh one is opened as before.
  static void backToHome() {
    final bool homeIsAlive =
        Get.isRegistered<HomeController>() &&
        !Get.find<HomeController>().isClosed;
    if (!homeIsAlive) {
      Get.offAllNamed(AppRoutes.home);
      return;
    }
    Get.until(
      (Route<dynamic> route) =>
          route.settings.name == AppRoutes.home || route.isFirst,
    );
    Get.find<HomeController>().resetToHomeTab();
  }
}
