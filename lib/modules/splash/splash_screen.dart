import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/splash/splash_controller.dart';
import 'package:get/get.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5D8),
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: controller.skipSplash,
          child: Stack(
            children: <Widget>[
              const _Sparkle(topFactor: 0.36, leftFactor: 0.29, size: 0.022),
              const _Sparkle(topFactor: 0.48, leftFactor: 0.2, size: 0.028, rotate: -0.4),
              const _Sparkle(topFactor: 0.47, rightFactor: 0.2, size: 0.032),
              const _Sparkle(topFactor: 0.62, leftFactor: 0.56, size: 0.022, rotate: 0.35),
              Center(
                child: Padding(
                  padding: context.symmetricPadding(horizontal: 0.16),
                  child: Image.asset(
                    AppAssets.theExLogo,
                    width: context.wp(0.46).clamp(150.0, 205.0).toDouble(),
                    fit: BoxFit.contain,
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

class _Sparkle extends StatelessWidget {
  final double? topFactor;
  final double? leftFactor;
  final double? rightFactor;
  final double size;
  final double rotate;

  const _Sparkle({
    this.topFactor,
    this.leftFactor,
    this.rightFactor,
    required this.size,
    this.rotate = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: topFactor == null ? null : context.screenHeight * topFactor!,
      left: leftFactor == null ? null : context.screenWidth * leftFactor!,
      right: rightFactor == null ? null : context.screenWidth * rightFactor!,
      child: Transform.rotate(
        angle: rotate + (math.pi / 4),
        child: Icon(
          Icons.add,
          size: context.wp(size),
          color: const Color(0xFFF0A2A5),
        ),
      ),
    );
  }
}
