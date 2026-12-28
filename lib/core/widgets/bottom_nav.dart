import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_icon.dart';

class BottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onTap;

  const BottomNav({super.key, required this.selectedIndex, this.onTap});

  @override
  Widget build(BuildContext context) {
    final items = [
      (AppIconType.home, 'Home'),
      (AppIconType.file, 'Health record'),
      (AppIconType.chat, 'Assistant'),
      (AppIconType.user, 'Profile'),
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 28),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.borderGray)),
      ),
      child: Row(
        children: List.generate(items.length, (index) {
          final isSelected = index == selectedIndex;
          final color = isSelected
              ? AppColors.primaryTeal
              : AppColors.mutedText;
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap?.call(index),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(type: items[index].$1, size: 22, color: color),
                  const SizedBox(height: 4),
                  Text(
                    items[index].$2,
                    textHeightBehavior: AppTextStyles.tightHeight,
                    style: AppTextStyles.navLabel(isSelected: isSelected),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
