import 'package:flutter/material.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';

class AuthTextField extends StatelessWidget {
  final String hintText;
  final IconData prefixIcon;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixTap;
  final ValueChanged<String>? onChanged;
  final Color? fillColor;
  final Color? iconColor;
  final Color? textColor;
  final Color? hintColor;
  final double? height;

  const AuthTextField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
    this.onSuffixTap,
    this.onChanged,
    this.fillColor,
    this.iconColor,
    this.textColor,
    this.hintColor,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final AppPalette palette = context.palette;
    final Color fillColor = this.fillColor ?? palette.surfaceSoft;
    final Color iconColor = this.iconColor ?? palette.textSecondary;
    final Color textColor = this.textColor ?? palette.textPrimary;
    final Color hintColor = this.hintColor ?? palette.textSecondary;
    return SizedBox(
      height: height ?? context.hp(0.058),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        onChanged: onChanged,
        style: TextStyle(
          fontFamily: AppStrings.fontFamily,
          fontSize: context.sp(0.032),
          color: textColor,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: fillColor,
          contentPadding: EdgeInsets.symmetric(horizontal: context.wp(0.035)),
          prefixIcon: Icon(
            prefixIcon,
            size: context.wp(0.045),
            color: iconColor,
          ),
          suffixIcon: suffixIcon == null
              ? null
              : InkWell(
                  onTap: onSuffixTap,
                  child: Icon(
                    suffixIcon,
                    size: context.wp(0.044),
                    color: iconColor,
                  ),
                ),
          hintText: hintText,
          hintStyle: TextStyle(
            fontFamily: AppStrings.fontFamily,
            fontSize: context.sp(0.032),
            color: hintColor,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
