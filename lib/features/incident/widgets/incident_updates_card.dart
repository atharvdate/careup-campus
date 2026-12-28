import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class IncidentUpdatesCard extends StatelessWidget {
  const IncidentUpdatesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 177,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderGray, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Updates',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              height: 1,
              color: AppColors.darkText,
            ),
          ),
          SizedBox(height: 12),
          _IncidentTimelineRow(
            time: '10:12',
            description: 'Reported at the sports yard',
            color: AppColors.primaryTeal,
          ),
          SizedBox(height: 10),
          _IncidentTimelineRow(
            time: '10:15',
            description: 'Nurse arrived',
            color: AppColors.primaryTeal,
          ),
          SizedBox(height: 10),
          _IncidentTimelineRow(
            time: '10:17',
            description: 'Consent requested',
            color: AppColors.alertOrange,
          ),
          SizedBox(height: 10),
          _IncidentTimelineRow(
            time: '10:22',
            description: 'Doctor joined by video',
            color: AppColors.iconPurple,
          ),
        ],
      ),
    );
  }
}

class _IncidentTimelineRow extends StatelessWidget {
  final String time;
  final String description;
  final Color color;

  const _IncidentTimelineRow({
    required this.time,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 19,
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 62,
            child: Text(
              time,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1,
                color: AppColors.mutedText,
              ),
            ),
          ),
          Expanded(
            child: Text(
              description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.35,
                color: AppColors.darkText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
