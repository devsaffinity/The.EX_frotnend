import 'package:get/get.dart';
import 'package:gathera/routes/app_routes.dart';

class HomeDemoController extends GetxController {
  void openNewUserHome() {
    Get.toNamed(
      AppRoutes.home,
      arguments: <String, dynamic>{'isNewUser': true},
    );
  }

  void openExistingUserHome() {
    Get.toNamed(
      AppRoutes.home,
      arguments: <String, dynamic>{'isNewUser': false},
    );
  }
}
