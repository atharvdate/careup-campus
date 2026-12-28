import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/alert_row.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/screen_header.dart';
import '../../../core/widgets/secondary_outline_button.dart';

class VaccinationsScreen extends StatelessWidget {
  const VaccinationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              eyebrow: 'OMAR KHALID',
              title: 'Vaccinations & screening',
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Vaccinations',
                          textHeightBehavior: AppTextStyles.tightHeight,
                          style: AppTextStyles.sectionTitle(),
                        ),
                        const SizedBox(height: 10),
                        const AlertRow(
                          icon: AppIconType.check,
                          iconBg: AppColors.softTeal,
                          iconColor: AppColors.primaryTeal,
                          title: 'MMR (2nd dose)',
                          subtitle: 'Given Sep 2019',
                          tagText: 'Done',
                          tagBg: AppColors.softTeal,
                          tagColor: AppColors.primaryTeal,
                        ),
                        const Divider(height: 20, color: AppColors.borderGray),
                        const AlertRow(
                          icon: AppIconType.check,
                          iconBg: AppColors.softTeal,
                          iconColor: AppColors.primaryTeal,
                          title: 'Meningococcal ACWY',
                          subtitle: 'Given Sep 2025',
                          tagText: 'Done',
                          tagBg: AppColors.softTeal,
                          tagColor: AppColors.primaryTeal,
                        ),
                        const Divider(height: 20, color: AppColors.borderGray),
                        const AlertRow(
                          icon: AppIconType.clock,
                          iconBg: AppColors.softOrange,
                          iconColor: AppColors.alertOrange,
                          title: 'HPV',
                          subtitle: 'School campaign · Jan 2027',
                          tagText: 'Due',
                          tagBg: AppColors.softOrange,
                          tagColor: AppColors.alertOrange,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Screening',
                          textHeightBehavior: AppTextStyles.tightHeight,
                          style: AppTextStyles.sectionTitle(),
                        ),
                        const SizedBox(height: 10),
                        const AlertRow(
                          icon: AppIconType.check,
                          iconBg: AppColors.softTeal,
                          iconColor: AppColors.primaryTeal,
                          title: 'Vision',
                          subtitle: '6/6 · Oct 2026',
                          tagText: 'Normal',
                          tagBg: AppColors.softTeal,
                          tagColor: AppColors.primaryTeal,
                        ),
                        const Divider(height: 20, color: AppColors.borderGray),
                        const AlertRow(
                          icon: AppIconType.alert,
                          iconBg: AppColors.softOrange,
                          iconColor: AppColors.alertOrange,
                          title: 'Dental',
                          subtitle: 'Check-up advised · Oct 2026',
                          tagText: 'Advice',
                          tagBg: AppColors.softOrange,
                          tagColor: AppColors.alertOrange,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppColors.borderGray)),
              ),
              child: SecondaryOutlineButton(
                label: 'Download vaccination certificate',
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
