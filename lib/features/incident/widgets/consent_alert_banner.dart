import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class ConsentAlertBanner extends StatelessWidget {
  const ConsentAlertBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 69,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.softOrange,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.alertOrange, width: 1),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.shield_outlined,
            color: AppColors.alertOrange,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Action needed: your consent',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1,
                    color: AppColors.alertOrange,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Nurse Huda asks to give Omar’s inhaler.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                    color: AppColors.darkText,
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
