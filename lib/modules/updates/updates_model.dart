import 'package:flutter/material.dart';

class UpdatesItemModel {
  final String tag;
  final String title;
  final String body;
  final String time;
  final String author;
  final String initials;
  final Color cardColor;
  final Color tagColor;
  final Color tagTextColor;
  final Color avatarColor;
  final Color avatarTextColor;
  final String iconPath;
  final bool isToday;
  final String? detailIntro;
  final String? detailOutro;
  final String? detailDate;
  final String? detailTime;
  final String? detailVenue;
  final String? detailParking;
  final String? authorRole;

  const UpdatesItemModel({
    required this.tag,
    required this.title,
    required this.body,
    required this.time,
    required this.author,
    required this.initials,
    required this.cardColor,
    required this.tagColor,
    required this.tagTextColor,
    required this.avatarColor,
    required this.avatarTextColor,
    required this.iconPath,
    required this.isToday,
    this.detailIntro,
    this.detailOutro,
    this.detailDate,
    this.detailTime,
    this.detailVenue,
    this.detailParking,
    this.authorRole,
  });
}
