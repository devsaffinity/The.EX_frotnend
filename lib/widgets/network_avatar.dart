import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/data/firestore_parsers.dart';
import 'package:gathera/widgets/app_text_widget.dart';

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
  final Color backgroundColor;
  final Color textColor;

  const NetworkAvatar({
    super.key,
    required this.imageUrl,
    required this.size,
    this.fallbackAsset,
    this.initials = '',
    this.placeholderIcon,
    this.backgroundColor = AppColors.softBlue,
    this.textColor = AppColors.primary,
  });

  Widget _placeholder() {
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
    final Widget child = Parse.isUsableImageUrl(imageUrl)
        ? CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            width: size,
            height: size,
            placeholder: (_, __) => _placeholder(),
            errorWidget: (_, __, ___) => _placeholder(),
          )
        : _placeholder();

    return ClipOval(
      child: SizedBox(width: size, height: size, child: child),
    );
  }
}
