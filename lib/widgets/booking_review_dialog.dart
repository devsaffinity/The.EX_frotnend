import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';
import 'package:gathera/extension/extension.dart';

/// A review-before-redirect dialog. The app never charges in-app — this simply
/// confirms the selection before handing off to the provider's external page.
class BookingReviewDialog extends StatelessWidget {
  final String title;
  final String itemName;
  final String priceLabel;

  /// Optional extra lines (e.g. dates for a hotel stay).
  final List<String> detailLines;
  final String actionLabel;
  final VoidCallback onConfirm;

  const BookingReviewDialog({
    super.key,
    required this.title,
    required this.itemName,
    required this.priceLabel,
    required this.actionLabel,
    required this.onConfirm,
    this.detailLines = const <String>[],
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: context.palette.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: AppTextWidget(title, fontSize: 18, fontWeight: FontWeight.w600),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppTextWidget(
            itemName,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: context.palette.textPrimary,
          ),
          for (final String line in detailLines) ...<Widget>[
            const SizedBox(height: 4),
            AppTextWidget(
              line,
              fontSize: 13,
              color: context.palette.textSecondary,
            ),
          ],
          const SizedBox(height: 8),
          AppTextWidget(
            priceLabel,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: context.palette.textPrimary,
          ),
          const SizedBox(height: 12),
          AppTextWidget(
            AppStrings.externalRedirectNote,
            fontSize: 13,
            color: context.palette.textSecondary,
            height: 1.35,
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Get.back<void>(),
          child: AppTextWidget(
            AppStrings.cancel,
            fontSize: 14,
            color: context.palette.textSecondary,
          ),
        ),
        ElevatedButton(
          onPressed: onConfirm,
          style: ElevatedButton.styleFrom(
            backgroundColor: context.palette.navyFill,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          child: AppTextWidget(
            actionLabel,
            fontSize: 14,
            color: AppColors.white,
          ),
        ),
      ],
    );
  }
}
