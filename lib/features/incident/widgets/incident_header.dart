import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class IncidentHeader extends StatelessWidget {
  final double topPadding;

  const IncidentHeader({super.key, required this.topPadding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 125,
      color: AppColors.primaryTeal,
      padding: EdgeInsets.fromLTRB(20, topPadding + 2, 20, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'CAREUP CAMPUS',
            style: AppTextStyles.eyebrow(
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Omar is with the school nurse',
            style: AppTextStyles.pageTitle(color: Colors.white)
                .copyWith(fontSize: 21),
          ),
          const SizedBox(height: 6),
          Text(
            'Today 10:15 · Al Noor Boys School',
            style: AppTextStyles.caption(
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}
