import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_controller.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_model.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/hotel_booking_card.dart';
import 'package:get/get.dart';

class HotelBookingScreen extends GetView<HotelBookingController> {
  const HotelBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  InkWell(
                    onTap: Get.back,
                    borderRadius: BorderRadius.circular(40),
                    child: Container(
                      width: context.wp(0.09),
                      height: context.wp(0.09),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.bg_color),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.backArrow,
                          width: context.wp(0.038),
                          height: context.wp(0.038),
                          colorFilter: const ColorFilter.mode(
                            AppColors.bg_color,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: context.wp(0.03)),
                  Expanded(
                    child: AppTextWidget(
                      AppStrings.hotelBooking,
                      fontSize: context.sp(0.038),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  PopupMenuButton<String>(
                    color: AppColors.white,
                    elevation: 8,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    offset: Offset(-context.wp(0.03), context.hp(0.05)),
                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                      PopupMenuItem<String>(
                        value: AppStrings.bookingInstructions,
                        child: SizedBox(
                          width: context.wp(0.32),
                          child: AppTextWidget(
                            AppStrings.bookingInstructions,
                            fontSize: context.sp(0.03),
                          ),
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: AppStrings.contactSupport,
                        child: SizedBox(
                          width: context.wp(0.32),
                          child: AppTextWidget(
                            AppStrings.contactSupport,
                            fontSize: context.sp(0.03),
                          ),
                        ),
                      ),
                    ],
                    child: Container(
                      width: context.wp(0.095),
                      height: context.wp(0.095),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.bg_color),
                      ),
                      child: Icon(
                        Icons.menu_rounded,
                        size: context.wp(0.052),
                        color: AppColors.bg_color,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.032)),
              AppTextWidget(
                AppStrings.chooseHotel,
                fontSize: context.sp(0.056),
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: context.hp(0.008)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.wp(0.06)),
                child: AppTextWidget(
                  AppStrings.hotelBookingSubtitle,
                  fontSize: context.sp(0.031),
                  color: AppColors.textPrimary,
                  textAlign: TextAlign.center,
                  height: 1.35,
                ),
              ),
              SizedBox(height: context.hp(0.025)),
              Expanded(
                child: Obx(
                  () => ListView.separated(
                    itemCount: controller.hotels.length,
                    separatorBuilder: (_, __) => SizedBox(height: context.hp(0.018)),
                    itemBuilder: (BuildContext context, int index) {
                      final HotelBookingModel hotel = controller.hotels[index];
                      return HotelBookingCard(
                        imagePath: hotel.imagePath,
                        name: hotel.name,
                        distance: hotel.distance,
                        price: hotel.price,
                        rating: hotel.rating,
                        amenities: hotel.amenities,
                        isLiked: hotel.isLiked,
                        onLikeTap: () => controller.toggleLike(index),
                        onTap: () => controller.openHotelDetail(hotel),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
