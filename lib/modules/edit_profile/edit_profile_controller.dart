import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_strings.dart';

class EditProfileController extends GetxController {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController(text: AppStrings.profileFullNameValue);
    emailController = TextEditingController(text: AppStrings.profileEmailValue);
    phoneController = TextEditingController(text: AppStrings.profilePhoneValue);
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
