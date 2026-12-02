import 'package:flutter/material.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';

class AppTextWidget extends StatelessWidget {
  final String text;
  final double fontSize;

  /// Defaults to the theme's primary text color.
  final Color? color;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final double? height;
  final int? maxLines;
  final TextOverflow? overflow;
  final double? letterSpacing;
  final TextDecoration? decoration;

  const AppTextWidget(
    this.text, {
    super.key,
    this.fontSize = 14,
    this.color,
    this.fontWeight = FontWeight.w400,
    this.textAlign = TextAlign.start,
    this.height,
    this.maxLines,
    this.overflow,
    this.letterSpacing,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double adaptiveScale = (screenWidth / 390.0)
        .clamp(1.0, 1.08)
        .toDouble();

    final Color color = this.color ?? context.palette.textPrimary;

    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        fontFamily: AppStrings.fontFamily,
        fontSize: fontSize * adaptiveScale,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
        decoration: decoration,
        decorationColor: color,
      ),
    );
  }
}
