import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';

class HealthRecordHeader extends StatelessWidget {
  final double topPadding;

  const HealthRecordHeader({super.key, required this.topPadding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: topPadding + 106,
      padding: EdgeInsets.fromLTRB(20, topPadding, 20, 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.borderGray, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'HEALTH RECORD',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 1,
              letterSpacing: 0.72,
              color: AppColors.primaryTeal,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Omar Khalid',
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              height: 1.2,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Grade 7C · Blood group O+',
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              height: 1.35,
              color: AppColors.mutedText,
            ),
          ),
        ],
      ),
    );
  }
}
