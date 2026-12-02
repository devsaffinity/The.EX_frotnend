import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SubscriptionController extends GetxController {
  final RxBool isLoading = true.obs;
  final Rxn<SubscriptionStatus> status = Rxn<SubscriptionStatus>();

  @override
  void onInit() {
    super.onInit();
    load();
    // Keep the screen in sync if the entitlement changes while it's open
    // (e.g. a purchase completes on another screen).
    ever<bool>(PurchaseService.to.isPremium, (_) => load());
  }

  Future<void> load() async {
    isLoading.value = true;
    status.value = await PurchaseService.to.subscriptionStatus();
    isLoading.value = false;
  }

  bool get hasSubscription => status.value?.isActive == true;

  /// Human date for the plan's renewal/expiry, e.g. "April 14, 2026".
  String get expiryDateLabel {
    final DateTime? date = status.value?.expirationDate;
    if (date == null) {
      return '';
    }
    const List<String> months = <String>[
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  /// Label above the date: renews vs. cancels-on vs. lifetime.
  String get expiryLeadLabel {
    final SubscriptionStatus? s = status.value;
    if (s == null || s.isLifetime) {
      return AppStrings.lifetimeAccessLabel;
    }
    return s.willRenew ? AppStrings.renewsOn : AppStrings.expiresOn;
  }

  String get statusChipLabel {
    final SubscriptionStatus? s = status.value;
    if (s == null) {
      return '';
    }
    if (s.isTrial) {
      return AppStrings.trialLabel;
    }
    if (!s.isLifetime && !s.willRenew) {
      return AppStrings.cancelledLabel;
    }
    return AppStrings.activeLabel;
  }

  void onViewPlansTap() {
    Get.toNamed(AppRoutes.subscriptionPlansPage);
  }

  /// Opens the store's subscription-management page (cancel / change payment).
  Future<void> onManageTap() async {
    final String? url = await PurchaseService.to.managementUrl();
    if (url == null || url.isEmpty) {
      Get.snackbar(
        AppStrings.subscription,
        AppStrings.manageUnavailable,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppPalette.current.navyFill,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar(
        AppStrings.subscription,
        AppStrings.couldNotOpenStore,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.softCoral,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
    }
  }
}
