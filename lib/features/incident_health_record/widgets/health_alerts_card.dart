import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import 'health_alert_row.dart';

class HealthAlertsCard extends StatelessWidget {
  const HealthAlertsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 143,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderGray, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const HealthAlertRow(
            title: 'Asthma',
            subtitle: 'Inhaler at school clinic',
            iconBackground: AppColors.softRed,
            iconColor: AppColors.criticalRed,
            badgeBackground: AppColors.softRed,
          ),

          const SizedBox(
            height: 1,
            child: ColoredBox(color: AppColors.borderGray),
          ),

          const HealthAlertRow(
            title: 'Allergy: penicillin',
            subtitle: 'Shown to responders',
            iconBackground: AppColors.softOrange,
            iconColor: AppColors.alertOrange,
            badgeBackground: AppColors.softOrange,
          ),
        ],
      ),
    );
  }
}
