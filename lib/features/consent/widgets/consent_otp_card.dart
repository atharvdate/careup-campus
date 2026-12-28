import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';

class ConsentOtpCard extends StatelessWidget {
  final String mobileNumber;

  const ConsentOtpCard({super.key, this.mobileNumber = '+966 5•• ••• 214'});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Sign With Heading
        Text(
          'Sign with',
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            height: 1,
            color: AppColors.secondaryText,
          ),
        ),

        const SizedBox(height: 10),

        // OTP Card
        Container(
          width: double.infinity,
          height: 51,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.shield_outlined,
                size: 20,
                color: AppColors.secondaryText,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  'OTP to $mobileNumber',
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                    color: AppColors.primaryText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
