import 'package:flutter/material.dart';

import '../widgets/consent_recorded_app_bar.dart';
import '../widgets/consent_success_banner.dart';
import '../widgets/what_happens_next_card.dart';
import '../widgets/consent_recorded_actions.dart';
import '../../home/screens/home_children_screen.dart';

class ConsentRecordedScreen extends StatelessWidget {
  final String childName;

  const ConsentRecordedScreen({super.key, this.childName = 'Lama Khalid'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAFA),

      appBar: ConsentRecordedAppBar(childName: childName),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ConsentSuccessBanner(),

              SizedBox(height: 16),

              WhatHappensNextCard(),
            ],
          ),
        ),
      ),

      bottomNavigationBar: ConsentRecordedActions(
        onBackToHome: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomeChildrenScreen()),
            (route) => false,
          );
        },
        onWithdrawConsent: () {},
      ),
    );
  }
}
