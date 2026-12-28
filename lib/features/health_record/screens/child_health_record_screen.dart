import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/alert_row.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/primary_footer_button.dart';
import '../../../core/widgets/screen_header.dart';
import '../widgets/vital_box.dart';
import 'my_updates_screen.dart';
import 'update_health_info_screen.dart';
import 'vaccinations_screen.dart';

class ChildHealthRecordScreen extends StatelessWidget {
  final bool? isHayFeverVerified;

  const ChildHealthRecordScreen({super.key, this.isHayFeverVerified = false});

  @override
  Widget build(BuildContext context) {
    final verified = isHayFeverVerified ?? false;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              eyebrow: 'HEALTH RECORD',
              title: 'Omar Khalid',
              subtitle: 'Grade 7C · Blood group O+',
              onBack: () => Navigator.pop(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Row(
                    children: [
                      Expanded(
                        child: VitalBox(value: '154 cm', label: 'Height'),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: VitalBox(value: '44 kg', label: 'Weight'),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: VitalBox(
                          value: '18.6',
                          label: 'BMI',
                          valueColor: AppColors.primaryTeal,
                        ),
                      ),
                    ],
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
                          'Alerts shown to responders',
                          textHeightBehavior: AppTextStyles.tightHeight,
                          style: AppTextStyles.sectionTitle(),
                        ),
                        const SizedBox(height: 10),
                        const AlertRow(
                          icon: AppIconType.alert,
                          iconBg: AppColors.softRed,
                          iconColor: AppColors.criticalRed,
                          title: 'Asthma',
                          subtitle: 'Salbutamol inhaler kept at clinic',
                          tagText: 'Alert',
                          tagBg: AppColors.softRed,
                          tagColor: AppColors.criticalRed,
                        ),
                        const Divider(height: 20, color: AppColors.borderGray),
                        const AlertRow(
                          icon: AppIconType.alert,
                          iconBg: AppColors.softOrange,
                          iconColor: AppColors.alertOrange,
                          title: 'Allergy: penicillin',
                          subtitle: 'Added by parent · verified by nurse',
                          tagText: 'Alert',
                          tagBg: AppColors.softOrange,
                          tagColor: AppColors.alertOrange,
                        ),
                        const Divider(height: 20, color: AppColors.borderGray),
                        AlertRow(
                          icon: verified
                              ? AppIconType.check
                              : AppIconType.clock,
                          iconBg: verified
                              ? AppColors.softTeal
                              : AppColors.softOrange,
                          iconColor: verified
                              ? AppColors.primaryTeal
                              : AppColors.alertOrange,
                          title: 'Hay fever — cetirizine daily',
                          subtitle: verified
                              ? 'Added by parent · verified by nurse'
                              : 'Added by you · waiting for nurse review',
                          tagText: verified ? 'Verified' : 'Pending',
                          tagBg: verified
                              ? AppColors.softTeal
                              : AppColors.softOrange,
                          tagColor: verified
                              ? AppColors.primaryTeal
                              : AppColors.alertOrange,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Material(
                    color: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: AppColors.borderGray),
                    ),
                    child: Column(
                      children: [
                        _NavigationLinkRow(
                          icon: AppIconType.vaccine,
                          title: 'Vaccinations & screening',
                          trailingText: '8 records',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const VaccinationsScreen(),
                            ),
                          ),
                        ),
                        const Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: AppColors.borderGray,
                        ),
                        _NavigationLinkRow(
                          icon: AppIconType.clock,
                          title: 'My updates',
                          trailingText: verified ? '0 pending' : '1 pending',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MyUpdatesScreen(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            PrimaryFooterButton(
              label: 'Update health info',
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const UpdateHealthInfoScreen(),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        selectedIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.popUntil(context, (route) => route.isFirst);
          }
        },
      ),
    );
  }
}

class _NavigationLinkRow extends StatelessWidget {
  final AppIconType icon;
  final String title;
  final String trailingText;
  final VoidCallback onTap;

  const _NavigationLinkRow({
    required this.icon,
    required this.title,
    required this.trailingText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            AppIcon(type: icon, color: AppColors.primaryTeal, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                textHeightBehavior: AppTextStyles.tightHeight,
                style: AppTextStyles.cardTitle(),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              trailingText,
              textHeightBehavior: AppTextStyles.tightHeight,
              style: AppTextStyles.caption(),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: AppColors.mutedText,
            ),
          ],
        ),
      ),
    );
  }
}
