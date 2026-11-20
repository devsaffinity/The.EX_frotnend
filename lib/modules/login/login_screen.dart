import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/login/login_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/auth_text_field.dart';
import 'package:get/get.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: context.symmetricPadding(horizontal: 0.055, vertical: 0.02),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  context.screenHeight -
                  MediaQuery.of(context).padding.vertical -
                  context.hp(0.04),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(height: context.hp(0.02)),
                Center(
                  child: AppTextWidget(
                    AppStrings.vantage,
                    fontSize: context.sp(0.056),
                    fontWeight: FontWeight.w700,
                    color: context.palette.navy,
                    letterSpacing: 1.5,
                  ),
                ),
                SizedBox(height: context.hp(0.08)),
                AppTextWidget(
                  AppStrings.authWelcome,
                  fontSize: context.sp(0.061),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: context.hp(0.008)),
                AppTextWidget(
                  AppStrings.authSubtitle,
                  fontSize: context.sp(0.033),
                  fontWeight: FontWeight.w400,
                  color: context.palette.textSecondary,
                ),
                SizedBox(height: context.hp(0.05)),
                AuthTextField(
                  hintText: AppStrings.emailPhoneNumber,
                  prefixIcon: Icons.person_outline_rounded,
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: context.hp(0.015)),
                Obx(
                  () => AuthTextField(
                    hintText: AppStrings.password,
                    prefixIcon: Icons.lock_outline_rounded,
                    controller: controller.passwordController,
                    obscureText: controller.obscurePassword.value,
                    suffixIcon: controller.obscurePassword.value
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    onSuffixTap: controller.togglePasswordVisibility,
                  ),
                ),
                SizedBox(height: context.hp(0.018)),
                Row(
                  children: <Widget>[
                    Obx(
                      () => InkWell(
                        onTap: controller.toggleRememberMe,
                        borderRadius: BorderRadius.circular(4),
                        child: Container(
                          width: context.wp(0.045),
                          height: context.wp(0.045),
                          decoration: BoxDecoration(
                            color: controller.rememberMe.value
                                ? context.palette.navyFill
                                : context.palette.surface,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: context.palette.navy),
                          ),
                          child: controller.rememberMe.value
                              ? Icon(
                                  Icons.check_rounded,
                                  size: context.wp(0.032),
                                  color: AppColors.white,
                                )
                              : null,
                        ),
                      ),
                    ),
                    SizedBox(width: context.wp(0.022)),
                    AppTextWidget(
                      AppStrings.rememberMe,
                      fontSize: context.sp(0.031),
                      color: context.palette.textPrimary,
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: controller.onForgotPasswordTap,
                      child: AppTextWidget(
                        AppStrings.forgotPassword,
                        fontSize: context.sp(0.031),
                        fontWeight: FontWeight.w500,
                        color: context.palette.navy,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.hp(0.035)),
                SizedBox(
                  width: double.infinity,
                  height: context.hp(0.066),
                  child: Obx(
                    () => ElevatedButton(
                      onPressed: controller.isLoading.value
                          ? null
                          : controller.onLoginTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.palette.navyFill,
                        disabledBackgroundColor: context.palette.navyFill,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(32),
                        ),
                      ),
                      child: controller.isLoading.value
                          ? SizedBox(
                              width: context.wp(0.05),
                              height: context.wp(0.05),
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColors.white,
                                ),
                              ),
                            )
                          : AppTextWidget(
                              AppStrings.login,
                              fontSize: context.sp(0.037),
                              fontWeight: FontWeight.w400,
                              color: AppColors.white,
                              textAlign: TextAlign.center,
                            ),
                    ),
                  ),
                ),
                SizedBox(height: context.hp(0.01)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
