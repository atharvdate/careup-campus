import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTextStyles {
  static const TextHeightBehavior tightHeight = TextHeightBehavior(
    applyHeightToFirstAscent: false,
    applyHeightToLastDescent: false,
  );

  static TextStyle eyebrow({Color color = AppColors.primaryTeal}) =>
      GoogleFonts.inter(
        fontSize: 12,
        height: 15 / 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.72,
        color: color,
      );

  static TextStyle pageTitle({Color color = AppColors.darkText}) =>
      GoogleFonts.inter(
        fontSize: 22,
        height: 26 / 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: color,
      );

  static TextStyle sectionTitle({Color color = AppColors.darkText}) =>
      GoogleFonts.inter(
        fontSize: 16,
        height: 19 / 16,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle cardTitle({Color color = AppColors.darkText}) =>
      GoogleFonts.inter(
        fontSize: 15,
        height: 18 / 15,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle bannerTitle({required Color color}) => GoogleFonts.inter(
    fontSize: 15,
    height: 18 / 15,
    fontWeight: FontWeight.w700,
    color: color,
  );

  static TextStyle body({
    Color color = AppColors.darkText,
    FontWeight fontWeight = FontWeight.w400,
  }) => GoogleFonts.inter(
    fontSize: 14,
    height: 1.45,
    fontWeight: fontWeight,
    color: color,
  );

  static TextStyle caption({
    Color color = AppColors.mutedText,
    FontWeight fontWeight = FontWeight.w400,
  }) => GoogleFonts.inter(
    fontSize: 13,
    height: 1.4,
    fontWeight: fontWeight,
    color: color,
  );

  static TextStyle badge({required Color color}) => GoogleFonts.inter(
    fontSize: 12,
    height: 14 / 12,
    fontWeight: FontWeight.w600,
    color: color,
  );

  static TextStyle button({Color color = Colors.white}) => GoogleFonts.inter(
    fontSize: 16,
    height: 19 / 16,
    fontWeight: FontWeight.w600,
    color: color,
  );

  static TextStyle navLabel({required bool isSelected}) => GoogleFonts.inter(
    fontSize: 11,
    height: 13 / 11,
    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
    color: isSelected ? AppColors.primaryTeal : AppColors.mutedText,
  );
}
