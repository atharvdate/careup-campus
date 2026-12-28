import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/screen_header.dart';
import 'allow_alerts_screen.dart';

class LinkChildrenScreen extends StatelessWidget {
  const LinkChildrenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvasBg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenHeader(
              eyebrow: 'WELCOME, NOURA',
              title: 'Your children',
              subtitle: 'Found in school records',
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.softTeal,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.primaryTeal),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Icon(
                              Icons.check_rounded,
                              color: AppColors.primaryTeal,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Matched with your mobile number',
                                  style: AppTextStyles.cardTitle(
                                    color: AppColors.primaryTeal,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  'These children list this number for their guardian.',
                                  style: AppTextStyles.caption(
                                    color: AppColors.darkText,
                                  ).copyWith(fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderGray),
                      ),
                      child: const Column(
                        children: [
                          _LinkedChildRow(
                            initials: 'OK',
                            name: 'Omar Khalid',
                            details: 'Grade 7C · Al Noor Boys School',
                          ),
                          Divider(
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                            color: AppColors.borderGray,
                          ),
                          _LinkedChildRow(
                            initials: 'LK',
                            name: 'Lama Khalid',
                            details: 'Grade 3A · Al Yasmin Girls School',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Child missing? Ask the school to add you as\nguardian.',
                      style: AppTextStyles.body(color: const Color(0xFF5B6F78))
                          .copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            height: 1.45,
                            letterSpacing: 0,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppColors.borderGray)),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AllowAlertsScreen(),
                      ),
                    );
                  },
                  child: const Text('Continue'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LinkedChildRow extends StatelessWidget {
  final String initials;
  final String name;
  final String details;

  const _LinkedChildRow({
    required this.initials,
    required this.name,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.softTeal,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                initials,
                style: AppTextStyles.cardTitle(color: AppColors.primaryTeal),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.cardTitle().copyWith(fontSize: 15),
                ),
                const SizedBox(height: 3),
                Text(
                  details,
                  style: AppTextStyles.caption(color: AppColors.mutedText)
                      .copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.softTeal,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Linked',
              style: AppTextStyles.caption(color: AppColors.primaryTeal)
                  .copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
