import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:get/get.dart';

class EditProfileController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  final RxBool isSaving = false.obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    final AppUser? user = await FirestoreService.to.fetchCurrentUser();
    if (user != null) {
      nameController.text = user.name;
      emailController.text = user.email;
      phoneController.text = user.phone;
    }
    isLoading.value = false;
  }

  Future<void> save() async {
    if (isSaving.value) {
      return;
    }
    final String name = nameController.text.trim();
    if (name.isEmpty) {
      _toast('Name cannot be empty.', error: true);
      return;
    }
    isSaving.value = true;
    try {
      await FirestoreService.to.updateCurrentUser(<String, dynamic>{
        'name': name,
        'email': emailController.text.trim(),
        'phone': phoneController.text.trim(),
      });
      _toast('Profile updated.');
      Get.back<void>();
    } catch (_) {
      _toast('Could not save changes. Please try again.', error: true);
    } finally {
      if (!isClosed) {
        isSaving.value = false;
      }
    }
  }

  void _toast(String message, {bool error = false}) {
    Get.snackbar(
      error ? 'Error' : 'Saved',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: error ? AppColors.softCoral : AppColors.actionNavy,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
