import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../incident_health_record/screens/child_health_record_screen.dart';

import '../widgets/outcome_header.dart';
import '../widgets/consent_used_banner.dart';
import '../widgets/doctor_advice_card.dart';
import '../widgets/pickup_info_card.dart';
import '../widgets/outcome_footer.dart';

class OutcomeScreen extends StatelessWidget {
  const OutcomeScreen({super.key});

  // Navigate to Omar's Health Record
  void _openHealthRecord(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChildHealthRecordScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryTeal,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.canvasBg,
        body: SafeArea(
          top: false,
          bottom: false,
          child: Column(
            children: [
              // Outcome header
              OutcomeHeader(topPadding: MediaQuery.of(context).padding.top),

              // Outcome content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                  child: const Column(
                    children: [
                      ConsentUsedBanner(),

                      SizedBox(height: 12),

                      DoctorAdviceCard(),

                      SizedBox(height: 12),

                      PickupInfoCard(),
                    ],
                  ),
                ),
              ),

              // I'm on my way button
              OutcomeFooter(
                onWayPressed: () {
                  _openHealthRecord(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
