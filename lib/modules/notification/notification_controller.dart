import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/modules/notification/notification_model.dart';

class NotificationController extends GetxController {
  final RxInt selectedTabIndex = 0.obs;

  final List<NotificationModel> notifications = const <NotificationModel>[
    NotificationModel(
      iconPath: AppAssets.ticket_bold,
      title: AppStrings.accessApproved,
      body: AppStrings.accessApprovedBody,
      time: '1m ago',
      isToday: true,
      backgroundColor: const Color(0xFFFFF6DE),
      iconColor: AppColors.warmYellow,
    ),
    NotificationModel(
      iconPath: AppAssets.notification,
      title: AppStrings.newEventUpdate,
      body: AppStrings.newEventUpdateBody,
      time: '1m ago',
      isToday: true,
      backgroundColor: const Color(0xFFFFF1F1),
      iconColor: AppColors.softCoral,
    ),
    NotificationModel(
      iconPath: AppAssets.mynaui_calendar,
      title: AppStrings.sessionReminder,
      body: AppStrings.sessionReminderBody,
      time: '1m ago',
      isToday: true,
      backgroundColor: const Color(0xFFF2F5FF),
      iconColor: AppColors.actionNavy,
    ),
    NotificationModel(
      iconPath: AppAssets.community,
      title: AppStrings.newCommunityMessage,
      body: AppStrings.newCommunityMessageBody,
      time: '10 hrs ago',
      isToday: false,
      backgroundColor: const Color(0xFFEAF8EE),
      iconColor: AppColors.greenAccent,
    ),
    NotificationModel(
      iconPath: AppAssets.ticket_bold,
      title: AppStrings.ticketConfirmed,
      body: AppStrings.ticketConfirmedBody,
      time: '15 hrs ago',
      isToday: false,
      backgroundColor: const Color(0xFFFFF6DE),
      iconColor: AppColors.warmYellow,
    ),
    NotificationModel(
      iconPath: AppAssets.mingcute_hotelfill,
      title: AppStrings.hotelBookingAvailable,
      body: AppStrings.hotelBookingAvailableBody,
      time: '1m ago',
      isToday: false,
      backgroundColor: const Color(0xFFF9F1F1),
      iconColor: AppColors.softCoral,
    ),
    NotificationModel(
      iconPath: AppAssets.mic,
      title: AppStrings.speakerUpdate,
      body: AppStrings.speakerUpdateBody,
      time: '10 hrs ago',
      isToday: false,
      backgroundColor: const Color(0xFFF3F7FF),
      iconColor: AppColors.skyBlue,
    ),
    NotificationModel(
      iconPath: AppAssets.user,
      title: AppStrings.subscriberReminder,
      body: AppStrings.subscriberReminderBody,
      time: '15 hrs ago',
      isToday: false,
      backgroundColor: const Color(0xFFEFFAF0),
      iconColor: AppColors.greenAccent,
    ),
    NotificationModel(
      iconPath: AppAssets.community,
      title: AppStrings.cohortAnnouncement,
      body: AppStrings.cohortAnnouncementBody,
      time: '1m ago',
      isToday: false,
      backgroundColor: const Color(0xFFFFF6DE),
      iconColor: AppColors.warning,
    ),
    NotificationModel(
      iconPath: AppAssets.mynaui_calendar,
      title: AppStrings.scheduleChanged,
      body: AppStrings.scheduleChangedBody,
      time: '10 hrs ago',
      isToday: false,
      backgroundColor: const Color(0xFFFFF1F1),
      iconColor: AppColors.softCoral,
    ),
  ];

  List<NotificationModel> get todayNotifications =>
      notifications.where((NotificationModel e) => e.isToday).toList();

  List<NotificationModel> get yesterdayNotifications =>
      notifications.where((NotificationModel e) => !e.isToday).toList();

  void changeTab(int index) {
    selectedTabIndex.value = index;
  }
}
