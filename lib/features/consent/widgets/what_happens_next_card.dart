import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';

class WhatHappensNextCard extends StatelessWidget {
  const WhatHappensNextCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Card Heading
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: const BoxDecoration(
                      color: AppColors.healthStatusBackground,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.calendar_month_outlined,
                      size: 20,
                      color: AppColors.primary,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      'What happens next',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        height: 1,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const _InformationRow(
                label: 'Vaccination day',
                value: 'Sun 15 Nov',
              ),

              const SizedBox(height: 12),

              const _InformationRow(
                label: 'Given by',
                value: 'Ministry health team',
              ),

              const SizedBox(height: 12),

              const _InformationRow(
                label: "You'll be told",
                value: "When it's given",
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        Text(
          'Changed your mind? You can withdraw until the day before.',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.45,
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }
}

class _InformationRow extends StatelessWidget {
  final String label;
  final String value;

  const _InformationRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              height: 1,
              color: AppColors.secondaryText,
            ),
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          flex: 5,
          child: Text(
            value,
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1,
              color: AppColors.primaryText,
            ),
          ),
        ),
      ],
    );
  }
}
