import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';

class ConsentRecordedAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String childName;

  const ConsentRecordedAppBar({super.key, required this.childName});

  @override
  Size get preferredSize => const Size.fromHeight(90);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 90,
      backgroundColor: AppColors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleSpacing: 20,
      title: Column(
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
          const SizedBox(height: 6),
          Text(
            'Consent recorded',
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              height: 1.2,
              color: const Color(0xFF0F2530),
            ),
          ),
        ],
      ),
    );
  }
}
