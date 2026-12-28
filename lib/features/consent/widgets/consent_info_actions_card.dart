import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';

class ConsentInfoActionsCard extends StatelessWidget {
  final VoidCallback? onInformationTap;
  final VoidCallback? onNurseTap;

  const ConsentInfoActionsCard({
    super.key,
    this.onInformationTap,
    this.onNurseTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 99,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        children: [
          // Read Information Sheet
          Expanded(
            child: _ActionRow(
              icon: Icons.insert_drive_file_outlined,
              title: 'Read the information sheet',
              onTap: onInformationTap,
            ),
          ),

          const Divider(height: 1, thickness: 1, color: AppColors.border),

          // Ask the Nurse
          Expanded(
            child: _ActionRow(
              icon: Icons.chat_bubble_outline,
              title: 'Ask the nurse a question',
              onTap: onNurseTap,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const _ActionRow({required this.icon, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),

          const SizedBox(width: 16),

          Expanded(
            child: Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                height: 1,
                color: const Color(0xFF0F2530),
              ),
            ),
          ),

          const Icon(
            Icons.chevron_right,
            size: 20,
            color: AppColors.secondaryText,
          ),
        ],
      ),
    );
  }
}
