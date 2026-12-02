import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class TicketOptionCard extends StatelessWidget {
  final String title;
  final String availability;
  final String price;
  final String description;
  final Color backgroundColor;
  final Color borderColor;
  final Color priceColor;
  final Color iconBackgroundColor;
  final Color availabilityDotColor;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const TicketOptionCard({
    super.key,
    required this.title,
    required this.availability,
    required this.price,
    required this.description,
    required this.backgroundColor,
    required this.borderColor,
    required this.priceColor,
    required this.iconBackgroundColor,
    required this.availabilityDotColor,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.wp(0.038),
          vertical: context.hp(0.018),
        ),
        decoration: BoxDecoration(
          color: context.palette.tint(backgroundColor),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? borderColor
                : borderColor.withValues(alpha: 0.7),
            width: isSelected ? 1.2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: context.wp(0.085),
                  height: context.wp(0.085),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: iconBackgroundColor,
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      iconPath,
                      width: context.wp(0.042),
                      height: context.wp(0.042),
                    ),
                  ),
                ),
                SizedBox(width: context.wp(0.028)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      AppTextWidget(
                        title,
                        fontSize: context.sp(0.038),
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: context.hp(0.0035)),
                      Row(
                        children: <Widget>[
                          Container(
                            width: context.wp(0.016),
                            height: context.wp(0.016),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: availabilityDotColor,
                            ),
                          ),
                          SizedBox(width: context.wp(0.012)),
                          Expanded(
                            child: AppTextWidget(
                              availability,
                              fontSize: context.sp(0.026),
                              color: context.palette.textPrimary,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: context.wp(0.02)),
                AppTextWidget(
                  price,
                  fontSize: context.sp(0.05),
                  fontWeight: FontWeight.w600,
                  color: priceColor,
                ),
              ],
            ),
            SizedBox(height: context.hp(0.016)),
            AppTextWidget(
              description,
              fontSize: context.sp(0.03),
              color: context.palette.textPrimary,
              height: 1.45,
            ),
          ],
        ),
      ),
    );
  }
}
