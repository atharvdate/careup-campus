import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';

import '../widgets/consent_request_header.dart';
import '../widgets/treatment_info_card.dart';
import '../widgets/consent_reason_banner.dart';
import '../widgets/consent_otp_method_card.dart';
import '../widgets/digital_consent_footer.dart';

import '../../incident/screens/outcome_screen.dart';
import 'consent_declined_screen.dart';

class DigitalConsentScreen extends StatelessWidget {
  const DigitalConsentScreen({super.key});

  void _approveConsent(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const OutcomeScreen()),
    );
  }

  void _declineConsent(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ConsentDeclinedScreen(
          childName: 'Omar',
          schoolName: 'Al Noor Boys School',
        ),
      ),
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
              ConsentRequestHeader(
                topPadding: MediaQuery.of(context).padding.top,
                onBackPressed: () {
                  Navigator.maybePop(context);
                },
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TreatmentInfoCard(),

                      SizedBox(height: 12),

                      ConsentReasonBanner(),

                      SizedBox(height: 14),

                      Text(
                        'Sign with',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          height: 1,
                          color: AppColors.mutedText,
                        ),
                      ),

                      SizedBox(height: 8),

                      ConsentOtpMethodCard(),
                    ],
                  ),
                ),
              ),

              DigitalConsentFooter(
                onApprovePressed: () {
                  _approveConsent(context);
                },
                onDeclinePressed: () {
                  _declineConsent(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
