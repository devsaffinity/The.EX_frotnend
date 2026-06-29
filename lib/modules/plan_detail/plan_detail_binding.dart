import 'package:get/get.dart';
import 'package:gathera/modules/plan_detail/plan_detail_controller.dart';

class PlanDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PlanDetailController());
  }
}
