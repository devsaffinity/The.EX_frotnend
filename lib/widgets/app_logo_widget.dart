import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';

class AppLogoWidget extends StatelessWidget {
  final double logoSize;
  final double fontSize;
  final double spacing;
  final Color textColor;
  final FontWeight fontWeight;
  final String? logoPath;

  const AppLogoWidget({
    super.key,
    this.logoSize = 50,
    this.fontSize = 28,
    this.spacing = 12,
    this.textColor = AppColors.textPrimary,
    this.fontWeight = FontWeight.w600,
    this.logoPath,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Image.asset(
          logoPath ?? AppAssets.logo,
          width: logoSize,
          height: logoSize,
          fit: BoxFit.contain,
        ),
        SizedBox(width: spacing),
        Text(
          AppStrings.appName,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: textColor,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}
