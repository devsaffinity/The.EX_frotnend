import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class HomeSearchBar extends StatelessWidget {
  final String hintText;

  const HomeSearchBar({super.key, required this.hintText});

  @override
  Widget build(BuildContext context) {
    final double w = context.screenWidth;
    final double h = context.screenHeight;

    return Container(
      height: h * 0.05,
      padding: EdgeInsets.symmetric(horizontal: w * 0.04),
      decoration: BoxDecoration(
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: context.palette.border.withValues(alpha: 0.6),
          width: 1,
        ),
      ),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.search_rounded,
            color: AppColors.softText,
            size: w * 0.043,
          ),
          SizedBox(width: w * 0.025),
          Expanded(
            child: AppTextWidget(
              hintText,
              fontSize: (w * 0.027).clamp(11.0, 14.0),
              color: AppColors.softText,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
