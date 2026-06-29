import 'package:flutter/material.dart';

class CommunitySectionModel {
  final String title;
  final List<CommunityChannelModel> channels;

  const CommunitySectionModel({
    required this.title,
    required this.channels,
  });
}

class CommunityChannelModel {
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final bool hasUnreadDot;

  const CommunityChannelModel({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    this.hasUnreadDot = true,
  });
}
