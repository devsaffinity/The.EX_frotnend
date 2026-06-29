import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_controller.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_model.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/ticket_option_card.dart';
import 'package:get/get.dart';

class TicketPurchaseScreen extends GetView<TicketPurchaseController> {
  const TicketPurchaseScreen({super.key});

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
                      width: context.wp(0.1),
                      height: context.wp(0.1),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.bg_color),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppAssets.backArrow,
                          width: context.wp(0.04),
                          height: context.wp(0.04),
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
                      AppStrings.ticketPurchase,
                      fontSize: context.sp(0.04),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.045)),
              AppTextWidget(
                AppStrings.chooseATicket,
                fontSize: context.sp(0.064),
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: context.hp(0.01)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.wp(0.08)),
                child: AppTextWidget(
                  AppStrings.ticketPurchaseSubtitle,
                  fontSize: context.sp(0.033),
                  color: AppColors.textPrimary,
                  textAlign: TextAlign.center,
                  height: 1.45,
                ),
              ),
              SizedBox(height: context.hp(0.03)),
              Expanded(
                child: ListView.separated(
                  itemCount: controller.tickets.length,
                  separatorBuilder: (_, __) => SizedBox(height: context.hp(0.018)),
                  itemBuilder: (BuildContext context, int index) {
                    final TicketPurchaseModel item = controller.tickets[index];
                    return Obx(
                          () => TicketOptionCard(
                        title: item.title,
                        availability: item.availability,
                        price: item.price,
                        description: item.description,
                        backgroundColor: item.backgroundColor,
                        borderColor: item.borderColor,
                        priceColor: item.priceColor,
                        iconBackgroundColor: item.iconBackgroundColor,
                        availabilityDotColor: item.availabilityDotColor,
                        iconPath: item.iconPath,
                        isSelected: controller.selectedIndex.value == index,
                        onTap: () => controller.selectTicket(index),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: context.hp(0.067),
                child: ElevatedButton(
                  onPressed: controller.onContinueTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bg_color,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(36),
                    ),
                  ),
                  child: AppTextWidget(
                    AppStrings.continueText,
                    fontSize: context.sp(0.037),
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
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
