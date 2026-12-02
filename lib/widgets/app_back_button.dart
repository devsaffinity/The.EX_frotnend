import 'package:flutter/material.dart';
import 'package:gathera/extension/extension.dart';
import 'package:get/get.dart';

class AppBackButton extends StatelessWidget {
  final VoidCallback? onTap;

  /// Defaults to the theme's navy (light in dark mode so it stays visible).
  final Color? color;
  final double? size;
  final double? iconSize;
  final double borderWidth;

  const AppBackButton({
    super.key,
    this.onTap,
    this.color,
    this.size,
    this.iconSize,
    this.borderWidth = 1.1,
  });

  @override
  Widget build(BuildContext context) {
    final double resolvedSize = size ?? context.wp(0.095);
    final double resolvedIconSize = iconSize ?? context.wp(0.035);
    final Color color = this.color ?? context.palette.navy;

    return InkWell(
      onTap: onTap ?? () => Get.back<void>(),
      borderRadius: BorderRadius.circular(40),
      child: Container(
        width: resolvedSize,
        height: resolvedSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.palette.surface,
          border: Border.all(color: color, width: borderWidth),
        ),
        child: Center(
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: resolvedIconSize,
            color: color,
          ),
        ),
      ),
    );
  }
}
