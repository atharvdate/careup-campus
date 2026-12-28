import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class IncidentActionFooter extends StatelessWidget {
  final VoidCallback? onLiveStatusPressed;
  final VoidCallback? onCallNursePressed;

  const IncidentActionFooter({
    super.key,
    this.onLiveStatusPressed,
    this.onCallNursePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 152,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.borderGray, width: 1)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 30),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 47,
              child: ElevatedButton(
                onPressed: onLiveStatusPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryTeal,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
                child: const Text('See live status'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: onCallNursePressed,
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.darkText,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  side: const BorderSide(
                    color: AppColors.borderGray,
                    width: 1.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    height: 1,
                  ),
                ),
                child: const Text('Call the school nurse'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
