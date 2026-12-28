import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_icon.dart';

class ChildCard extends StatelessWidget {
  final String name;
  final String subtitle;
  final Color borderColor;
  final Color avatarBg;
  final Color avatarIconColor;
  final Color bannerBg;
  final Color bannerBorder;
  final AppIconType bannerIcon;
  final String bannerTitle;
  final String bannerSubtitle;
  final VoidCallback onTap;

  const ChildCard({
    super.key,
    required this.name,
    required this.subtitle,
    required this.borderColor,
    required this.avatarBg,
    required this.avatarIconColor,
    required this.bannerBg,
    required this.bannerBorder,
    required this.bannerIcon,
    required this.bannerTitle,
    required this.bannerSubtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundColor: avatarBg,
                  child: AppIcon(
                    type: AppIconType.user,
                    size: 18,
                    color: avatarIconColor,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  name,
                  textHeightBehavior: AppTextStyles.tightHeight,
                  style: AppTextStyles.sectionTitle(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              subtitle,
              textHeightBehavior: AppTextStyles.tightHeight,
              style: AppTextStyles.body(color: AppColors.mutedText),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: bannerBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: bannerBorder),
              ),
              child: Row(
                children: [
                  AppIcon(type: bannerIcon, color: bannerBorder, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bannerTitle,
                          textHeightBehavior: AppTextStyles.tightHeight,
                          style: AppTextStyles.bannerTitle(color: bannerBorder),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          bannerSubtitle,
                          textHeightBehavior: AppTextStyles.tightHeight,
                          style: AppTextStyles.caption(
                            color: AppColors.darkText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
