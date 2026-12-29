import 'package:flutter/material.dart';

import '../../../core/state/consult_booking_store.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../../core/widgets/screen_header.dart';
import '../../assistant/screens/assistant_screen.dart';
import '../../consent/screens/consent_details_screen.dart';
import '../../health_record/screens/child_health_record_screen.dart';
import '../../incident/screens/incident_notification_screen.dart';
import '../../settings/screens/page_10.dart';
import '../../teleconsult/screens/book_teleconsult_screen.dart';
import '../../teleconsult/screens/video_consult_screen.dart';
import '../widgets/child_card.dart';
import '../widgets/quick_action_tile.dart';

class HomeChildrenScreen extends StatelessWidget {
  const HomeChildrenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const ScreenHeader(eyebrow: 'GOOD EVENING, NOURA', title: 'Home'),
            Expanded(
              child: ValueListenableBuilder<ConsultBooking?>(
                valueListenable: ConsultBookingStore.activeBooking,
                builder: (context, booking, _) {
                  final hasOmarConsult = booking?.childName == 'Omar Khalid';
                  final hasLamaConsult = booking?.childName == 'Lama Khalid';

                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      ChildCard(
                        name: 'Omar Khalid',
                        subtitle: 'Grade 7C · Al Noor Boys School',
                        borderColor: hasOmarConsult
                            ? AppColors.primaryTeal
                            : AppColors.borderGray,
                        avatarBg: AppColors.softTeal,
                        avatarIconColor: AppColors.primaryTeal,
                        bannerBg: AppColors.softTeal,
                        bannerBorder: AppColors.primaryTeal,
                        bannerIcon: hasOmarConsult
                            ? AppIconType.video
                            : AppIconType.check,
                        bannerTitle: hasOmarConsult
                            ? 'Teleconsult at ${booking!.timeSlot} · Join now'
                            : 'All good',
                        bannerSubtitle: hasOmarConsult
                            ? booking!.doctorName
                            : 'Last clinic visit 3 days ago',
                        onTap: () {
                          if (hasOmarConsult) {
                            ConsultBookingStore.clearBooking();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const VideoConsultScreen(
                                  childFirstName: 'Omar',
                                ),
                              ),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const ChildHealthRecordScreen(),
                              ),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      ChildCard(
                        name: 'Lama Khalid',
                        subtitle: 'Grade 3A · Al Yasmin Girls School',
                        borderColor: hasLamaConsult
                            ? AppColors.primaryTeal
                            : AppColors.alertOrange,
                        avatarBg: hasLamaConsult
                            ? AppColors.softTeal
                            : AppColors.softOrange,
                        avatarIconColor: hasLamaConsult
                            ? AppColors.primaryTeal
                            : AppColors.alertOrange,
                        bannerBg: hasLamaConsult
                            ? AppColors.softTeal
                            : AppColors.softOrange,
                        bannerBorder: hasLamaConsult
                            ? AppColors.primaryTeal
                            : AppColors.alertOrange,
                        bannerIcon: hasLamaConsult
                            ? AppIconType.video
                            : AppIconType.alert,
                        bannerTitle: hasLamaConsult
                            ? 'Teleconsult at ${booking!.timeSlot} · Join now'
                            : 'Vaccine consent needed',
                        bannerSubtitle: hasLamaConsult
                            ? booking!.doctorName
                            : 'Reply by Thursday',
                        onTap: () {
                          if (hasLamaConsult) {
                            ConsultBookingStore.clearBooking();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const VideoConsultScreen(
                                  childFirstName: 'Lama',
                                ),
                              ),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const ConsentDetailsScreen(
                                      childName: 'Lama Khalid',
                                      schoolName: 'Al Yasmin Girls School',
                                    ),
                              ),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: QuickActionTile(
                              icon: AppIconType.file,
                              iconBg: AppColors.softTeal,
                              iconColor: AppColors.primaryTeal,
                              label: 'Health record',
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const ChildHealthRecordScreen(),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: QuickActionTile(
                              icon: AppIconType.shield,
                              iconBg: AppColors.softOrange,
                              iconColor: AppColors.alertOrange,
                              label: 'Consents',
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const ConsentDetailsScreen(
                                        childName: 'Lama Khalid',
                                        schoolName: 'Al Yasmin Girls School',
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: QuickActionTile(
                              icon: AppIconType.video,
                              iconBg: AppColors.softTeal,
                              iconColor: AppColors.primaryTeal,
                              label: 'Book a consult',
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const BookTeleconsultScreen(),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: QuickActionTile(
                              icon: AppIconType.spark,
                              iconBg: AppColors.softPurple,
                              iconColor: AppColors.iconPurple,
                              label: 'Ask the assistant',
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const AssistantScreen(),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: QuickActionTile(
                              icon: AppIconType.alert,
                              iconBg: AppColors.softOrange,
                              iconColor: AppColors.alertOrange,
                              label: 'Clinic incident alert',
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const IncidentNotificationScreen(),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(child: SizedBox()),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        selectedIndex: 0,
        onTap: (index) {
          if (index == 1) {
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
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Page10()),
            );
          }
        },
      ),
    );
  }
}
