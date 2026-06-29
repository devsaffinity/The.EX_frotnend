import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/hotel_detail/hotel_detail_controller.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class HotelDetailScreen extends GetView<HotelDetailController> {
  const HotelDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hotel = controller.hotel;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: <Widget>[
                  Stack(
                    children: <Widget>[
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(0),
                        ),
                        child: Image.asset(
                          hotel.imagePath,
                          width: double.infinity,
                          height: context.hp(0.31),
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        left: context.wp(0.055),
                        top: context.hp(0.025),
                        child: _TopCircleButton(
                          child: SvgPicture.asset(
                            AppAssets.backArrow,
                            width: context.wp(0.038),
                            height: context.wp(0.038),
                            colorFilter: const ColorFilter.mode(
                              AppColors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                          onTap: Get.back,
                        ),
                      ),
                      Positioned(
                        top: context.hp(0.03),
                        left: 0,
                        right: 0,
                        child: Center(
                          child: AppTextWidget(
                            AppStrings.detail,
                            fontSize: context.sp(0.049),
                            fontWeight: FontWeight.w400,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                      Positioned(
                        right: context.wp(0.055),
                        top: context.hp(0.025),
                        child: Theme(
                          data: Theme.of(context).copyWith(
                            splashColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                          ),
                          child: const _HotelDetailMenuButton(),
                        ),
                      ),
                    ],
                  ),
                  _HotelSummaryCard(rating: hotel.rating),
                  Padding(
                    padding: context.symmetricPadding(horizontal: 0.05, vertical: 0.012),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        AppTextWidget(
                          AppStrings.commonFacilities,
                          fontSize: context.sp(0.036),
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: context.hp(0.012)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const <Widget>[
                            _FacilityItem(iconPath: AppAssets.wind, label: AppStrings.ac),
                            _FacilityItem(iconPath: AppAssets.restaurant, label: AppStrings.restaurant),
                            _FacilityItem(iconPath: AppAssets.swimmingPool, label: AppStrings.swimmingPool),
                            _FacilityItem(iconPath: AppAssets.support24, label: AppStrings.frontDesk),
                          ],
                        ),
                        SizedBox(height: context.hp(0.018)),
                        AppTextWidget(
                          AppStrings.description,
                          fontSize: context.sp(0.036),
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: context.hp(0.007)),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontFamily: AppStrings.fontFamily,
                              fontSize: context.sp(0.032),
                              color: AppColors.textPrimary,
                              height: 1.35,
                            ),
                            children: const <TextSpan>[
                              TextSpan(text: AppStrings.hotelDetailBody),
                              TextSpan(
                                text: '... ',
                                style: TextStyle(color: AppColors.textPrimary),
                              ),
                              TextSpan(
                                text: AppStrings.readMoreText,
                                style: TextStyle(
                                  color: AppColors.bg_color,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: context.hp(0.016)),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: AppTextWidget(
                                AppStrings.location,
                                fontSize: context.sp(0.036),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            AppTextWidget(
                              AppStrings.openMap,
                              fontSize: context.sp(0.03),
                              fontWeight: FontWeight.w600,
                              color: AppColors.bg_color,
                            ),
                          ],
                        ),
                        SizedBox(height: context.hp(0.01)),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            AppAssets.map,
                            width: double.infinity,
                            height: context.hp(0.12),
                            alignment: Alignment.center,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: context.hp(0.01)),
                        Row(
                          children: <Widget>[
                            Icon(
                              Icons.location_on_rounded,
                              size: context.wp(0.038),
                              color: AppColors.bg_color,
                            ),
                            SizedBox(width: context.wp(0.01)),
                            Expanded(
                              child: AppTextWidget(
                                AppStrings.hotelAddress,
                                fontSize: context.sp(0.032),
                                color: AppColors.textPrimary,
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
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.wp(0.05),
                0,
                context.wp(0.05),
                context.hp(0.018),
              ),
              child: Column(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _PriceInfo(
                          title: AppStrings.startingFrom,
                          price: '\$120',
                          subtitle: '/night',
                        ),
                      ),
                      Expanded(
                        child: _PriceInfo(
                          title: AppStrings.threeNights,
                          price: AppStrings.totalPrice,
                          subtitle: '',
                          alignEnd: true,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.hp(0.015)),
                  SizedBox(
                    width: double.infinity,
                    height: context.hp(0.061),
                    child: ElevatedButton(
                      onPressed: controller.onBookNowTap,
                      onLongPress: controller.showBookingFailed,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.bg_color,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                      child: AppTextWidget(
                        AppStrings.bookNow,
                        fontSize: context.sp(0.038),
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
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

class _HotelDetailMenuButton extends StatefulWidget {
  const _HotelDetailMenuButton();

  @override
  State<_HotelDetailMenuButton> createState() => _HotelDetailMenuButtonState();
}

class _HotelDetailMenuButtonState extends State<_HotelDetailMenuButton> {
  final GlobalKey _buttonKey = GlobalKey();
  OverlayEntry? _overlayEntry;

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(
      key: _buttonKey,
      child: _TopCircleButton(
        onTap: _toggleMenu,
        child: Icon(
          Icons.menu_rounded,
          size: context.wp(0.052),
          color: AppColors.white,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _hideMenu();
    super.dispose();
  }

  void _toggleMenu() {
    if (_overlayEntry != null) {
      _hideMenu();
      return;
    }

    final BuildContext? buttonContext = _buttonKey.currentContext;
    if (buttonContext == null) {
      return;
    }

    final RenderBox buttonBox = buttonContext.findRenderObject()! as RenderBox;
    final RenderBox overlayBox =
        Overlay.of(context).context.findRenderObject()! as RenderBox;
    final Offset buttonTopLeft = buttonBox.localToGlobal(
      Offset.zero,
      ancestor: overlayBox,
    );
    final double menuWidth = context.wp(0.43);
    final double left = buttonTopLeft.dx + buttonBox.size.width - menuWidth;
    final double top = buttonTopLeft.dy + buttonBox.size.height + context.hp(0.008);

    _overlayEntry = OverlayEntry(
      builder: (BuildContext context) {
        return Stack(
          children: <Widget>[
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _hideMenu,
              ),
            ),
            Positioned(
              left: left,
              top: top,
              width: menuWidth,
              child: Material(
                color: AppColors.white,
                elevation: 8,
                borderRadius: BorderRadius.circular(8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _hotelMenuItem(AppStrings.viewOnMap),
                    _hotelMenuItem(AppStrings.shareHotel),
                    _hotelMenuItem(AppStrings.contactSupport),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
    Overlay.of(context).insert(_overlayEntry!);
  }

  Widget _hotelMenuItem(String value) {
    return InkWell(
      onTap: _hideMenu,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.wp(0.04),
          vertical: context.hp(0.016),
        ),
        child: AppTextWidget(
          value,
          fontSize: context.sp(0.034),
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  void _hideMenu() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}

class _TopCircleButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const _TopCircleButton({
    required this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: context.wp(0.092),
        height: context.wp(0.092),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.overlay.withOpacity(0.42),
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _HotelSummaryCard extends StatelessWidget {
  final String rating;

  const _HotelSummaryCard({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.zero,
      padding: EdgeInsets.symmetric(
        horizontal: context.wp(0.055),
        vertical: context.hp(0.02),
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      child: Column(
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Expanded(
                child: AppTextWidget(
                  AppStrings.theAstonVillaHotel,
                  fontSize: context.sp(0.041),
                  fontWeight: FontWeight.w600,
                ),
              ),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontFamily: AppStrings.fontFamily,
                    color: AppColors.textPrimary,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: '\$49',
                      style: TextStyle(
                        fontSize: context.sp(0.04),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                      TextSpan(
                        text: ' /night',
                        style: TextStyle(
                        fontSize: context.sp(0.033),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: context.hp(0.012)),
          Row(
            children: <Widget>[
              Icon(
                Icons.location_on_rounded,
                size: context.wp(0.036),
                color: AppColors.bg_color,
              ),
              SizedBox(width: context.wp(0.01)),
              AppTextWidget(
                AppStrings.nearVenue,
                fontSize: context.sp(0.026),
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
              ),
              SizedBox(width: context.wp(0.03)),
              Icon(
                Icons.schedule_rounded,
                size: context.wp(0.036),
                color: AppColors.bg_color,
              ),
              SizedBox(width: context.wp(0.01)),
              AppTextWidget(
                AppStrings.hotelAmenityWifi,
                fontSize: context.sp(0.026),
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
              ),
              SizedBox(width: context.wp(0.03)),
              Icon(
                Icons.star_rounded,
                size: context.wp(0.04),
                color: AppColors.warmYellow,
              ),
              SizedBox(width: context.wp(0.01)),
              AppTextWidget(
                '4.6',
                fontSize: context.sp(0.026),
                fontWeight: FontWeight.w400,
                color: AppColors.textPrimary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FacilityItem extends StatelessWidget {
  final String iconPath;
  final String label;

  const _FacilityItem({
    required this.iconPath,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.wp(0.19),
      child: Column(
        children: <Widget>[
          Container(
            width: context.wp(0.108),
            height: context.wp(0.108),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.cardBackground,
            ),
            child: Center(
              child: SvgPicture.asset(
                iconPath,
                width: context.wp(0.043),
                height: context.wp(0.043),
                colorFilter: const ColorFilter.mode(
                  AppColors.textPrimary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          SizedBox(height: context.hp(0.006)),
          AppTextWidget(
            label,
            fontSize: context.sp(0.024),
            textAlign: TextAlign.center,
            height: 1.15,
          ),
        ],
      ),
    );
  }
}

class _PriceInfo extends StatelessWidget {
  final String title;
  final String price;
  final String subtitle;
  final bool alignEnd;

  const _PriceInfo({
    required this.title,
    required this.price,
    required this.subtitle,
    this.alignEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: <Widget>[
        AppTextWidget(
          title,
          fontSize: context.sp(0.034),
          color: AppColors.textSecondary,
        ),
        SizedBox(height: context.hp(0.002)),
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontFamily: AppStrings.fontFamily,
              color: AppColors.textPrimary,
            ),
            children: <TextSpan>[
              TextSpan(
                text: price,
                style: TextStyle(
                  fontSize: context.sp(0.045),
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (subtitle.isNotEmpty)
                TextSpan(
                  text: ' $subtitle',
                  style: TextStyle(
                    fontSize: context.sp(0.029),
                    fontWeight: FontWeight.w400,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
