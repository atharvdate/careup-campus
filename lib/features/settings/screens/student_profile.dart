import 'package:flutter/material.dart';

import 'updateHealth.dart';

class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  // --- Easy to Modify: Colors & Sizes ---
  static const Color primaryTeal = Color(0xFF0B7A75);
  static const Color bgColor = Color(0xFFF6F8F8);
  static const Color cardColor = Colors.white;
  static const Color alertBg = Color(0xFFFFF4F2);
  static const Color alertText = Color(0xFFD93F21);
  static const Color aiBg = Color(0xFFF5F3FF);
  static const Color aiAccent = Color(0xFF5B4BDB);
  static const Color textDark = Color(0xFF1A1A1A);
  static const Color textGrey = Color(0xFF6B7280);

  static const double titleSize = 20.0;
  static const double headingSize = 14.0;
  static const double bodySize = 12.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Column(
        children: [
          // 1. Top White Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 16),
            color: Colors.white,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "HEALTH RECORD",
                  style: TextStyle(
                    color: textGrey,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.6,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Omar Khalid",
                  style: TextStyle(
                    color: textDark,
                    fontSize: titleSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Grade 7C · Blood group O+",
                  style: TextStyle(color: textGrey, fontSize: 13),
                ),
              ],
            ),
          ),

          // 2. Scrollable Body Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Health Alert Cards
                  _alertCard(
                    title: "Asthma",
                    subtitle: "Inhaler at school clinic",
                    badgeText: "Alert",
                  ),
                  const SizedBox(height: 10),
                  _alertCard(
                    title: "Allergy: penicillin",
                    subtitle: "Shown to responders",
                    badgeText: "Alert",
                  ),
                  const SizedBox(height: 12),

                  // Upload hospital / GP report Button
                  Container(
                    width: double.infinity,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        // TODO: File picker / upload report action
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const UpdateHealthInfoScreen(),
                          ),
                        );
                      },
                      child: const Center(
                        child: Text(
                          "Upload hospital / GP report",
                          style: TextStyle(
                            color: primaryTeal,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Ask the health assistant Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: aiBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: aiAccent.withOpacity(0.15)),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.auto_awesome,
                                  color: aiAccent,
                                  size: 16,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  "Ask the health assistant",
                                  style: TextStyle(
                                    color: aiAccent,
                                    fontSize: headingSize,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "24/7",
                              style: TextStyle(
                                color: aiAccent,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          "\"How can I help Omar avoid asthma attacks during PE?\"",
                          style: TextStyle(
                            color: textGrey,
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // 3. Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: primaryTeal,
        unselectedItemColor: textGrey,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        onTap: (index) {
          // TODO: Handle tab switching
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_information_outlined),
            label: "Health record",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: "Assistant",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  // Helper method for alert cards (Asthma / Allergy)
  Widget _alertCard({
    required String title,
    required String subtitle,
    required String badgeText,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: alertBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: alertText,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: headingSize,
                    fontWeight: FontWeight.w600,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: bodySize, color: textGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: alertBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              badgeText,
              style: const TextStyle(
                color: alertText,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
