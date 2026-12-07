import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/my_tickets/my_tickets_controller.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class MyTicketsScreen extends GetView<MyTicketsController> {
  const MyTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.018),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const AppBackButton(),
                  SizedBox(width: context.wp(0.04)),
                  AppTextWidget(
                    AppStrings.myTickets,
                    fontSize: context.sp(0.05),
                    fontWeight: FontWeight.w600,
                    color: context.palette.textPrimary,
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: context.wp(0.06)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          Icons.confirmation_number_outlined,
                          size: context.wp(0.16),
                          color: context.palette.textSecondary,
                        ),
                        SizedBox(height: context.hp(0.02)),
                        AppTextWidget(
                          AppStrings.noTicketsYet,
                          fontSize: context.sp(0.046),
                          fontWeight: FontWeight.w600,
                          color: context.palette.textPrimary,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: context.hp(0.01)),
                        AppTextWidget(
                          AppStrings.noTicketsYetBody,
                          fontSize: context.sp(0.034),
                          color: context.palette.textSecondary,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: context.hp(0.062),
                child: ElevatedButton(
                  onPressed: controller.openTickets,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.palette.navyFill,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  child: AppTextWidget(
                    AppStrings.viewTickets,
                    fontSize: context.sp(0.043),
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: context.hp(0.02)),
            ],
          ),
        ),
      ),
    );
  }
}
