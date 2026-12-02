import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/data/storage_service.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  final RxBool isSaving = false.obs;
  final RxBool isLoading = true.obs;

  /// Existing avatar URL from Firestore.
  final RxString photoUrl = ''.obs;

  /// Newly picked local image awaiting upload on save.
  final Rxn<File> pickedImage = Rxn<File>();

  final ImagePicker _picker = ImagePicker();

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
      photoUrl.value = user.photoUrl;
    }
    isLoading.value = false;
  }

  Future<void> pickImage() async {
    try {
      final XFile? picked = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        imageQuality: 80,
      );
      if (picked != null) {
        pickedImage.value = File(picked.path);
      }
    } catch (_) {
      _toast('Could not open the gallery.', error: true);
    }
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
      String? uploadedUrl;
      final File? local = pickedImage.value;
      if (local != null) {
        uploadedUrl = await StorageService.to.uploadAvatar(local);
      }
      await FirestoreService.to.updateCurrentUser(<String, dynamic>{
        'name': name,
        'email': emailController.text.trim(),
        'phone': phoneController.text.trim(),
        if (uploadedUrl != null) 'photoUrl': uploadedUrl,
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
      backgroundColor: error
          ? AppColors.softCoral
          : AppPalette.current.navyFill,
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
