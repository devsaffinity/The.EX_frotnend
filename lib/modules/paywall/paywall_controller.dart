import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class PaywallController extends GetxController {
  final RxBool isLoading = true.obs;
  final RxBool isPurchasing = false.obs;
  final RxList<Package> packages = <Package>[].obs;
  final Rxn<Package> selected = Rxn<Package>();

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    isLoading.value = true;
    final List<Package> list = await PurchaseService.to.fetchPackages();
    packages.assignAll(list);
    if (list.isNotEmpty) {
      selected.value = list.first;
    }
    isLoading.value = false;
  }

  void select(Package package) => selected.value = package;

  String priceOf(Package package) => package.storeProduct.priceString;

  String titleOf(Package package) {
    final String title = package.storeProduct.title;
    // Store titles often include the app name in parentheses — trim it.
    final int paren = title.indexOf('(');
    final String cleaned = paren > 0 ? title.substring(0, paren).trim() : title;
    return cleaned.isEmpty ? _fallbackTitle(package) : cleaned;
  }

  String subtitleOf(Package package) {
    final String desc = package.storeProduct.description;
    return desc.isEmpty ? _fallbackTitle(package) : desc;
  }

  String _fallbackTitle(Package package) {
    switch (package.packageType) {
      case PackageType.monthly:
        return 'Monthly';
      case PackageType.annual:
        return 'Yearly';
      case PackageType.weekly:
        return 'Weekly';
      case PackageType.threeMonth:
        return 'Quarterly';
      case PackageType.sixMonth:
        return '6 Months';
      case PackageType.lifetime:
        return 'Lifetime';
      default:
        return 'Premium';
    }
  }

  Future<void> subscribe() async {
    final Package? package = selected.value;
    if (package == null || isPurchasing.value) {
      return;
    }
    isPurchasing.value = true;
    try {
      final bool unlocked = await PurchaseService.to.purchase(package);
      if (unlocked) {
        _toast(AppStrings.contentUnlocked);
        Get.offNamed(AppRoutes.contentList);
      }
    } on PurchaseException catch (e) {
      _toast(e.message, error: true);
    } finally {
      if (!isClosed) {
        isPurchasing.value = false;
      }
    }
  }

  Future<void> restore() async {
    if (isPurchasing.value) {
      return;
    }
    isPurchasing.value = true;
    final bool unlocked = await PurchaseService.to.restore();
    if (!isClosed) {
      isPurchasing.value = false;
    }
    if (unlocked) {
      _toast(AppStrings.purchasesRestored);
      Get.offNamed(AppRoutes.contentList);
    } else {
      _toast(AppStrings.noActiveSubscription, error: true);
    }
  }

  void _toast(String message, {bool error = false}) {
    Get.snackbar(
      AppStrings.contentLibrary,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: error
          ? AppColors.softCoral
          : AppPalette.current.navyFill,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
  }
}
