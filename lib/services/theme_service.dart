import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Holds the user's light/dark choice and persists it so it survives app
/// restarts. Requires `GetStorage.init()` to have completed first.
class ThemeService extends GetxService {
  static ThemeService get to => Get.find<ThemeService>();

  static const String _key = 'isDarkMode';

  final GetStorage _box = GetStorage();

  final RxBool isDark = false.obs;

  @override
  void onInit() {
    super.onInit();
    isDark.value = _box.read<bool>(_key) ?? false;
  }

  void setDark(bool value) {
    isDark.value = value;
    _box.write(_key, value);
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}
