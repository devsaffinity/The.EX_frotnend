import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/modules/help_support/help_support_binding.dart';
import 'package:gathera/modules/help_support/help_support_screen.dart';
import 'package:gathera/modules/edit_profile/edit_profile_binding.dart';
import 'package:gathera/modules/edit_profile/edit_profile_screen.dart';
import 'package:gathera/modules/legal_policies/legal_policies_binding.dart';
import 'package:gathera/modules/legal_policies/legal_policies_screen.dart';
// My Tickets module disabled — not reachable from navigation.
// import 'package:gathera/modules/my_tickets/my_tickets_binding.dart';
// import 'package:gathera/modules/my_tickets/my_tickets_screen.dart';
import 'package:gathera/modules/notification_settings/notification_settings_binding.dart';
import 'package:gathera/modules/notification_settings/notification_settings_screen.dart';
import 'package:gathera/modules/profile/profile_model.dart';
// Booked Hotels (saved_hotels) module disabled — not reachable from navigation.
// import 'package:gathera/modules/saved_hotels/saved_hotels_binding.dart';
// import 'package:gathera/modules/saved_hotels/saved_hotels_screen.dart';
import 'package:gathera/modules/saved_sessions/saved_sessions_binding.dart';
import 'package:gathera/modules/saved_sessions/saved_sessions_screen.dart';
import 'package:gathera/modules/subscription/subscription_binding.dart';
import 'package:gathera/modules/subscription/subscription_screen.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/services/session_guard_service.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/logout_dialog_widget.dart';
import 'package:gathera/routes/app_nav.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileController extends GetxController {
  final RxInt currentNavIndex = 4.obs;

  final Rxn<AppUser> user = Rxn<AppUser>();
  StreamSubscription<AppUser?>? _userSub;

  @override
  void onInit() {
    super.onInit();
    _userSub = FirestoreService.to.currentUser().listen(user.call);
  }

  /// Display name, falling back to the seeded placeholder.
  String get displayName {
    final String name = user.value?.name ?? '';
    return name.trim().isEmpty ? AppStrings.profileName : name;
  }

  /// Sub-line under the name: the user's event/cohort, else their email.
  String get displaySubtitle {
    final AppUser? u = user.value;
    if (u == null) {
      return AppStrings.profileEmail;
    }
    if (u.selectedEventName.isNotEmpty) {
      return u.selectedEventName;
    }
    return u.email.isNotEmpty ? u.email : AppStrings.profileEmail;
  }

  String get initials => user.value?.initials ?? 'U';

  String get photoUrl => user.value?.photoUrl ?? '';

  @override
  void onClose() {
    _userSub?.cancel();
    deletePasswordController.dispose();
    super.onClose();
  }

  final List<ProfileOptionModel> options = const <ProfileOptionModel>[
    // My Tickets option hidden — module not reachable.
    // ProfileOptionModel(
    //   title: AppStrings.myTickets,
    //   iconPath: AppAssets.profileTicketIcon,
    // ),
    ProfileOptionModel(
      title: AppStrings.subscription,
      iconPath: AppAssets.profileSubscription,
    ),
    ProfileOptionModel(
      title: AppStrings.cancelSubscription,
      iconPath: AppAssets.profileSubscription,
    ),
    ProfileOptionModel(
      title: AppStrings.bookedSessions,
      iconPath: AppAssets.profileBookedSession,
    ),
    ProfileOptionModel(
      title: AppStrings.savedContent,
      iconPath: AppAssets.solarLibrary,
    ),
    // Booked Hotels option hidden — module not reachable.
    // ProfileOptionModel(
    //   title: AppStrings.bookedHotels,
    //   iconPath: AppAssets.profileBookedHotels,
    // ),
    ProfileOptionModel(
      title: AppStrings.notificationsSetting,
      iconPath: AppAssets.profileNoti,
    ),
    ProfileOptionModel(
      title: AppStrings.privacyPolicy,
      iconPath: AppAssets.profilePolicy,
    ),
    ProfileOptionModel(
      title: AppStrings.helpSupport,
      iconPath: AppAssets.profileHelpAndSupport,
    ),
    ProfileOptionModel(
      title: AppStrings.deleteAccount,
      iconPath: AppAssets.profileDeleteAccount,
    ),
  ];

  void onNavTap(int index) {
    currentNavIndex.value = index;
    if (index == 0) {
      AppNav.backToHome();
    } else if (index == 1) {
      Get.offNamed(AppRoutes.eventSchedule);
    } else if (index == 2) {
      Get.offNamed(AppRoutes.community);
    } else if (index == 3) {
      Get.offNamed(AppRoutes.updatesPage);
    }
  }

  void openEditProfile() {
    Get.to(() => const EditProfileScreen(), binding: EditProfileBinding());
  }

  void openLegalPolicies() {
    Get.to(() => const LegalPoliciesScreen(), binding: LegalPoliciesBinding());
  }

  void openNotificationSettings() {
    Get.to(
      () => const NotificationSettingsScreen(),
      binding: NotificationSettingsBinding(),
    );
  }

  void openSavedSessions() {
    Get.to(() => const SavedSessionsScreen(), binding: SavedSessionsBinding());
  }

  void openSavedContent() {
    // Saved content is part of the paid Content Library. Subscription is only
    // offered via the Content Library card on Home, so non-subscribers get a
    // hint here rather than a paywall.
    if (PurchaseService.to.isPremium.value) {
      Get.toNamed(AppRoutes.savedContent);
    } else {
      Get.toNamed(AppRoutes.subscriptionPlansPage);
    }
  }

  Future<void> openCancelSubscription() async {
    if (!PurchaseService.to.isPremium.value) {
      Get.snackbar(
        AppStrings.cancelSubscription,
        AppStrings.noActiveSubscription2,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppPalette.current.navyFill,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    Get.dialog<void>(
      Builder(
        builder: (BuildContext context) => AlertDialog(
          backgroundColor: context.palette.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: AppTextWidget(
            AppStrings.cancelSubscriptionTitle,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          content: AppTextWidget(
            AppStrings.cancelSubscriptionBody,
            fontSize: 14,
            color: context.palette.textSecondary,
            height: 1.4,
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Get.back<void>(),
              child: AppTextWidget(
                AppStrings.cancel,
                fontSize: 14,
                color: context.palette.textSecondary,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Get.back<void>();
                _openManagement();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.palette.accent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: AppTextWidget(
                AppStrings.manageInStore,
                fontSize: 14,
                color: context.palette.onAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openManagement() async {
    final String? url = await PurchaseService.to.managementUrl();
    final Uri uri = Uri.parse(
      url ?? 'https://play.google.com/store/account/subscriptions',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar(
        AppStrings.cancelSubscription,
        AppStrings.couldNotOpenStore,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.softCoral,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  // Booked Hotels navigation disabled — module not reachable.
  // void openSavedHotels() {
  //   Get.to(
  //     () => const SavedHotelsScreen(),
  //     binding: SavedHotelsBinding(),
  //   );
  // }

  // My Tickets navigation disabled — module not reachable.
  // void openMyTickets() {
  //   Get.to(
  //     () => const MyTicketsScreen(),
  //     binding: MyTicketsBinding(),
  //   );
  // }

  void openSubscription() {
    Get.to(() => const SubscriptionScreen(), binding: SubscriptionBinding());
  }

  void openHelpSupport() {
    Get.to(() => const HelpSupportScreen(), binding: HelpSupportBinding());
  }

  final RxBool isDeleting = false.obs;
  final TextEditingController deletePasswordController =
      TextEditingController();

  /// Account deletion, reachable in-app as the App Store requires. Firebase
  /// only allows `User.delete()` shortly after a sign-in, so the dialog takes
  /// the password and re-authenticates first rather than failing on a stale
  /// session.
  void openDeleteAccount() {
    deletePasswordController.clear();
    Get.dialog<void>(
      Builder(
        builder: (BuildContext context) => AlertDialog(
          backgroundColor: context.palette.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: AppTextWidget(
            AppStrings.deleteAccountTitle,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              AppTextWidget(
                AppStrings.deleteAccountBody,
                fontSize: 14,
                color: context.palette.textSecondary,
                height: 1.4,
              ),
              const SizedBox(height: 16),
              AppTextWidget(
                AppStrings.deleteAccountConfirmPassword,
                fontSize: 13,
                color: context.palette.textSecondary,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: deletePasswordController,
                obscureText: true,
                style: TextStyle(color: context.palette.textPrimary),
                decoration: InputDecoration(
                  hintText: AppStrings.deleteAccountPasswordHint,
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Get.back<void>(),
              child: AppTextWidget(
                AppStrings.cancel,
                fontSize: 14,
                color: context.palette.textSecondary,
              ),
            ),
            Obx(
              () => ElevatedButton(
                onPressed: isDeleting.value ? null : _deleteAccount,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.softCoral,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: const AppTextWidget(
                  AppStrings.deleteAccountConfirm,
                  fontSize: 14,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
      barrierDismissible: false,
    );
  }

  Future<void> _deleteAccount() async {
    final User? current = FirebaseAuth.instance.currentUser;
    final String? email = current?.email;
    if (current == null || email == null) {
      return;
    }
    isDeleting.value = true;
    try {
      await current.reauthenticateWithCredential(
        EmailAuthProvider.credential(
          email: email,
          password: deletePasswordController.text,
        ),
      );
      // Release the device claim and the purchase identity before the account
      // is gone, otherwise both are left pointing at a deleted uid.
      await SessionGuardService.to.endSession();
      await PurchaseService.to.logoutUser();
      await FirestoreService.to.deleteCurrentUserDoc();
      await current.delete();

      Get.back<void>();
      Get.offAllNamed(AppRoutes.login);
      Get.snackbar(
        AppStrings.deleteAccount,
        AppStrings.deleteAccountDone,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppPalette.current.navyFill,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
    } on FirebaseAuthException catch (e) {
      _showDeleteError(
        e.code == 'wrong-password' || e.code == 'invalid-credential'
            ? AppStrings.deleteAccountWrongPassword
            : AppStrings.deleteAccountFailed,
      );
    } catch (_) {
      _showDeleteError(AppStrings.deleteAccountFailed);
    } finally {
      if (!isClosed) {
        isDeleting.value = false;
      }
    }
  }

  void _showDeleteError(String message) {
    Get.snackbar(
      AppStrings.deleteAccount,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.softCoral,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  void showLogoutDialog() {
    Get.dialog<void>(const LogoutDialogWidget(), barrierDismissible: true);
  }
}
