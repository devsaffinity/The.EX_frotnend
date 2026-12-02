import 'package:audioplayers/audioplayers.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/data/models/chat_message.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/community_chat/community_chat_model.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class CommunityMessageBubble extends StatelessWidget {
  final String sender;
  final String initials;
  final String body;
  final String time;
  final bool isCurrentUser;
  final String? badge;
  final ChatMessageType type;
  final String mediaUrl;
  final int durationMs;
  final Color avatarBackgroundColor;
  final Color avatarTextColor;
  final List<CommunityMessageReactionModel> reactions;
  final VoidCallback? onLongPress;

  const CommunityMessageBubble({
    super.key,
    required this.sender,
    required this.initials,
    required this.body,
    required this.time,
    required this.isCurrentUser,
    required this.avatarBackgroundColor,
    required this.avatarTextColor,
    required this.reactions,
    this.type = ChatMessageType.text,
    this.mediaUrl = '',
    this.durationMs = 0,
    this.badge,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final Color bubbleColor = isCurrentUser
        ? AppColors.dustyRose
        : const Color(0xFFFFFCF6);
    final Color textColor = isCurrentUser
        ? AppColors.white
        : AppColors.textPrimary;

    return InkWell(
      onLongPress: onLongPress,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: EdgeInsets.only(bottom: context.hp(0.022)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: isCurrentUser
              ? MainAxisAlignment.end
              : MainAxisAlignment.start,
          children: <Widget>[
            if (!isCurrentUser)
              _AvatarBubble(
                initials: initials,
                backgroundColor: avatarBackgroundColor,
                textColor: avatarTextColor,
              ),
            if (!isCurrentUser) SizedBox(width: context.wp(0.022)),
            Flexible(
              child: Column(
                crossAxisAlignment: isCurrentUser
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(
                    width: isCurrentUser ? context.wp(0.42) : context.wp(0.55),
                    child: Row(
                      mainAxisAlignment: isCurrentUser
                          ? MainAxisAlignment.start
                          : MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        if (!isCurrentUser)
                          Expanded(
                            child: AppTextWidget(
                              sender,
                              fontSize: context.sp(0.028),
                              color: const Color(0xFF72819B),
                              fontWeight: FontWeight.w400,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        if (!isCurrentUser) SizedBox(width: context.wp(0.02)),
                        AppTextWidget(
                          time,
                          fontSize: context.sp(0.0255),
                          color: const Color(0xFF72819B),
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: context.hp(0.004)),
                  if (type == ChatMessageType.image)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: CachedNetworkImage(
                        imageUrl: mediaUrl,
                        width: context.wp(0.5),
                        fit: BoxFit.cover,
                        placeholder: (_, __) => Container(
                          width: context.wp(0.5),
                          height: context.wp(0.5),
                          color: context.palette.surfaceSoft,
                          alignment: Alignment.center,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: context.palette.primary,
                          ),
                        ),
                        errorWidget: (_, __, ___) => Container(
                          width: context.wp(0.5),
                          height: context.wp(0.3),
                          color: context.palette.surfaceSoft,
                          alignment: Alignment.center,
                          child: const Icon(Icons.broken_image_outlined),
                        ),
                      ),
                    )
                  else
                    Container(
                      constraints: BoxConstraints(
                        maxWidth: isCurrentUser
                            ? context.wp(0.42)
                            : context.wp(0.55),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: context.wp(0.026),
                        vertical: context.hp(0.013),
                      ),
                      decoration: BoxDecoration(
                        color: bubbleColor,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(8),
                          topRight: const Radius.circular(8),
                          bottomLeft: Radius.circular(isCurrentUser ? 8 : 2),
                          bottomRight: Radius.circular(isCurrentUser ? 2 : 8),
                        ),
                      ),
                      child: type == ChatMessageType.audio
                          ? _VoiceNote(
                              url: mediaUrl,
                              durationMs: durationMs,
                              tint: textColor,
                            )
                          : Wrap(
                              spacing: 4,
                              runSpacing: 4,
                              children: <Widget>[
                                AppTextWidget(
                                  body,
                                  fontSize: context.sp(0.031),
                                  color: textColor,
                                  height: 1.28,
                                ),
                                if (badge != null)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: context.wp(0.014),
                                      vertical: context.hp(0.0025),
                                    ),
                                    decoration: BoxDecoration(
                                      color: context.palette.tint(
                                        Color(0xFFFFE8B9),
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: AppTextWidget(
                                      badge!,
                                      fontSize: context.sp(0.022),
                                      color: const Color(0xFF8B5C00),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                              ],
                            ),
                    ),
                  if (reactions.isNotEmpty) SizedBox(height: context.hp(0.006)),
                  if (reactions.isNotEmpty)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: reactions
                          .map(
                            (CommunityMessageReactionModel reaction) => Padding(
                              padding: EdgeInsets.only(
                                right: context.wp(0.012),
                              ),
                              child: _ReactionChip(reaction: reaction),
                            ),
                          )
                          .toList(),
                    ),
                ],
              ),
            ),
            if (isCurrentUser) SizedBox(width: context.wp(0.022)),
            if (isCurrentUser)
              _AvatarBubble(
                initials: initials,
                backgroundColor: avatarBackgroundColor,
                textColor: avatarTextColor,
              ),
          ],
        ),
      ),
    );
  }
}

