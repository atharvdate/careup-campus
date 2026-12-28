import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

class ScreenHeader extends StatelessWidget {
  final String eyebrow;
  final Color eyebrowColor;
  final String title;
  final String? subtitle;
  final VoidCallback? onBack;

  const ScreenHeader({
    super.key,
    required this.eyebrow,
    this.eyebrowColor = AppColors.primaryTeal,
    required this.title,
    this.subtitle,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    const tightHeight = TextHeightBehavior(
      applyHeightToFirstAscent: false,
      applyHeightToLastDescent: false,
    );

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(onBack != null ? 8 : 20, 6, 20, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (onBack != null) ...[
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 18,
                color: AppColors.darkText,
              ),
              onPressed: onBack,
            ),
            const SizedBox(width: 4),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  eyebrow.toUpperCase(),
                  textHeightBehavior: tightHeight,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    height: 15 / 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.72,
                    color: eyebrowColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  textHeightBehavior: tightHeight,
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    height: 26 / 22,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                    color: AppColors.darkText,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    textHeightBehavior: tightHeight,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      height: 1.4,
                      fontWeight: FontWeight.w400,
                      color: AppColors.mutedText,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
