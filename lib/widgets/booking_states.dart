import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

/// Shared loading / error / empty states for the hotel & ticket catalog lists.
class BookingLoading extends StatelessWidget {
  const BookingLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(color: context.palette.navy),
    );
  }
}

class BookingEmpty extends StatelessWidget {
  final String message;

  const BookingEmpty({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.wp(0.08)),
        child: AppTextWidget(
          message,
          fontSize: context.sp(0.034),
          color: context.palette.textSecondary,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class BookingError extends StatelessWidget {
  final VoidCallback onRetry;

  const BookingError({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.wp(0.08)),
            child: AppTextWidget(
              AppStrings.bookingLoadError,
              fontSize: context.sp(0.034),
              color: context.palette.textSecondary,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: context.hp(0.02)),
          ElevatedButton(
            onPressed: onRetry,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.palette.navyFill,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: AppTextWidget(
              AppStrings.retry,
              fontSize: context.sp(0.034),
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
