import 'package:get/get.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_binding.dart';
import 'package:gathera/modules/ticket_detail/ticket_detail_screen.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_model.dart';

class TicketPurchaseController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  final List<TicketPurchaseModel> tickets = <TicketPurchaseModel>[
    TicketPurchaseModel(
      title: AppStrings.generalTicket,
      availability: AppStrings.generalTicketAvailability,
      price: AppStrings.generalTicketPrice,
      description: AppStrings.generalTicketDescription,
      backgroundColor: AppColors.softYellowBackground,
      borderColor: AppColors.warmYellowBorder,
      priceColor: AppColors.warmYellow,
      iconBackgroundColor: AppColors.softYellowSurface,
      availabilityDotColor: AppColors.warmYellow,
      iconPath: AppAssets.goldenTicket,
    ),
    TicketPurchaseModel(
      title: AppStrings.vipTicket,
      availability: AppStrings.vipTicketAvailability,
      price: AppStrings.vipTicketPrice,
      description: AppStrings.vipTicketDescription,
      backgroundColor: AppColors.softSkyBackground,
      borderColor: AppColors.softSkyBorder,
      priceColor: AppColors.skyBlue,
      iconBackgroundColor: AppColors.white,
      availabilityDotColor: AppColors.skyBlue,
      iconPath: AppAssets.vipTicket,
    ),
    TicketPurchaseModel(
      title: AppStrings.groupTicket,
      availability: AppStrings.groupTicketAvailability,
      price: AppStrings.groupTicketPrice,
      description: AppStrings.groupTicketDescription,
      backgroundColor: AppColors.softCoralBackground,
      borderColor: AppColors.softCoralBorder,
      priceColor: AppColors.softCoral,
      iconBackgroundColor: AppColors.white,
      availabilityDotColor: AppColors.softCoral,
      iconPath: AppAssets.groupTicket,
    ),
  ];

  void selectTicket(int index) {
    selectedIndex.value = index;
  }

  void onContinueTap() {
    Get.to(
      () => const TicketDetailScreen(),
      binding: TicketDetailBinding(),
      arguments: tickets[selectedIndex.value],
    );
  }
}
