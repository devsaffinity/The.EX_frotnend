import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

/// A bold section heading used across the hotel/ticket detail screens.
class BookingSectionTitle extends StatelessWidget {
  final String title;

  const BookingSectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppTextWidget(
      title,
      fontSize: context.sp(0.04),
      fontWeight: FontWeight.w700,
      color: context.palette.textPrimary,
    );
  }
}

/// A titled bullet list. Renders nothing when [items] is empty (so empty
/// optional sections stay hidden).
class BookingBulletSection extends StatelessWidget {
  final String title;
  final List<String> items;

  const BookingBulletSection({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.only(top: context.hp(0.024)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          BookingSectionTitle(title: title),
          SizedBox(height: context.hp(0.008)),
          ...items.map(
            (String item) => Padding(
              padding: EdgeInsets.only(bottom: context.hp(0.008)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.only(top: context.hp(0.006)),
                    child: Container(
                      width: context.wp(0.018),
                      height: context.wp(0.018),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.dustyRose,
                      ),
                    ),
                  ),
                  SizedBox(width: context.wp(0.025)),
                  Expanded(
                    child: AppTextWidget(
                      item,
                      fontSize: context.sp(0.032),
                      color: context.palette.textPrimary,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The bottom call-to-action for the detail screens. Disabled when the item
/// isn't purchasable/bookable; shows a spinner while the external page opens.
class BookingActionButton extends StatelessWidget {
  final String label;
  final bool enabled;
  final bool busy;
  final VoidCallback onTap;

  const BookingActionButton({
    super.key,
    required this.label,
    required this.enabled,
    required this.busy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: context.hp(0.066),
      child: ElevatedButton(
        onPressed: (!enabled || busy) ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.palette.navyFill,
          disabledBackgroundColor: context.palette.navyFill.withValues(
            alpha: 0.4,
          ),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
        ),
        child: busy
            ? SizedBox(
                width: context.wp(0.05),
                height: context.wp(0.05),
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                ),
              )
            : AppTextWidget(
                label,
                fontSize: context.sp(0.041),
                fontWeight: FontWeight.w600,
                color: AppColors.white,
              ),
      ),
    );
  }
}
