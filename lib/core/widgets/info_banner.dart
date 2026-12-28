import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'app_icon.dart';

class InfoBanner extends StatelessWidget {
  final AppIconType icon;
  final String title;
  final String body;
  final Color backgroundColor;
  final Color borderColor;
  final Color accentColor;

  const InfoBanner({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.backgroundColor = AppColors.softBlue,
    this.borderColor = AppColors.infoBlue,
    this.accentColor = AppColors.infoBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          AppIcon(type: icon, color: accentColor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  textHeightBehavior: AppTextStyles.tightHeight,
                  style: AppTextStyles.bannerTitle(color: accentColor),
                ),
                const SizedBox(height: 3),
                Text(
                  body,
                  textHeightBehavior: AppTextStyles.tightHeight,
                  style: AppTextStyles.caption(color: AppColors.darkText),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
