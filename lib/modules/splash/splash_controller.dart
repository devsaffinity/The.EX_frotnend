import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:gathera/routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _goNext();
  }

  Future<void> _goNext() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    if (isClosed) {
      return;
    }
    if (FirebaseAuth.instance.currentUser != null) {
      Get.offNamed(AppRoutes.home);
    } else {
      Get.offNamed(AppRoutes.login);
    }
  }

  void skipSplash() {
    Get.offNamed(AppRoutes.login);
  }
}
