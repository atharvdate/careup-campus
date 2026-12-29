import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/bottom_nav.dart';
import '../../health_record/screens/update_health_info_screen.dart';
import '../widgets/health_record_header.dart';
import '../widgets/health_alerts_card.dart';
import '../widgets/upload_report_button.dart';
import '../widgets/health_assistant_card.dart';

class ChildHealthRecordScreen extends StatelessWidget {
  final bool? isHayFeverVerified;

  const ChildHealthRecordScreen({super.key, this.isHayFeverVerified = false});

  void _uploadReport(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const UpdateHealthInfoScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.canvasBg,
        body: SafeArea(
          top: false,
          bottom: false,
          child: Column(
            children: [
              // Health record header
              HealthRecordHeader(
                topPadding: MediaQuery.of(context).padding.top,
              ),

              // Main content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Asthma and allergy alerts
                      const HealthAlertsCard(),

                      const SizedBox(height: 12),

                      // Upload hospital / GP report
                      UploadReportButton(
                        onPressed: () => _uploadReport(context),
                      ),

                      const SizedBox(height: 14),

                      // Health assistant
                      const HealthAssistantCard(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Bottom navigation
        bottomNavigationBar: BottomNav(
          selectedIndex: 1,
          onTap: (index) {
            if (index == 0) {
              Navigator.popUntil(context, (route) => route.isFirst);
            }
          },
        ),
      ),
    );
  }
}
