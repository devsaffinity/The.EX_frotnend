import 'package:flutter/material.dart';

class SpeakersModel {
  final String imagePath;
  final String name;
  final String role;
  final String label;
  final String time;
  final String tag;
  final Color tagColor;

  const SpeakersModel({
    required this.imagePath,
    required this.name,
    required this.role,
    required this.label,
    required this.time,
    required this.tag,
    required this.tagColor,
  });
}
