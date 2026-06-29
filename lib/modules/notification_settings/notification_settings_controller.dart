import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/notification_settings/notification_settings_model.dart';
import 'package:get/get.dart';

class NotificationSettingsController extends GetxController {
  final RxList<NotificationSettingModel> settings = <NotificationSettingModel>[
    const NotificationSettingModel(
      groupTitle: AppStrings.deliveryPreferences,
      title: AppStrings.pushNotifications,
      subtitle: AppStrings.pushNotificationsDescription,
      isEnabled: true,
    ),
  ].obs;

  void toggleSetting(int index, bool value) {
    settings[index] = settings[index].copyWith(isEnabled: value);
  }
}