class _ReactionChip extends StatelessWidget {
  final CommunityMessageReactionModel reaction;

  const _ReactionChip({required this.reaction});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.013),
        vertical: context.hp(0.0022),
      ),
      decoration: BoxDecoration(
        color: reaction.backgroundColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          AppTextWidget(reaction.emoji, fontSize: context.sp(0.019)),
          SizedBox(width: context.wp(0.008)),
          AppTextWidget(
            reaction.count,
            fontSize: context.sp(0.02),
            color: context.palette.textSecondary,
            fontWeight: FontWeight.w400,
          ),
        ],
      ),
    );
  }
}

/// An inline voice-note player: play/pause, progress bar, and duration.
class _VoiceNote extends StatefulWidget {
  final String url;
  final int durationMs;
  final Color tint;

  const _VoiceNote({
    required this.url,
    required this.durationMs,
    required this.tint,
  });

  @override
  State<_VoiceNote> createState() => _VoiceNoteState();
}

class _VoiceNoteState extends State<_VoiceNote> {
  final AudioPlayer _player = AudioPlayer();
  bool _playing = false;
  Duration _position = Duration.zero;
  late Duration _total = Duration(milliseconds: widget.durationMs);

  @override
  void initState() {
    super.initState();
    _player.onPlayerStateChanged.listen((PlayerState s) {
      if (!mounted) return;
      setState(() => _playing = s == PlayerState.playing);
    });
    _player.onDurationChanged.listen((Duration d) {
      if (!mounted || d == Duration.zero) return;
      setState(() => _total = d);
    });
    _player.onPositionChanged.listen((Duration p) {
      if (!mounted) return;
      setState(() => _position = p);
    });
    _player.onPlayerComplete.listen((_) {
      if (!mounted) return;
      setState(() {
        _playing = false;
        _position = Duration.zero;
      });
    });
  }

  Future<void> _toggle() async {
    if (_playing) {
      await _player.pause();
    } else {
      await _player.play(UrlSource(widget.url));
    }
  }

  String _fmt(Duration d) {
    final String mm = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final String ss = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double progress = _total.inMilliseconds == 0
        ? 0
        : (_position.inMilliseconds / _total.inMilliseconds).clamp(0.0, 1.0);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        InkWell(
          onTap: _toggle,
          child: Icon(
            _playing ? Icons.pause_circle_filled : Icons.play_circle_fill,
            size: context.wp(0.07),
            color: widget.tint,
          ),
        ),
        SizedBox(width: context.wp(0.02)),
        // Flexible so the bar gives way on narrow bubbles instead of
        // overflowing the row, which it did at its fixed width.
        Flexible(
          child: SizedBox(
            width: context.wp(0.26),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 3,
              backgroundColor: widget.tint.withValues(alpha: 0.3),
              valueColor: AlwaysStoppedAnimation<Color>(widget.tint),
            ),
          ),
        ),
        SizedBox(width: context.wp(0.02)),
        AppTextWidget(
          _fmt(_playing || _position > Duration.zero ? _position : _total),
          fontSize: context.sp(0.024),
          color: widget.tint,
        ),
      ],
    );
  }
}

class _AvatarBubble extends StatelessWidget {
  final String initials;
  final Color backgroundColor;
  final Color textColor;

  const _AvatarBubble({
    required this.initials,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.wp(0.074),
      height: context.wp(0.074),
      decoration: BoxDecoration(shape: BoxShape.circle, color: backgroundColor),
      child: Center(
        child: AppTextWidget(
          initials,
          fontSize: context.sp(0.024),
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
