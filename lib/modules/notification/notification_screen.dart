import 'package:flutter/material.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/notification/notification_controller.dart';
import 'package:gathera/modules/notification/notification_model.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/notification_item_card.dart';
import 'package:get/get.dart';

class NotificationScreen extends GetView<NotificationController> {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.055, vertical: 0.022),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  InkWell(
                    onTap: Get.back,
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      width: context.wp(0.095),
                      height: context.wp(0.095),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: context.palette.primary),
                        color: context.palette.surface,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: context.sp(0.04),
                          color: context.palette.primary,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: AppTextWidget(
                        'Notification',
                        fontSize: context.sp(0.052),
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(width: context.wp(0.095)),
                ],
              ),
              SizedBox(height: context.hp(0.03)),
              Obx(
                () => Row(
                  children: List<Widget>.generate(
                    2,
                    (int index) {
                      final bool isSelected =
                          controller.selectedTabIndex.value == index;
                      final String label =
                          index == 0 ? AppStrings.all : AppStrings.unread;
                      return Padding(
                        padding: EdgeInsets.only(right: context.wp(0.09)),
                        child: InkWell(
                          onTap: () => controller.changeTab(index),
                          child: Column(
                            children: <Widget>[
                              AppTextWidget(
                                label,
                                fontSize: context.sp(0.034),
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: context.palette.textPrimary,
                              ),
                              SizedBox(height: context.hp(0.009)),
                              Container(
                                width: context.wp(0.09),
                                height: 1.4,
                                color: isSelected
                                    ? context.palette.navyFill
                                    : Colors.transparent,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: context.hp(0.02)),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.wp(0.035),
                    vertical: context.hp(0.02),
                  ),
                  decoration: BoxDecoration(
                    color: context.palette.surface,
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color(0x0A101840),
                        blurRadius: 18,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListView(
                    children: <Widget>[
                      _SectionBlock(
                        title: AppStrings.today,
                        items: controller.todayNotifications,
                      ),
                      const SizedBox(height: 18),
                      _SectionBlock(
                        title: AppStrings.yesterday,
                        items: controller.yesterdayNotifications,
                      ),
                    ],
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

class _SectionBlock extends StatelessWidget {
  final String title;
  final List<NotificationModel> items;

  const _SectionBlock({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AppTextWidget(
          title,
          fontSize: context.sp(0.0265),
          color: context.palette.textSecondary,
        ),
        SizedBox(height: context.hp(0.012)),
        ...List<Widget>.generate(
          items.length,
          (int index) => Padding(
            padding: EdgeInsets.only(
              bottom: index == items.length - 1 ? 0 : context.hp(0.018),
            ),
            child: NotificationItemCard(
              iconPath: items[index].iconPath,
              title: items[index].title,
              body: items[index].body,
              time: items[index].time,
              backgroundColor: items[index].backgroundColor,
              iconColor: items[index].iconColor,
            ),
          ),
        ),
      ],
    );
  }
}
