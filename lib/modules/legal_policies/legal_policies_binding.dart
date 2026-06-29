import 'package:gathera/modules/legal_policies/legal_policies_controller.dart';
import 'package:get/get.dart';

class LegalPoliciesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LegalPoliciesController>(LegalPoliciesController.new);
  }
}
