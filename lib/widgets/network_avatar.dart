import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/data/firestore_parsers.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/data_uri_image.dart';

/// A circular avatar that loads [imageUrl] from the network when it is a usable
/// http(s) url, and otherwise falls back to either [fallbackAsset] or an
/// initials placeholder. Built for the Firestore-seeded data, where some
/// avatar urls are empty or stale `blob:` links.
class NetworkAvatar extends StatelessWidget {
  final String imageUrl;
  final double size;
  final String? fallbackAsset;
  final String initials;
  final IconData? placeholderIcon;

  /// Placeholder colors; default to the theme's (soft blue / primary in light
  /// mode, the track's soft fill / accent in dark mode).
  final Color? backgroundColor;
  final Color? textColor;

  const NetworkAvatar({
    super.key,
    required this.imageUrl,
    required this.size,
    this.fallbackAsset,
    this.initials = '',
    this.placeholderIcon,
    this.backgroundColor,
    this.textColor,
  });

  /// Up to two initials from a person's [name] ("Kelli-Ann Francis" -> "KF").
  static String initialsOf(String name) => Parse.initials(name);

  Widget _placeholder(BuildContext context) {
    final bool dark = context.palette.isDark;
    final Color backgroundColor =
        this.backgroundColor ??
        (dark ? context.palette.softFill : AppColors.softBlue);
    final Color textColor =
        this.textColor ?? (dark ? context.palette.accent : AppColors.primary);
    if (placeholderIcon != null) {
      return Container(
        color: backgroundColor,
        alignment: Alignment.center,
        child: Icon(placeholderIcon, size: size * 0.5, color: textColor),
      );
    }
    if (fallbackAsset != null) {
      return Image.asset(fallbackAsset!, fit: BoxFit.cover);
    }
    return Container(
      color: backgroundColor,
      alignment: Alignment.center,
      child: AppTextWidget(
        initials.isEmpty ? '?' : initials,
        fontSize: size * 0.36,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget child;
    if (DataUriImage.isDataImage(imageUrl)) {
      // The admin stores speaker photos inline as base64 data URIs.
      child = DataUriImage(
        uri: imageUrl,
        width: size,
        height: size,
        fallback: _placeholder(context),
      );
    } else if (Parse.isUsableImageUrl(imageUrl)) {
      child = CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        width: size,
        height: size,
        placeholder: (_, __) => _placeholder(context),
        errorWidget: (_, __, ___) => _placeholder(context),
      );
    } else {
      child = _placeholder(context);
    }

    return ClipOval(
      child: SizedBox(width: size, height: size, child: child),
    );
  }
}
