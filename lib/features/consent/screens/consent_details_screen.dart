import 'package:flutter/material.dart';

import '../widgets/consent_app_bar.dart';
import '../widgets/vaccine_card.dart';
import '../widgets/consent_info_actions_card.dart';
import '../widgets/consent_otp_card.dart';
import '../widgets/consent_action_buttons.dart';

import 'consent_recorded_screen.dart';
import 'consent_declined_screen.dart';

import '../../assistant/screens/nurse_chat_screen.dart';

class ConsentDetailsScreen extends StatelessWidget {
  final String childName;
  final String schoolName;

  const ConsentDetailsScreen({
    super.key,
    required this.childName,
    required this.schoolName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAFA),

      appBar: ConsentAppBar(childName: childName, schoolName: schoolName),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const VaccineCard(),

              const SizedBox(height: 16),

              ConsentInfoActionsCard(
                onNurseTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NurseChatScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              const ConsentOtpCard(),
            ],
          ),
        ),
      ),

      bottomNavigationBar: ConsentActionButtons(
        onApprove: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ConsentRecordedScreen(childName: childName),
            ),
          );
        },

        onDecline: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ConsentDeclinedScreen(childName: childName),
            ),
          );
        },
      ),
    );
  }
}
