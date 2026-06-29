import 'package:flutter/material.dart';

class NotificationModel {
  final String iconPath;
  final String title;
  final String body;
  final String time;
  final bool isToday;
  final Color backgroundColor;
  final Color iconColor;

  const NotificationModel({
    required this.iconPath,
    required this.title,
    required this.body,
    required this.time,
    required this.isToday,
    required this.backgroundColor,
    required this.iconColor,
  });
}
