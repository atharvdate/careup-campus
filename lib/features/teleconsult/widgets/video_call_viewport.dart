import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class VideoCallViewport extends StatelessWidget {
  final String selfLabel;
  final String doctorLabel;
  final bool isMuted;

  const VideoCallViewport({
    super.key,
    required this.selfLabel,
    required this.doctorLabel,
    required this.isMuted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.videoDarkBg,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Stack(
        children: [
          if (isMuted)
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.criticalRed,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Microphone muted',
                  textHeightBehavior: AppTextStyles.tightHeight,
                  style: AppTextStyles.badge(color: Colors.white),
                ),
              ),
            ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: 116,
              height: 146,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.mutedText,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.bottomLeft,
              child: Text(
                selfLabel,
                textHeightBehavior: AppTextStyles.tightHeight,
                style: AppTextStyles.badge(color: Colors.white),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: Row(
              children: [
                Container(
                  width: 9,
                  height: 9,
                  decoration: const BoxDecoration(
                    color: AppColors.criticalRed,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  doctorLabel,
                  textHeightBehavior: AppTextStyles.tightHeight,
                  style: AppTextStyles.cardTitle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
