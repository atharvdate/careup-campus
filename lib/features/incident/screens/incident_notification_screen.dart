import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_icon.dart';

import '../widgets/incident_header.dart';
import '../widgets/incident_info_card.dart';
import '../widgets/sms_info_card.dart';
import '../widgets/incident_action_footer.dart';

import 'live_status_screen.dart';

class IncidentNotificationScreen extends StatelessWidget {
  const IncidentNotificationScreen({super.key});

  void _openLiveStatus(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LiveStatusScreen()),
    );
  }

  void _callSchoolNurse(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('School nurse phone number is not configured yet.'),
      ),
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
          child: Column(
            children: [
              IncidentHeader(topPadding: MediaQuery.of(context).padding.top),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                  children: const [
                    IncidentInfoCard(
                      icon: AppIconType.alert,
                      iconBackground: AppColors.softOrange,
                      iconColor: AppColors.alertOrange,
                      title: 'What happened',
                      body:
                          'Omar had difficulty breathing during PE. '
                          'The school nurse is with him now.',
                      height: 120,
                    ),

                    SizedBox(height: 14),

                    SmsInfoCard(),
                  ],
                ),
              ),

              IncidentActionFooter(
                onLiveStatusPressed: () {
                  _openLiveStatus(context);
                },
                onCallNursePressed: () {
                  _callSchoolNurse(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
