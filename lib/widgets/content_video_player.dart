import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

/// Plays the video attached to a content item, streamed from [url]: play /
/// pause, a scrubbable progress bar, elapsed / total time and full screen.
class ContentVideoPlayer extends StatefulWidget {
  final String url;

  const ContentVideoPlayer({super.key, required this.url});

  /// `3879` seconds -> `1:04:39`, `65` -> `1:05`.
  static String formatDuration(Duration d) {
    final int h = d.inHours;
    final String mm = d.inMinutes
        .remainder(60)
        .toString()
        .padLeft(h > 0 ? 2 : 1, '0');
    final String ss = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return h > 0 ? '$h:$mm:$ss' : '$mm:$ss';
  }

  @override
  State<ContentVideoPlayer> createState() => _ContentVideoPlayerState();
}

class _ContentVideoPlayerState extends State<ContentVideoPlayer> {
  VideoPlayerController? _controller;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    final VideoPlayerController? old = _controller;
    _controller = null;
    await old?.dispose();
    if (!mounted) {
      return;
    }
    setState(() => _failed = false);
    final VideoPlayerController controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.url),
    );
    _controller = controller;
    try {
      await controller.initialize();
      if (mounted) {
        setState(() {});
      }
    } catch (_) {
      if (mounted) {
        setState(() => _failed = true);
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _togglePlay(VideoPlayerController c) {
    c.value.isPlaying ? c.pause() : c.play();
  }

  Future<void> _openFullScreen(VideoPlayerController c) async {
    await SystemChrome.setPreferredOrientations(<DeviceOrientation>[
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    if (!mounted) {
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (BuildContext context) => _FullScreenVideo(controller: c),
      ),
    );
    await SystemChrome.setPreferredOrientations(<DeviceOrientation>[]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  @override
  Widget build(BuildContext context) {
    if (_failed) {
      return _MediaError(
        message: AppStrings.videoLoadFailed,
        url: widget.url,
        onRetry: _start,
      );
    }
    final VideoPlayerController? c = _controller;
    if (c == null || !c.value.isInitialized) {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: const ColoredBox(
            color: Colors.black,
            child: Center(
              child: SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      );
    }
    return Column(
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: AspectRatio(
            aspectRatio: c.value.aspectRatio,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                const ColoredBox(color: Colors.black),
                VideoPlayer(c),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _togglePlay(c),
                ),
                ValueListenableBuilder<VideoPlayerValue>(
                  valueListenable: c,
                  builder: (BuildContext context, VideoPlayerValue v, _) {
                    if (v.isBuffering) {
                      return const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      );
                    }
                    if (v.isPlaying) {
                      return const SizedBox.shrink();
                    }
                    return IgnorePointer(
                      child: Center(
                        child: Container(
                          width: 62,
                          height: 62,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0x99000000),
                          ),
                          child: const Icon(
                            Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: context.hp(0.006)),
        ValueListenableBuilder<VideoPlayerValue>(
          valueListenable: c,
          builder: (BuildContext context, VideoPlayerValue v, _) {
            return Row(
              children: <Widget>[
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _togglePlay(c),
                  icon: Icon(
                    v.isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: context.palette.navy,
                  ),
                ),
                Expanded(
                  child: VideoProgressIndicator(
                    c,
                    allowScrubbing: true,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    colors: VideoProgressColors(
                      playedColor: context.palette.accent,
                      bufferedColor: context.palette.border,
                      backgroundColor: context.palette.surfaceSoft,
                    ),
                  ),
                ),
                SizedBox(width: context.wp(0.02)),
                AppTextWidget(
                  '${ContentVideoPlayer.formatDuration(v.position)} / '
                  '${ContentVideoPlayer.formatDuration(v.duration)}',
                  fontSize: context.sp(0.027),
                  color: context.palette.textSecondary,
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _openFullScreen(c),
                  icon: Icon(
                    Icons.fullscreen_rounded,
                    color: context.palette.navy,
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _FullScreenVideo extends StatelessWidget {
  final VideoPlayerController controller;

  const _FullScreenVideo({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: <Widget>[
          Center(
            child: AspectRatio(
              aspectRatio: controller.value.aspectRatio,
              child: VideoPlayer(controller),
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => controller.value.isPlaying
                ? controller.pause()
                : controller.play(),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 8,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: VideoProgressIndicator(
                controller,
                allowScrubbing: true,
                padding: const EdgeInsets.symmetric(vertical: 12),
                colors: const VideoProgressColors(
                  playedColor: Colors.white,
                  bufferedColor: Color(0x55FFFFFF),
                  backgroundColor: Color(0x33FFFFFF),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.fullscreen_exit_rounded),
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Shown when a file cannot be loaded: retry, or open the file in the browser.
class _MediaError extends StatelessWidget {
  final String message;
  final String url;
  final VoidCallback onRetry;

  const _MediaError({
    required this.message,
    required this.url,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.wp(0.045)),
      decoration: BoxDecoration(
        color: context.palette.surfaceSoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.palette.border),
      ),
      child: Column(
        children: <Widget>[
          Icon(
            Icons.error_outline_rounded,
            color: context.palette.textSecondary,
          ),
          SizedBox(height: context.hp(0.008)),
          AppTextWidget(
            message,
            fontSize: context.sp(0.031),
            color: context.palette.textSecondary,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.hp(0.008)),
          Wrap(
            spacing: 8,
            children: <Widget>[
              TextButton(
                onPressed: onRetry,
                child: const Text(AppStrings.tryAgain),
              ),
              TextButton(
                onPressed: () => launchUrl(
                  Uri.parse(url),
                  mode: LaunchMode.externalApplication,
                ),
                child: const Text(AppStrings.openInBrowser),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Error panel shared with the PDF viewer.
class MediaErrorPanel extends StatelessWidget {
  final String message;
  final String url;
  final VoidCallback onRetry;

  const MediaErrorPanel({
    super.key,
    required this.message,
    required this.url,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) =>
      _MediaError(message: message, url: url, onRetry: onRetry);
}
