import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class TimelineStep extends StatelessWidget {
  final Color dotColor;
  final String timeLabel;
  final String description;

  const TimelineStep({
    super.key,
    required this.dotColor,
    required this.timeLabel,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 50,
          child: Text(
            timeLabel,
            textHeightBehavior: AppTextStyles.tightHeight,
            style: AppTextStyles.caption(
              color: AppColors.mutedText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            description,
            textHeightBehavior: AppTextStyles.tightHeight,
            style: AppTextStyles.body(),
          ),
        ),
      ],
    );
  }
}
