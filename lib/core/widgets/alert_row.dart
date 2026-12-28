import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';
import 'app_icon.dart';

class AlertRow extends StatelessWidget {
  final AppIconType icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String tagText;
  final Color tagBg;
  final Color tagColor;

  const AlertRow({
    super.key,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.tagText,
    required this.tagBg,
    required this.tagColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: iconBg,
          child: AppIcon(type: icon, size: 20, color: iconColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                textHeightBehavior: AppTextStyles.tightHeight,
                style: AppTextStyles.cardTitle(),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                textHeightBehavior: AppTextStyles.tightHeight,
                style: AppTextStyles.caption(),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: tagBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            tagText,
            textHeightBehavior: AppTextStyles.tightHeight,
            style: AppTextStyles.badge(color: tagColor),
          ),
        ),
      ],
    );
  }
}
