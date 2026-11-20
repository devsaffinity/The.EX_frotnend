import 'package:flutter/material.dart';
import 'package:gathera/constants/app_palette.dart';

extension Builddd on BuildContext {
  /// Colors for the active theme (light or dark). Falls back to the light
  /// palette if the theme carries no [AppPalette].
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;

  Size get size => MediaQuery.sizeOf(this);

  double get screenHeight => size.height;
  double get screenWidth => size.width;
  double get hPadding => screenWidth * 0.06;
  double get vPadding => screenHeight * 0.02;

  double wp(double value) => screenWidth * value;
  double hp(double value) => screenHeight * value;
  double sp(double value) {
    final double responsiveWidth = screenWidth.clamp(320.0, 430.0).toDouble();
    return responsiveWidth * value;
  }

  EdgeInsets symmetricPadding({
    double horizontal = 0.0,
    double vertical = 0.0,
  }) {
    return EdgeInsets.symmetric(
      horizontal: wp(horizontal),
      vertical: hp(vertical),
    );
  }
}
