import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/data/models/hotel_doc.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/booking_sections.dart';
import 'package:gathera/widgets/hotel_location_map.dart';
import 'package:get/get.dart';

class HotelDetailScreen extends GetView<HotelDetailController> {
  const HotelDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HotelDoc h = controller.hotel;
    final bool hasMap = h.eventLocation != null || h.hotelLocation != null;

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
                  Expanded(
                    child: AppTextWidget(
                      AppStrings.hotel,
                      fontSize: context.sp(0.05),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.016)),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: <Widget>[
                    if (h.galleryImages.isNotEmpty)
                      _Gallery(images: h.galleryImages),
                    SizedBox(height: context.hp(0.016)),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: AppTextWidget(
                            h.name,
                            fontSize: context.sp(0.055),
                            fontWeight: FontWeight.w700,
                            color: context.palette.textPrimary,
                          ),
                        ),
                        if (h.rating != null) ...<Widget>[
                          Icon(
                            Icons.star_rounded,
                            size: context.wp(0.05),
                            color: AppColors.subscriptionGold,
                          ),
                          SizedBox(width: context.wp(0.01)),
                          AppTextWidget(
                            h.rating!.toStringAsFixed(1),
                            fontSize: context.sp(0.036),
                            fontWeight: FontWeight.w600,
                            color: context.palette.textPrimary,
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: context.hp(0.008)),
                    AppTextWidget(
                      h.hasValidPrice
                          ? '${controller.nightlyLabel} ${AppStrings.perNight}'
                          : AppStrings.priceUnavailable,
                      fontSize: context.sp(0.045),
                      fontWeight: FontWeight.w700,
                      color: context.palette.textPrimary,
                    ),
                    if (h.description.isNotEmpty) ...<Widget>[
                      SizedBox(height: context.hp(0.024)),
                      BookingSectionTitle(title: AppStrings.aboutThisHotel),
                      SizedBox(height: context.hp(0.008)),
                      AppTextWidget(
                        h.description,
                        fontSize: context.sp(0.032),
                        color: context.palette.textPrimary,
                        height: 1.5,
                      ),
                    ],
                    if (h.facilities.isNotEmpty) ...<Widget>[
                      SizedBox(height: context.hp(0.024)),
                      BookingSectionTitle(title: AppStrings.facilities),
                      SizedBox(height: context.hp(0.01)),
                      Wrap(
                        spacing: context.wp(0.02),
                        runSpacing: context.hp(0.008),
                        children: h.facilities
                            .map((String f) => _FacilityChip(label: f))
                            .toList(),
                      ),
                    ],
                    if (h.address.isNotEmpty) ...<Widget>[
                      SizedBox(height: context.hp(0.024)),
                      BookingSectionTitle(title: AppStrings.address),
                      SizedBox(height: context.hp(0.008)),
                      AppTextWidget(
                        h.address,
                        fontSize: context.sp(0.032),
                        color: context.palette.textPrimary,
                        height: 1.4,
                      ),
                    ],
                    if (h.startDate.isNotEmpty ||
                        h.endDate.isNotEmpty) ...<Widget>[
                      SizedBox(height: context.hp(0.024)),
                      _StaySummary(controller: controller),
                    ],
                    if (hasMap) ...<Widget>[
                      SizedBox(height: context.hp(0.024)),
                      BookingSectionTitle(title: AppStrings.locationLabel),
                      SizedBox(height: context.hp(0.01)),
                      HotelLocationMap(
                        eventLocation: h.eventLocation,
                        hotelLocation: h.hotelLocation,
                      ),
                      SizedBox(height: context.hp(0.01)),
                      InkWell(
                        onTap: controller.openInMaps,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Icon(
                              Icons.map_rounded,
                              size: context.wp(0.045),
                              color: context.palette.navy,
                            ),
                            SizedBox(width: context.wp(0.02)),
                            AppTextWidget(
                              AppStrings.openInGoogleMaps,
                              fontSize: context.sp(0.032),
                              fontWeight: FontWeight.w600,
                              color: context.palette.navy,
                            ),
                          ],
                        ),
                      ),
                    ],
                    SizedBox(height: context.hp(0.02)),
                    InkWell(
                      onTap: controller.onViewEventDetails,
                      child: Row(
                        children: <Widget>[
                          AppTextWidget(
                            AppStrings.viewEventDetails,
                            fontSize: context.sp(0.034),
                            fontWeight: FontWeight.w600,
                            color: context.palette.navy,
                          ),
                          SizedBox(width: context.wp(0.01)),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: context.wp(0.045),
                            color: context.palette.navy,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.hp(0.01)),
              Obx(
                () => BookingActionButton(
                  label: AppStrings.bookNow,
                  enabled: h.canBook,
                  busy: controller.isOpening.value,
                  onTap: controller.onBookNow,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StaySummary extends StatelessWidget {
  final HotelDetailController controller;

  const _StaySummary({required this.controller});

  @override
  Widget build(BuildContext context) {
    final HotelDoc h = controller.hotel;
    return Container(
      width: double.infinity,
      padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.018),
      decoration: BoxDecoration(
        color: context.palette.tint(AppColors.softCream),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (h.startDate.isNotEmpty)
            _Row(label: AppStrings.checkIn, value: h.startDate),
          if (h.endDate.isNotEmpty) ...<Widget>[
            SizedBox(height: context.hp(0.008)),
            _Row(label: AppStrings.checkOut, value: h.endDate),
          ],
          if (h.nights > 0) ...<Widget>[
            SizedBox(height: context.hp(0.008)),
            _Row(
              label: h.nights == 1 ? AppStrings.night : AppStrings.nights,
              value: '${h.nights}',
            ),
          ],
          if (h.hasValidPrice) ...<Widget>[
            Padding(
              padding: EdgeInsets.symmetric(vertical: context.hp(0.01)),
              child: const Divider(height: 1),
            ),
            _Row(
              label: AppStrings.total,
              value: controller.totalLabel,
              bold: true,
            ),
          ],
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _Row({required this.label, required this.value, this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: AppTextWidget(
            label,
            fontSize: context.sp(0.033),
            fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
            color: context.palette.textPrimary,
          ),
        ),
        AppTextWidget(
          value,
          fontSize: context.sp(0.033),
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          color: context.palette.textPrimary,
        ),
      ],
    );
  }
}

class _FacilityChip extends StatelessWidget {
  final String label;

  const _FacilityChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.symmetricPadding(horizontal: 0.03, vertical: 0.008),
      decoration: BoxDecoration(
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.palette.border),
      ),
      child: AppTextWidget(
        label,
        fontSize: context.sp(0.03),
        color: context.palette.textPrimary,
      ),
    );
  }
}

class _Gallery extends StatelessWidget {
  final List<String> images;

  const _Gallery({required this.images});

  @override
  Widget build(BuildContext context) {
    final double h = context.hp(0.2);
    return SizedBox(
      height: h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: images.length,
        separatorBuilder: (_, __) => SizedBox(width: context.wp(0.02)),
        itemBuilder: (BuildContext c, int i) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              images[i],
              width: context.wp(0.7),
              height: h,
              fit: BoxFit.cover,
              loadingBuilder:
                  (BuildContext c, Widget child, ImageChunkEvent? p) {
                    if (p == null) return child;
                    return Container(
                      width: context.wp(0.7),
                      color: context.palette.tint(AppColors.softCream),
                      child: Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: context.palette.navy,
                        ),
                      ),
                    );
                  },
              errorBuilder: (BuildContext c, Object e, StackTrace? s) =>
                  Container(
                    width: context.wp(0.7),
                    color: context.palette.tint(AppColors.softCream),
                    child: Icon(
                      Icons.broken_image_outlined,
                      color: context.palette.textSecondary,
                      size: context.wp(0.1),
                    ),
                  ),
            ),
          );
        },
      ),
    );
  }
}
