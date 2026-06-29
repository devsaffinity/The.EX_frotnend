import 'package:get/get.dart';
import 'package:gathera/modules/updates/updates_model.dart';

class UpdateDetailController extends GetxController {
  late final UpdatesItemModel updateItem;

  @override
  void onInit() {
    super.onInit();
    updateItem = Get.arguments as UpdatesItemModel;
  }
}
