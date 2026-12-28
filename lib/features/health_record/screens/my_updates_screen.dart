import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/alert_row.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/info_banner.dart';
import '../../../core/widgets/primary_footer_button.dart';
import '../../../core/widgets/screen_header.dart';
import '../widgets/timeline_step.dart';
import 'child_health_record_screen.dart';
import 'update_health_info_screen.dart';

class MyUpdatesScreen extends StatelessWidget {
  const MyUpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              eyebrow: 'OMAR KHALID',
              title: 'My updates',
              subtitle: 'Changes you sent to the school nurse',
              onBack: () => Navigator.pop(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderGray),
                    ),
                    child: const Column(
                      children: [
                        AlertRow(
                          icon: AppIconType.clock,
                          iconBg: AppColors.softOrange,
                          iconColor: AppColors.alertOrange,
                          title: 'Hay fever — cetirizine daily',
                          subtitle: 'Sent today 18:40 · Nurse Huda will review',
                          tagText: 'Pending',
                          tagBg: AppColors.softOrange,
                          tagColor: AppColors.alertOrange,
                        ),
                        Divider(height: 20, color: AppColors.borderGray),
                        AlertRow(
                          icon: AppIconType.help,
                          iconBg: AppColors.softBlue,
                          iconColor: AppColors.infoBlue,
                          title: 'Inhaler dose change',
                          subtitle: 'Nurse asked: “Please upload the new prescription.”',
                          tagText: 'Needs info',
                          tagBg: AppColors.softBlue,
                          tagColor: AppColors.infoBlue,
                        ),
                        Divider(height: 20, color: AppColors.borderGray),
                        AlertRow(
                          icon: AppIconType.check,
                          iconBg: AppColors.softTeal,
                          iconColor: AppColors.primaryTeal,
                          title: 'Allergy: penicillin',
                          subtitle: 'Approved 12 Oct · shown to responders',
                          tagText: 'Approved',
                          tagBg: AppColors.softTeal,
                          tagColor: AppColors.primaryTeal,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderGray),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'What happens next',
                          textHeightBehavior: AppTextStyles.tightHeight,
                          style: AppTextStyles.sectionTitle(),
                        ),
                        const SizedBox(height: 12),
                        const TimelineStep(
                          dotColor: AppColors.primaryTeal,
                          timeLabel: '18:40',
                          description: 'You sent the update',
                        ),
                        const SizedBox(height: 12),
                        const TimelineStep(
                          dotColor: AppColors.alertOrange,
                          timeLabel: 'Next',
                          description:
                              'Nurse checks it, usually within one school day',
                        ),
                        const SizedBox(height: 12),
                        const TimelineStep(
                          dotColor: AppColors.infoBlue,
                          timeLabel: 'Then',
                          description:
                              'Shown on Omar’s record and to responders',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () => Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ChildHealthRecordScreen(
                          isHayFeverVerified: true,
                        ),
                      ),
                      (route) => route.isFirst,
                    ),
                    child: const InfoBanner(
                      icon: AppIconType.bell,
                      title: 'You’ll be notified',
                      body:
                          'When the nurse approves or needs more information.',
                    ),
                  ),
                ],
              ),
            ),
            PrimaryFooterButton(
              label: 'Upload the new prescription',
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => const UpdateHealthInfoScreen(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
