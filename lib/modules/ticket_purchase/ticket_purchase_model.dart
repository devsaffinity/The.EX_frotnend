import 'package:flutter/material.dart';

class TicketPurchaseModel {
  final String title;
  final String availability;
  final String price;
  final String description;
  final Color backgroundColor;
  final Color borderColor;
  final Color priceColor;
  final Color iconBackgroundColor;
  final Color availabilityDotColor;
  final String iconPath;

  const TicketPurchaseModel({
    required this.title,
    required this.availability,
    required this.price,
    required this.description,
    required this.backgroundColor,
    required this.borderColor,
    required this.priceColor,
    required this.iconBackgroundColor,
    required this.availabilityDotColor,
    required this.iconPath,
  });
}
