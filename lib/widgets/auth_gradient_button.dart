import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class AuthGradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final double? height;
  final double? fontSize;
  final FontWeight fontWeight;
  final BorderRadius? borderRadius;
  final Gradient gradient;
  final Color textColor;
  final Widget? leading;
  final Widget? trailing;

  const AuthGradientButton({
    super.key,
    required this.text,
    required this.onTap,
    this.height,
    this.fontSize,
    this.fontWeight = FontWeight.w500,
    this.borderRadius,
    this.gradient = AppColors.authButtonGradient,
    this.textColor = AppColors.white,
    this.leading,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius ?? BorderRadius.circular(30),
        child: Ink(
          width: double.infinity,
          height: height ?? context.hp(0.058),
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: borderRadius ?? BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (leading != null) ...<Widget>[
                leading!,
                SizedBox(width: context.wp(0.02)),
              ],
              AppTextWidget(
                text,
                fontSize: fontSize ?? context.sp(0.037),
                fontWeight: fontWeight,
                color: textColor,
                textAlign: TextAlign.center,
              ),
              if (trailing != null) ...<Widget>[
                SizedBox(width: context.wp(0.02)),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
