import 'package:flutter/material.dart';

class GroupMemberModel {
  final String initials;
  final String name;
  final String role;
  final Color avatarColor;
  final Color avatarTextColor;

  const GroupMemberModel({
    required this.initials,
    required this.name,
    required this.role,
    required this.avatarColor,
    required this.avatarTextColor,
  });
}
