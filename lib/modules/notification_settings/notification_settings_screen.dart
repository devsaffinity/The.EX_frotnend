import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/modules/notification_settings/notification_settings_controller.dart';
import 'package:gathera/modules/notification_settings/notification_settings_model.dart';
import 'package:gathera/widgets/app_back_button.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

class NotificationSettingsScreen
    extends GetView<NotificationSettingsController> {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.055, vertical: 0.018),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const AppBackButton(),
                  SizedBox(width: context.wp(0.04)),
                  AppTextWidget(
                    AppStrings.notificationSettings,
                    fontSize: context.sp(0.05),
                    fontWeight: FontWeight.w600,
                    color: context.palette.textPrimary,
                  ),
                ],
              ),
              SizedBox(height: context.hp(0.034)),
              Expanded(
                child: Obx(
                  () => ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    itemCount: controller.settings.length,
                    separatorBuilder: (BuildContext context, int index) {
                      return Divider(
                        height: context.hp(0.032),
                        thickness: 1,
                        color: context.palette.divider,
                      );
                    },
                    itemBuilder: (BuildContext context, int index) {
                      final NotificationSettingModel item =
                          controller.settings[index];
                      return _NotificationSettingTile(
                        item: item,
                        onChanged: (bool value) =>
                            controller.toggleSetting(index, value),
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

class _NotificationSettingTile extends StatelessWidget {
  final NotificationSettingModel item;
  final ValueChanged<bool> onChanged;

  const _NotificationSettingTile({required this.item, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              AppTextWidget(
                item.groupTitle,
                fontSize: context.sp(0.033),
                fontWeight: FontWeight.w400,
                color: context.palette.textSecondary,
              ),
              SizedBox(height: context.hp(0.012)),
              AppTextWidget(
                item.title,
                fontSize: context.sp(0.043),
                fontWeight: FontWeight.w600,
                color: context.palette.textPrimary,
              ),
              SizedBox(height: context.hp(0.006)),
              AppTextWidget(
                item.subtitle,
                fontSize: context.sp(0.03),
                fontWeight: FontWeight.w400,
                color: context.palette.textSecondary,
                height: 1.32,
              ),
            ],
          ),
        ),
        SizedBox(width: context.wp(0.04)),
        Transform.scale(
          scale: 0.84,
          child: Switch(
            value: item.isEnabled,
            onChanged: onChanged,
            // Dark mode: the track's accent (pink on GAL.EX) when on.
            activeThumbColor: context.palette.isDark
                ? context.palette.onAccent
                : AppColors.bg_color,
            activeTrackColor: context.palette.isDark
                ? context.palette.accent
                : context.palette.tint(Color(0xFFE9E9E9)),
            inactiveThumbColor: AppColors.white,
            inactiveTrackColor: context.palette.tint(Color(0xFFE9E9E9)),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
      ],
    );
  }
}
