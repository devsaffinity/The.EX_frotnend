import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class HotelBookingCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String distance;
  final String price;
  final String rating;
  final List<String> amenities;
  final bool isLiked;
  final VoidCallback? onLikeTap;
  final VoidCallback? onTap;

  const HotelBookingCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.distance,
    required this.price,
    required this.rating,
    required this.amenities,
    required this.isLiked,
    this.onLikeTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: context.palette.border),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: AppColors.overlay.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Stack(
              children: <Widget>[
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: Image.asset(
                    imagePath,
                    width: double.infinity,
                    height: context.hp(0.18),
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  left: context.wp(0.025),
                  top: context.hp(0.012),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.star_rounded,
                        size: context.wp(0.032),
                        color: AppColors.warning,
                      ),
                      SizedBox(width: context.wp(0.006)),
                      AppTextWidget(
                        rating,
                        fontSize: context.sp(0.026),
                        fontWeight: FontWeight.w400,
                        color: AppColors.white,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: context.wp(0.025),
                  top: context.hp(0.012),
                  child: InkWell(
                    onTap: onLikeTap,
                    borderRadius: BorderRadius.circular(30),
                    child: Icon(
                      isLiked
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      size: context.wp(0.045),
                      color: isLiked ? AppColors.softCoral : AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.wp(0.04),
                vertical: context.hp(0.012),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: AppTextWidget(
                          name,
                          fontSize: context.sp(0.038),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontFamily: AppStrings.fontFamily,
                            color: context.palette.textPrimary,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                              text: price,
                              style: TextStyle(
                                fontSize: context.sp(0.043),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextSpan(
                              text: ' / night',
                              style: TextStyle(
                                fontSize: context.sp(0.029),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(0.008)),
                  Row(
                    children: <Widget>[
                      Icon(
                        Icons.location_on_rounded,
                        size: context.wp(0.035),
                        color: context.palette.navy,
                      ),
                      SizedBox(width: context.wp(0.008)),
                      AppTextWidget(
                        distance,
                        fontSize: context.sp(0.026),
                        color: context.palette.textSecondary,
                      ),
                      SizedBox(width: context.wp(0.04)),
                      Icon(
                        Icons.schedule_rounded,
                        size: context.wp(0.035),
                        color: context.palette.navy,
                      ),
                      SizedBox(width: context.wp(0.008)),
                      AppTextWidget(
                        amenities.first,
                        fontSize: context.sp(0.026),
                        color: context.palette.textSecondary,
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(0.008)),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Row(
                          children: <Widget>[
                            _HotelMeta(
                              icon: Icons.bed_outlined,
                              text: amenities.length > 1 ? amenities[1] : '',
                            ),
                            SizedBox(width: context.wp(0.035)),
                            _HotelMeta(
                              icon: Icons.bathtub_outlined,
                              text: amenities.length > 2 ? amenities[2] : '',
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: context.wp(0.075),
                        height: context.wp(0.075),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: context.palette.navy),
                        ),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          size: context.wp(0.045),
                          color: context.palette.navy,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HotelMeta extends StatelessWidget {
  final IconData icon;
  final String text;

  const _HotelMeta({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(
          icon,
          size: context.wp(0.033),
          color: context.palette.textSecondary,
        ),
        SizedBox(width: context.wp(0.008)),
        AppTextWidget(
          text,
          fontSize: context.sp(0.026),
          color: context.palette.textPrimary,
        ),
      ],
    );
  }
}
