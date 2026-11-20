import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/app_user.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/services/session_guard_service.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final RxBool rememberMe = true.obs;
  final RxBool obscurePassword = true.obs;
  final RxBool isLoading = false.obs;

  void toggleRememberMe() {
    rememberMe.toggle();
  }

  void togglePasswordVisibility() {
    obscurePassword.toggle();
  }

  Future<void> onLoginTap() async {
    if (isLoading.value) {
      return;
    }

    final String email = emailController.text.trim();
    final String password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showError('Please enter your email and password.');
      return;
    }
    if (!GetUtils.isEmail(email)) {
      _showError('Please enter a valid email address.');
      return;
    }

    isLoading.value = true;
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      final String? uid = _auth.currentUser?.uid;
      if (uid != null) {
        // Claim this device as the single active session (kicks any other
        // device that was signed in with the same account).
        await SessionGuardService.to.claimSession(uid);
        await PurchaseService.to.loginUser(uid);
      }
      // There is no sign-up in this app, so the branded intro is the only
      // place a member is told what THE.EX and their community are. Show it
      // on every login rather than only the first, seeding the saved path so
      // the brand pages render correctly straight away.
      final AppUser? user = await FirestoreService.to.fetchCurrentUser();
      if (user != null && user.hasCommunityPath) {
        CommunityPathService.selectPath(user.communityPathIndex);
      }
      Get.offAllNamed(AppRoutes.accessCode);
    } on FirebaseAuthException catch (e) {
      _showError(_messageForCode(e.code));
    } catch (_) {
      _showError('Something went wrong. Please try again.');
    } finally {
      if (!isClosed) {
        isLoading.value = false;
      }
    }
  }

  Future<void> onForgotPasswordTap() async {
    final String email = emailController.text.trim();
    if (email.isEmpty || !GetUtils.isEmail(email)) {
      _showError('Enter your email above to reset your password.');
      return;
    }

    try {
      await _auth.sendPasswordResetEmail(email: email);
      Get.snackbar(
        'Email sent',
        'Check your inbox for a password reset link.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppPalette.current.navyFill,
        colorText: AppColors.white,
        margin: const EdgeInsets.all(16),
      );
    } on FirebaseAuthException catch (e) {
      _showError(_messageForCode(e.code));
    } catch (_) {
      _showError('Something went wrong. Please try again.');
    }
  }

  String _messageForCode(String code) {
    switch (code) {
      case 'invalid-email':
        return 'That email address is not valid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'No internet connection. Please try again.';
      default:
        return 'Unable to sign in. Please try again.';
    }
  }

  void _showError(String message) {
    Get.snackbar(
      'Login failed',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.softCoral,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
