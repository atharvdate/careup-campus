import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/screen_header.dart';
import '../../assistant/screens/assistant_screen.dart';
import '../../auth/screens/quick_unlock_pin_screen.dart';
import '../../auth/screens/welcome_role_screen.dart';
import '../../health_record/screens/child_health_record_screen.dart';
import '../../home/screens/home_children_screen.dart';
import 'help_support.dart';
import 'language_screen.dart';
import 'linked_child.dart';
import 'notification_setting_screen.dart';
import 'privacy_data.dart';

class Page10 extends StatefulWidget {
  const Page10({super.key});

  @override
  State<Page10> createState() => _Page10State();
}

class _Page10State extends State<Page10> {
  String _selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvasBg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenHeader(
              eyebrow: 'NOURA KHALID',
              title: 'Profile',
              subtitle: 'Signed in with mobile OTP',
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _ProfileSectionCard(
                    heading: 'ACCOUNT',
                    children: [
                      _ProfileMenuRow(
                        icon: Icons.person_outline_rounded,
                        label: 'Linked children',
                        value: '2',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LinkedChildrenScreen(),
                          ),
                        ),
                      ),
                      _ProfileMenuRow(
                        icon: Icons.notifications_none_rounded,
                        label: 'Notifications',
                        value: 'Push + SMS',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const NotificationsScreen(),
                          ),
                        ),
                      ),
                      _ProfileMenuRow(
                        icon: Icons.language_rounded,
                        label: 'Language',
                        value: _selectedLanguage,
                        onTap: () async {
                          final result = await Navigator.push<String>(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LanguageScreen(),
                            ),
                          );
                          if (result != null && mounted) {
                            setState(() => _selectedLanguage = result);
                          }
                        },
                      ),
                      _ProfileMenuRow(
                        icon: Icons.lock_outline_rounded,
                        label: 'Quick unlock',
                        value: 'Face ID',
                        isLast: true,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const QuickUnlockPinScreen(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _ProfileSectionCard(
                    heading: 'MORE',
                    children: [
                      _ProfileMenuRow(
                        icon: Icons.shield_outlined,
                        label: 'Privacy & my data',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PrivacyDataScreen(),
                          ),
                        ),
                      ),
                      _ProfileMenuRow(
                        icon: Icons.help_outline_rounded,
                        label: 'Help & support',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HelpSupportScreen(),
                          ),
                        ),
                      ),
                      _ProfileMenuRow(
                        icon: Icons.logout_rounded,
                        label: 'Sign out',
                        color: const Color(0xFFC23B32),
                        isLast: true,
                        onTap: () => Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const WelcomeRoleScreen(),
                          ),
                          (route) => false,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        selectedIndex: 3,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const HomeChildrenScreen(),
              ),
              (route) => false,
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ChildHealthRecordScreen(),
              ),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AssistantScreen()),
            );
          }
        },
      ),
    );
  }
}

class _ProfileSectionCard extends StatelessWidget {
  final String heading;
  final List<Widget> children;

  const _ProfileSectionCard({required this.heading, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: AppTextStyles.eyebrow(color: AppColors.mutedText),
          ),
          const SizedBox(height: 4),
          ...children,
        ],
      ),
    );
  }
}

class _ProfileMenuRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? color;
  final bool isLast;
  final VoidCallback onTap;

  const _ProfileMenuRow({
    required this.icon,
    required this.label,
    this.value = '',
    this.color,
    this.isLast = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final rowColor = color ?? AppColors.darkText;
    final iconColor = color ?? AppColors.primaryTeal;

    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 13),
            child: Row(
              children: [
                Icon(icon, color: iconColor, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: AppTextStyles.body(color: rowColor)
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                ),
                if (value.isNotEmpty) ...[
                  Text(
                    value,
                    style: AppTextStyles.caption(color: AppColors.mutedText)
                        .copyWith(fontSize: 13),
                  ),
                  const SizedBox(width: 4),
                ],
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.mutedText,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
        if (!isLast) const Divider(height: 1, color: AppColors.borderGray),
      ],
    );
  }
}
