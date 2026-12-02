import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/models/hotel_doc.dart';
import 'package:gathera/data/money.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/hotel_booking/hotel_booking_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/booking_states.dart';
import 'package:get/get.dart';

class HotelBookingScreen extends GetView<HotelBookingController> {
  const HotelBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const AppBackButton(),
                  SizedBox(width: context.wp(0.04)),
                  AppTextWidget(
                    AppStrings.hotels,
                    fontSize: context.sp(0.05),
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.02)),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const BookingLoading();
                  }
                  if (controller.hasError.value) {
                    return BookingError(onRetry: controller.retry);
                  }
                  if (controller.hotels.isEmpty) {
                    return const BookingEmpty(
                      message: AppStrings.noHotelsAvailable,
                    );
                  }
                  return ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.only(bottom: context.hp(0.02)),
                    itemCount: controller.hotels.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: context.hp(0.018)),
                    itemBuilder: (BuildContext context, int index) {
                      final HotelDoc h = controller.hotels[index];
                      return _HotelCard(
                        hotel: h,
                        onTap: () => controller.openHotelDetail(h),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HotelCard extends StatelessWidget {
  final HotelDoc hotel;
  final VoidCallback onTap;

  const _HotelCard({required this.hotel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: context.palette.tint(Color(0xFFFFFDF8)),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: context.palette.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _Cover(url: hotel.coverImage),
            Padding(
              padding: context.symmetricPadding(
                horizontal: 0.04,
                vertical: 0.016,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: AppTextWidget(
                          hotel.name,
                          fontSize: context.sp(0.042),
                          fontWeight: FontWeight.w700,
                          color: context.palette.textPrimary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (hotel.rating != null) ...<Widget>[
                        Icon(
                          Icons.star_rounded,
                          size: context.wp(0.045),
                          color: AppColors.subscriptionGold,
                        ),
                        SizedBox(width: context.wp(0.01)),
                        AppTextWidget(
                          hotel.rating!.toStringAsFixed(1),
                          fontSize: context.sp(0.032),
                          fontWeight: FontWeight.w600,
                          color: context.palette.textPrimary,
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: context.hp(0.006)),
                  Wrap(
                    spacing: context.wp(0.03),
                    runSpacing: context.hp(0.004),
                    children: <Widget>[
                      _MetaItem(
                        icon: Icons.bed_rounded,
                        text: '${hotel.beds} ${AppStrings.bedsLabel}',
                      ),
                      _MetaItem(
                        icon: Icons.bathtub_rounded,
                        text: '${hotel.bathrooms} ${AppStrings.bathroomsLabel}',
                      ),
                      if (hotel.proximityLabel.isNotEmpty)
                        _MetaItem(
                          icon: Icons.place_rounded,
                          text: hotel.proximityLabel,
                        ),
                      if (hotel.travelMinutes != null)
                        _MetaItem(
                          icon: Icons.directions_walk_rounded,
                          text: '${hotel.travelMinutes} min',
                        ),
                    ],
                  ),
                  SizedBox(height: context.hp(0.01)),
                  AppTextWidget(
                    hotel.hasValidPrice
                        ? '${Money.format(hotel.nightlyPrice, hotel.currency)} ${AppStrings.perNight}'
                        : AppStrings.priceUnavailable,
                    fontSize: context.sp(0.04),
                    fontWeight: FontWeight.w700,
                    color: context.palette.textPrimary,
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

class _Cover extends StatelessWidget {
  final String url;

  const _Cover({required this.url});

  @override
  Widget build(BuildContext context) {
    final double h = context.hp(0.16);
    if (url.isEmpty) {
      return Container(
        height: h,
        width: double.infinity,
        color: context.palette.tint(AppColors.softCream),
        child: Icon(
          Icons.image_outlined,
          size: context.wp(0.1),
          color: context.palette.textSecondary,
        ),
      );
    }
    return Image.network(
      url,
      height: h,
      width: double.infinity,
      fit: BoxFit.cover,
      loadingBuilder: (BuildContext c, Widget child, ImageChunkEvent? p) {
        if (p == null) return child;
        return Container(
          height: h,
          color: context.palette.tint(AppColors.softCream),
          child: Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: context.palette.navy,
            ),
          ),
        );
      },
      errorBuilder: (BuildContext c, Object e, StackTrace? s) => Container(
        height: h,
        color: context.palette.tint(AppColors.softCream),
        child: Icon(
          Icons.broken_image_outlined,
          size: context.wp(0.1),
          color: context.palette.textSecondary,
        ),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MetaItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(
          icon,
          size: context.wp(0.04),
          color: context.palette.textSecondary,
        ),
        SizedBox(width: context.wp(0.012)),
        AppTextWidget(
          text,
          fontSize: context.sp(0.03),
          color: context.palette.textSecondary,
        ),
      ],
    );
  }
}
