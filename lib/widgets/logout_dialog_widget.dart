import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/services/session_guard_service.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

Future<void> _logout() async {
  // Release the single-device session claim (only if it's still ours) and stop
  // guarding before signing out.
  await SessionGuardService.to.endSession();
  await PurchaseService.to.logoutUser();
  await FirebaseAuth.instance.signOut();
  Get.offAllNamed(AppRoutes.login);
}

class LogoutDialogWidget extends StatelessWidget {
  const LogoutDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: EdgeInsets.symmetric(horizontal: context.wp(0.16)),
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              context.wp(0.04),
              context.hp(0.035),
              context.wp(0.04),
              context.hp(0.025),
            ),
            decoration: BoxDecoration(
              color: context.palette.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Image.asset(
                  AppAssets.logout,
                  width: context.wp(0.16),
                  height: context.wp(0.16),
                  fit: BoxFit.contain,
                ),
                SizedBox(height: context.hp(0.018)),
                AppTextWidget(
                  AppStrings.logout,
                  fontSize: context.sp(0.052),
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: context.hp(0.006)),
                AppTextWidget(
                  AppStrings.logoutQuestion,
                  fontSize: context.sp(0.03),
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: context.hp(0.022)),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _LogoutDialogButton(
                        title: AppStrings.yes,
                        isPrimary: false,
                        onTap: _logout,
                      ),
                    ),
                    SizedBox(width: context.wp(0.035)),
                    Expanded(
                      child: _LogoutDialogButton(
                        title: AppStrings.no,
                        isPrimary: true,
                        onTap: () => Get.back<void>(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            top: context.hp(0.012),
            right: context.wp(0.025),
            child: InkWell(
              onTap: () => Get.back<void>(),
              borderRadius: BorderRadius.circular(20),
              child: Icon(
                Icons.close_rounded,
                size: context.wp(0.05),
                color: context.palette.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LogoutDialogButton extends StatelessWidget {
  final String title;
  final bool isPrimary;
  final VoidCallback onTap;

  const _LogoutDialogButton({
    required this.title,
    required this.isPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    return SizedBox(
      height: context.hp(0.044),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          padding: EdgeInsets.zero,
          backgroundColor: isPrimary ? palette.accent : palette.surface,
          foregroundColor: isPrimary ? palette.onAccent : palette.accent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: palette.accent),
          ),
        ),
        child: AppTextWidget(
          title,
          fontSize: context.sp(0.033),
          fontWeight: FontWeight.w400,
          color: isPrimary ? palette.onAccent : palette.accent,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
