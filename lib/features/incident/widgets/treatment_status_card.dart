import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';

class TreatmentStatusCard extends StatelessWidget {
  const TreatmentStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 155,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderGray, width: 1),
      ),
      child: Column(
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
                  Icons.favorite_border,
                  color: AppColors.primaryTeal,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Being treated',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    height: 1,
                    color: AppColors.darkText,
                  ),
                ),
              ),
              Container(
                height: 23,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.softOrange,
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: Text(
                  'In progress',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    height: 1,
                    color: AppColors.alertOrange,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          const _TreatmentDetailRow(label: 'With', value: 'Nurse Huda'),
          const SizedBox(height: 10),

          const _TreatmentDetailRow(label: 'Location', value: 'School clinic'),
          const SizedBox(height: 10),

          const _TreatmentDetailRow(
            label: 'Doctor',
            value: 'Video consult started',
          ),
        ],
      ),
    );
  }
}

class _TreatmentDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _TreatmentDetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              height: 1,
              color: AppColors.mutedText,
            ),
          ),
        ),
        Text(
          value,
          textAlign: TextAlign.right,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            height: 1,
            color: AppColors.darkText,
          ),
        ),
      ],
    );
  }
}
