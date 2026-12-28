import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/bottom_nav.dart';

import '../widgets/live_status_header.dart';
import '../widgets/consent_alert_banner.dart';
import '../widgets/treatment_status_card.dart';
import '../widgets/incident_updates_card.dart';
import '../widgets/live_status_footer.dart';

import '../../consent/screens/digital_consent_screen.dart';

class LiveStatusScreen extends StatelessWidget {
  const LiveStatusScreen({super.key});

  void _openDigitalConsent(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const DigitalConsentScreen()),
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
          child: Column(
            children: [
              LiveStatusHeader(topPadding: MediaQuery.of(context).padding.top),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                  child: const Column(
                    children: [
                      ConsentAlertBanner(),

                      SizedBox(height: 12),

                      TreatmentStatusCard(),

                      SizedBox(height: 12),

                      IncidentUpdatesCard(),
                    ],
                  ),
                ),
              ),

              LiveStatusFooter(
                onReviewConsentPressed: () {
                  _openDigitalConsent(context);
                },
              ),

              const BottomNav(selectedIndex: 0),
            ],
          ),
        ),
      ),
    );
  }
}
