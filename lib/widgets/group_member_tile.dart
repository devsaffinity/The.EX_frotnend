import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class GroupMemberTile extends StatelessWidget {
  final String initials;
  final String name;
  final String role;
  final Color avatarColor;
  final Color avatarTextColor;
  final bool isOnline;

  const GroupMemberTile({
    super.key,
    required this.initials,
    required this.name,
    required this.role,
    required this.avatarColor,
    required this.avatarTextColor,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.hp(0.016)),
      child: Row(
        children: <Widget>[
          Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Container(
                width: context.wp(0.078),
                height: context.wp(0.078),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: avatarColor,
                ),
                child: Center(
                  child: AppTextWidget(
                    initials,
                    fontSize: context.sp(0.0265),
                    color: avatarTextColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (isOnline)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: context.wp(0.022),
                    height: context.wp(0.022),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.successGreen,
                      border: Border.all(
                        color: context.palette.surface,
                        width: context.wp(0.004),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: context.wp(0.032)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AppTextWidget(
                  name,
                  fontSize: context.sp(0.033),
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(height: context.hp(0.0025)),
                AppTextWidget(
                  role,
                  fontSize: context.sp(0.027),
                  color: context.palette.textSecondary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
