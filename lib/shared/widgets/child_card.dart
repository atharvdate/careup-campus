import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../models/child_model.dart';
import 'status_badge.dart';

class ChildCard extends StatelessWidget {
  final ChildModel child;
  final VoidCallback? onConsentTap;

  const ChildCard({super.key, required this.child, this.onConsentTap});

  @override
  Widget build(BuildContext context) {
    final bool needsConsent = child.status == ChildHealthStatus.consentNeeded;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: needsConsent ? AppColors.warning : AppColors.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Child Profile and Name
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: needsConsent
                      ? AppColors.warningBackground
                      : AppColors.healthStatusBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person_outline,
                  color: needsConsent ? AppColors.warning : AppColors.primary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Text(child.name, style: AppTextStyles.childName),
            ],
          ),

          const SizedBox(height: 8),

          // Grade and School Details
          Text(
            '${child.grade} · ${child.school}',
            style: AppTextStyles.schoolDetails,
          ),

          const SizedBox(height: 12),

          // Health Status
          GestureDetector(
            onTap: needsConsent ? onConsentTap : null,
            child: StatusBadge(
              status: child.status,
              subtitle: child.statusSubtitle,
            ),
          ),
        ],
      ),
    );
  }
}
