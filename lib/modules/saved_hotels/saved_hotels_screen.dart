import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/saved_hotels/saved_hotel_model.dart';
import 'package:gathera/modules/saved_hotels/saved_hotels_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class SavedHotelsScreen extends GetView<SavedHotelsController> {
  const SavedHotelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.018),
          child: Column(
            children: <Widget>[
              const _SavedPageHeader(title: AppStrings.savedHotels),
              SizedBox(height: context.hp(0.022)),
              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: controller.hotels.length,
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(height: context.hp(0.018));
                  },
                  itemBuilder: (BuildContext context, int index) {
                    return _SavedHotelCard(
                      hotel: controller.hotels[index],
                      onTap: () =>
                          controller.openHotelDetail(controller.hotels[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SavedPageHeader extends StatelessWidget {
  final String title;

  const _SavedPageHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const AppBackButton(),
        SizedBox(width: context.wp(0.035)),
        AppTextWidget(
          title,
          fontSize: context.sp(0.047),
          fontWeight: FontWeight.w600,
          color: context.palette.textPrimary,
        ),
      ],
    );
  }
}

class _SavedHotelCard extends StatelessWidget {
  final SavedHotelModel hotel;
  final VoidCallback onTap;

  const _SavedHotelCard({required this.hotel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.palette.tint(Color(0xFFFCFAF3)),
        borderRadius: BorderRadius.circular(10),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Stack(
            children: <Widget>[
              Image.asset(
                hotel.imagePath,
                width: double.infinity,
                height: context.hp(0.175),
                fit: BoxFit.cover,
              ),
              Positioned(
                left: context.wp(0.04),
                top: context.hp(0.014),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.star_rounded,
                      size: context.wp(0.04),
                      color: AppColors.warmYellow,
                    ),
                    SizedBox(width: context.wp(0.008)),
                    AppTextWidget(
                      hotel.rating,
                      fontSize: context.sp(0.026),
                      fontWeight: FontWeight.w400,
                      color: AppColors.white,
                    ),
                  ],
                ),
              ),
              Positioned(
                right: context.wp(0.04),
                top: context.hp(0.014),
                child: Icon(
                  hotel.isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border_rounded,
                  size: context.wp(0.044),
                  color: hotel.isFavorite
                      ? AppColors.dustyRose
                      : AppColors.white,
                ),
              ),
            ],
          ),
          Padding(
            padding: context.symmetricPadding(
              horizontal: 0.035,
              vertical: 0.011,
            ),
            child: Column(
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: AppTextWidget(
                        hotel.name,
                        fontSize: context.sp(0.039),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    AppTextWidget(
                      hotel.price,
                      fontSize: context.sp(0.039),
                      fontWeight: FontWeight.w600,
                    ),
                    AppTextWidget(
                      ' /night',
                      fontSize: context.sp(0.028),
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
                SizedBox(height: context.hp(0.008)),
                Row(
                  children: <Widget>[
                    _HotelMeta(
                      icon: Icons.location_on_rounded,
                      label: AppStrings.nearVenue,
                    ),
                    SizedBox(width: context.wp(0.04)),
                    _HotelMeta(
                      icon: Icons.watch_later_rounded,
                      label: AppStrings.hotelAmenityWifi,
                    ),
                    const Spacer(),
                    InkWell(
                      onTap: onTap,
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        width: context.wp(0.07),
                        height: context.wp(0.07),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: context.palette.navy),
                        ),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          size: context.wp(0.038),
                          color: context.palette.navy,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.hp(0.004)),
                Row(
                  children: <Widget>[
                    _HotelMeta(
                      icon: Icons.bed_outlined,
                      label: AppStrings.hotelAmenityBreakfast,
                    ),
                    SizedBox(width: context.wp(0.04)),
                    _HotelMeta(
                      icon: Icons.bathtub_outlined,
                      label: AppStrings.hotelAmenityShuttle,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HotelMeta extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HotelMeta({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: context.wp(0.033), color: context.palette.navy),
        SizedBox(width: context.wp(0.008)),
        AppTextWidget(
          label,
          fontSize: context.sp(0.026),
          color: context.palette.textPrimary,
        ),
      ],
    );
  }
}
