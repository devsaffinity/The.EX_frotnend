import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/splash/splash_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

/// The opening. Plays the brand film at [AppAssets.introVideo] when that file
/// has been added, and otherwise runs a built-in animated logo reveal, so the
/// client's video becomes a drop-in with no code change.
class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.theExCream,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: controller.skipSplash,
        child: const _Opening(),
      ),
    );
  }
}

class _Opening extends StatefulWidget {
  const _Opening();

  @override
  State<_Opening> createState() => _OpeningState();
}

class _OpeningState extends State<_Opening> {
  VideoPlayerController? _video;
  // Null while we are still checking whether a video was bundled.
  bool? _hasVideo;

  @override
  void initState() {
    super.initState();
    _loadVideo();
  }

  Future<void> _loadVideo() async {
    try {
      // rootBundle throws when the asset is absent, which is the signal that
      // no brand film has been supplied yet.
      await rootBundle.load(AppAssets.introVideo);
      final VideoPlayerController c = VideoPlayerController.asset(
        AppAssets.introVideo,
      );
      await c.initialize();
      await c.setVolume(0);
      c.addListener(() {
        final VideoPlayerValue v = c.value;
        if (v.isInitialized && !v.isPlaying && v.position >= v.duration) {
          Get.find<SplashController>().markOpeningComplete();
        }
      });
      await c.play();
      if (!mounted) {
        await c.dispose();
        return;
      }
      setState(() {
        _video = c;
        _hasVideo = true;
      });
    } catch (_) {
      if (mounted) {
        setState(() => _hasVideo = false);
      }
    }
  }

  @override
  void dispose() {
    _video?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final VideoPlayerController? video = _video;
    if (_hasVideo == true && video != null) {
      return SizedBox.expand(
        child: FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: video.value.size.width,
            height: video.value.size.height,
            child: VideoPlayer(video),
          ),
        ),
      );
    }
    // Hold the plain ground until we know, so the animation never starts and
    // then gets replaced by the video a frame later.
    if (_hasVideo == null) {
      return const SizedBox.expand();
    }
    return const _AnimatedLogoIntro();
  }
}

/// Built-in opening: the mark settles in, a gold sheen passes over it, then
/// the tagline rises. Uses the real brand assets so it reads as THE.EX rather
/// than a generic loading screen.
class _AnimatedLogoIntro extends StatefulWidget {
  const _AnimatedLogoIntro();

  @override
  State<_AnimatedLogoIntro> createState() => _AnimatedLogoIntroState();
}

class _AnimatedLogoIntroState extends State<_AnimatedLogoIntro>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 2200),
        )
        ..forward().whenComplete(
          () => Get.find<SplashController>().markOpeningComplete(),
        );

  late final Animation<double> _logoFade = CurvedAnimation(
    parent: _c,
    curve: const Interval(0.00, 0.35, curve: Curves.easeOut),
  );
  late final Animation<double> _logoScale = Tween<double>(begin: 0.88, end: 1.0)
      .animate(
        CurvedAnimation(
          parent: _c,
          curve: const Interval(0.00, 0.45, curve: Curves.easeOutCubic),
        ),
      );
  late final Animation<double> _sheen = CurvedAnimation(
    parent: _c,
    curve: const Interval(0.32, 0.72, curve: Curves.easeInOut),
  );
  late final Animation<double> _taglineFade = CurvedAnimation(
    parent: _c,
    curve: const Interval(0.50, 0.80, curve: Curves.easeOut),
  );
  late final Animation<double> _taglineRise = Tween<double>(begin: 14, end: 0)
      .animate(
        CurvedAnimation(
          parent: _c,
          curve: const Interval(0.50, 0.80, curve: Curves.easeOutCubic),
        ),
      );
  late final Animation<double> _sparkleFade = CurvedAnimation(
    parent: _c,
    curve: const Interval(0.55, 1.00, curve: Curves.easeOut),
  );

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double logoWidth = context.wp(0.46).clamp(150.0, 205.0).toDouble();
    return AnimatedBuilder(
      animation: _c,
      builder: (BuildContext context, _) {
        return Stack(
          children: <Widget>[
            Opacity(
              opacity: _sparkleFade.value,
              child: const Stack(
                children: <Widget>[
                  _Sparkle(topFactor: 0.36, leftFactor: 0.29, size: 0.022),
                  _Sparkle(
                    topFactor: 0.48,
                    leftFactor: 0.2,
                    size: 0.028,
                    rotate: -0.4,
                  ),
                  _Sparkle(topFactor: 0.47, rightFactor: 0.2, size: 0.032),
                  _Sparkle(
                    topFactor: 0.62,
                    leftFactor: 0.56,
                    size: 0.022,
                    rotate: 0.35,
                  ),
                ],
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Opacity(
                    opacity: _logoFade.value,
                    child: Transform.scale(
                      scale: _logoScale.value,
                      child: _Sheen(
                        progress: _sheen.value,
                        child: Image.asset(
                          AppAssets.theExLogo,
                          width: logoWidth,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.hp(0.022)),
                  Opacity(
                    opacity: _taglineFade.value,
                    child: Transform.translate(
                      offset: Offset(0, _taglineRise.value),
                      child: AppTextWidget(
                        AppStrings.theExTagline,
                        fontSize: context.sp(0.026),
                        fontWeight: FontWeight.w600,
                        color: AppColors.theExNavy,
                        textAlign: TextAlign.center,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Sweeps a soft gold highlight across [child] as [progress] runs 0 → 1.
class _Sheen extends StatelessWidget {
  final double progress;
  final Widget child;

  const _Sheen({required this.progress, required this.child});

  @override
  Widget build(BuildContext context) {
    if (progress <= 0 || progress >= 1) {
      return child;
    }
    // Slide a narrow band from off-left to off-right.
    final double centre = -1.0 + progress * 3.0;
    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: (Rect bounds) {
        return LinearGradient(
          begin: Alignment(centre - 0.6, -1),
          end: Alignment(centre + 0.6, 1),
          colors: <Color>[
            Colors.transparent,
            AppColors.subscriptionGold.withValues(alpha: 0.55),
            Colors.transparent,
          ],
          stops: const <double>[0.35, 0.5, 0.65],
        ).createShader(bounds);
      },
      child: child,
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
