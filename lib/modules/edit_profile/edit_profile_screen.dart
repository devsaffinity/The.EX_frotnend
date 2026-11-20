import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/edit_profile/edit_profile_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/network_avatar.dart';
import 'package:get/get.dart';

class EditProfileScreen extends GetView<EditProfileController> {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.055, vertical: 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  InkWell(
                    onTap: Get.back,
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      width: context.wp(0.08),
                      height: context.wp(0.08),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: context.palette.navy),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.backArrow,
                          width: context.wp(0.033),
                          height: context.wp(0.033),
                          colorFilter: ColorFilter.mode(
                            context.palette.navy,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: context.wp(0.03)),
                  AppTextWidget(
                    AppStrings.editProfile,
                    fontSize: context.sp(0.046),
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.04)),
              Center(
                child: GestureDetector(
                  onTap: controller.pickImage,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      Obx(() {
                        final File? local = controller.pickedImage.value;
                        final double size = context.wp(0.23);
                        if (local != null) {
                          return ClipOval(
                            child: Image.file(
                              local,
                              width: size,
                              height: size,
                              fit: BoxFit.cover,
                            ),
                          );
                        }
                        return NetworkAvatar(
                          imageUrl: controller.photoUrl.value,
                          size: size,
                          placeholderIcon: Icons.person,
                          backgroundColor: context.palette.surfaceSoft,
                          textColor: context.palette.textSecondary,
                        );
                      }),
                      Positioned(
                        right: -context.wp(0.0),
                        bottom: context.hp(0.004),
                        child: Container(
                          width: context.wp(0.04),
                          height: context.wp(0.04),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.palette.surface,
                          ),
                          child: Icon(
                            Icons.edit_square,
                            size: context.wp(0.034),
                            color: context.palette.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: context.hp(0.035)),
              _EditField(
                label: AppStrings.fullName,
                controller: controller.nameController,
              ),
              SizedBox(height: context.hp(0.022)),
              _EditField(
                label: AppStrings.email,
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: context.hp(0.022)),
              _EditField(
                label: AppStrings.phoneNumber,
                controller: controller.phoneController,
                keyboardType: TextInputType.phone,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: context.hp(0.064),
                child: Obx(
                  () => ElevatedButton(
                    onPressed: controller.isSaving.value
                        ? null
                        : controller.save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.palette.navyFill,
                      disabledBackgroundColor: context.palette.navyFill,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    child: controller.isSaving.value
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
                            AppStrings.saveChanges,
                            fontSize: context.sp(0.033),
                            fontWeight: FontWeight.w400,
                            color: AppColors.white,
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  const _EditField({
    required this.label,
    required this.controller,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AppTextWidget(
          label,
          fontSize: context.sp(0.034),
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: context.hp(0.009)),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: TextStyle(
            fontFamily: AppStrings.fontFamily,
            fontSize: context.sp(0.028),
            color: context.palette.textPrimary,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: context.palette.surfaceSoft,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: context.wp(0.035),
              vertical: context.hp(0.017),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
