import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';

class ConsentSuccessBanner extends StatelessWidget {
  final String signedDate;

  const ConsentSuccessBanner({super.key, this.signedDate = '9 Nov 18:52'});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 69,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.healthStatusBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primary, width: 1),
      ),
      child: Row(
        children: [
          // Success Check Icon
          const Icon(Icons.check, size: 24, color: AppColors.primary),

          const SizedBox(width: 12),

          // Success Information
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'You approved the flu vaccine',
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'Signed with OTP · $signedDate',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                    color: AppColors.primaryText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
