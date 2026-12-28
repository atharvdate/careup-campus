import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';

class PickupInfoCard extends StatelessWidget {
  const PickupInfoCard({super.key});

  Widget _detailRow(String label, String value) {
    return SizedBox(
      width: 322,
      height: 17,
      child: Row(
        children: [
          SizedBox(
            width: 176,
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14,
                height: 1,
                fontWeight: FontWeight.w400,
                color: AppColors.mutedText,
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 138,
            child: Text(
              value,
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 14,
                height: 1,
                fontWeight: FontWeight.w600,
                color: AppColors.darkText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 126,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderGray, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: AppColors.softTeal,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.location_on_outlined,
                  size: 20,
                  color: AppColors.primaryTeal,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Pick-up',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  height: 1,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _detailRow('Where', 'School clinic, Gate 2'),
          const SizedBox(height: 8),
          _detailRow('Ask for', 'Nurse Huda'),
        ],
      ),
    );
  }
}
