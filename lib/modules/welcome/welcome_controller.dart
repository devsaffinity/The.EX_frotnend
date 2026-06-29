import 'package:get/get.dart';
import 'package:gathera/routes/app_routes.dart';

class WelcomeController extends GetxController {
  void onEnterAccessCodeTap() {
    Get.toNamed(AppRoutes.accessCode);
  }
}
