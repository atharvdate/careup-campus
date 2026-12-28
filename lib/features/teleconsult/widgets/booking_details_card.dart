import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_icon.dart';

class BookingDetailsCard extends StatelessWidget {
  final String childName;
  final String reason;
  final String joinNote;

  const BookingDetailsCard({
    super.key,
    required this.childName,
    required this.reason,
    required this.joinNote,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 17,
                backgroundColor: AppColors.softTeal,
                child: AppIcon(
                  type: AppIconType.video,
                  size: 18,
                  color: AppColors.primaryTeal,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Details',
                textHeightBehavior: AppTextStyles.tightHeight,
                style: AppTextStyles.sectionTitle(),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _DetailRow(label: 'For', value: childName),
          const SizedBox(height: 12),
          _DetailRow(label: 'Reason', value: reason),
          const SizedBox(height: 12),
          _DetailRow(label: 'Join', value: joinNote),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          textHeightBehavior: AppTextStyles.tightHeight,
          style: AppTextStyles.body(color: AppColors.mutedText),
        ),
        Text(
          value,
          textHeightBehavior: AppTextStyles.tightHeight,
          style: AppTextStyles.body(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
