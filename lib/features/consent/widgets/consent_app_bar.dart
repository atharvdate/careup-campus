import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';

class ConsentAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String childName;
  final String schoolName;

  const ConsentAppBar({
    super.key,
    required this.childName,
    required this.schoolName,
  });

  @override
  Size get preferredSize => const Size.fromHeight(110);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 109,
      backgroundColor: AppColors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 0,
      title: Row(
        children: [
          // Back Button
          IconButton(
            onPressed: () => Navigator.maybePop(context),
            padding: const EdgeInsets.only(left: 9),
            constraints: const BoxConstraints(minWidth: 42, minHeight: 48),
            icon: const Icon(
              Icons.arrow_back_ios_new,
              size: 18,
              color: Color(0xFF0F2530),
            ),
          ),

          const SizedBox(width: 4),

          // Header Information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  childName.toUpperCase(),
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    height: 1,
                    letterSpacing: 0.72,
                    color: const Color(0xFF0B7A75),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'Consent needed',
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                    color: const Color(0xFF0F2530),
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  'Requested by $schoolName',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    height: 1.35,
                    color: const Color(0xFF5B6F78),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: AppColors.border),
      ),
    );
  }
}
