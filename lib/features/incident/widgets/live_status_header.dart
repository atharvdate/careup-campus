import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class LiveStatusHeader extends StatelessWidget {
  final double topPadding;
  final VoidCallback? onBackPressed;

  const LiveStatusHeader({
    super.key,
    required this.topPadding,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 106,
      padding: EdgeInsets.fromLTRB(20, topPadding, 20, 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.borderGray, width: 1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 28,
            child: IconButton(
              onPressed: onBackPressed ?? () => Navigator.maybePop(context),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(
                Icons.chevron_left,
                color: AppColors.darkText,
                size: 28,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'OMAR · GRADE 7C',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    height: 1,
                    letterSpacing: 0.72,
                    color: AppColors.primaryTeal,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Live status',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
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
