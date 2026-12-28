import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../models/child_model.dart';

class StatusBadge extends StatelessWidget {
  final ChildHealthStatus status;
  final String subtitle;

  const StatusBadge({super.key, required this.status, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final bool isWarning = status == ChildHealthStatus.consentNeeded;

    final Color badgeColor = isWarning ? AppColors.warning : AppColors.primary;

    final Color badgeBackground = isWarning
        ? AppColors.warningBackground
        : AppColors.healthStatusBackground;

    final String badgeIcon = isWarning
        ? 'assets/images/warning.png'
        : 'assets/images/check.png';

    final String title = isWarning ? 'Vaccine consent needed' : 'All good';

    return Container(
      width: double.infinity,
      height: 69,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: badgeBackground,
        border: Border.all(color: badgeColor, width: 1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Image.asset(badgeIcon, width: 22, height: 22, fit: BoxFit.contain),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: AppTextStyles.healthStatusTitle.copyWith(
                    color: badgeColor,
                  ),
                ),

                const SizedBox(height: 5),

                Text(subtitle, style: AppTextStyles.healthStatusSubtitle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
