import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';

class HomeBottomNav extends StatelessWidget {
  final int currentIndex;
  final List<HomeBottomNavItemData> items;
  final ValueChanged<int> onTap;

  const HomeBottomNav({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        context.wp(0.025),
        context.hp(0.008),
        context.wp(0.025),
        context.hp(0.01),
      ),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Color(0x0F101840),
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List<Widget>.generate(items.length, (int index) {
            final bool isSelected = currentIndex == index;
            final HomeBottomNavItemData item = items[index];
            return Expanded(
              child: InkWell(
                onTap: () => onTap(index),
                borderRadius: BorderRadius.circular(14),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: context.hp(0.006)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      SvgPicture.asset(
                        item.iconPath,
                        width: context.wp(0.04),
                        height: context.wp(0.04),
                        colorFilter: ColorFilter.mode(
                          isSelected
                              ? AppColors.actionNavy
                              : const Color(0xFFC8CCD2),
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(height: context.hp(0.004)),
                      AppTextWidget(
                        item.label,
                        fontSize: context.sp(0.0195),
                        fontWeight: isSelected
                            ? FontWeight.w500
                            : FontWeight.w400,
                        color: isSelected
                            ? AppColors.actionNavy
                            : const Color(0xFFC8CCD2),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class HomeBottomNavItemData {
  final String iconPath;
  final String label;

  const HomeBottomNavItemData({required this.iconPath, required this.label});
}
