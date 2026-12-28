import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class VitalBox extends StatelessWidget {
  final String value;
  final String label;
  final Color valueColor;

  const VitalBox({
    super.key,
    required this.value,
    required this.label,
    this.valueColor = AppColors.darkText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            textHeightBehavior: AppTextStyles.tightHeight,
            style: GoogleFonts.inter(
              fontSize: 20,
              height: 24 / 20,
              fontWeight: FontWeight.w700,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textHeightBehavior: AppTextStyles.tightHeight,
            style: AppTextStyles.caption(),
          ),
        ],
      ),
    );
  }
}
