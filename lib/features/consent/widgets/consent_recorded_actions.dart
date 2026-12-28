import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';

class ConsentRecordedActions extends StatelessWidget {
  final VoidCallback? onBackToHome;
  final VoidCallback? onWithdrawConsent;

  const ConsentRecordedActions({
    super.key,
    this.onBackToHome,
    this.onWithdrawConsent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 152,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 30),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Column(
        children: [
          // Back to Home Button
          SizedBox(
            width: double.infinity,
            height: 47,
            child: ElevatedButton(
              onPressed: onBackToHome ?? () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Back to home',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  height: 1,
                  color: AppColors.white,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Withdraw Consent Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed: onWithdrawConsent ?? () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryText,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                side: const BorderSide(color: AppColors.border, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Withdraw consent',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  height: 1,
                  color: AppColors.primaryText,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
