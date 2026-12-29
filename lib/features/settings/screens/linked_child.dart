import 'package:flutter/material.dart';

class LinkedChildrenScreen extends StatelessWidget {
  const LinkedChildrenScreen({super.key});

  // --- Easy to Modify: Colors & Sizes ---
  static const Color primaryTeal = Color(0xFF0B7A75);
  static const Color bgColor = Color(0xFFF6F8F8);
  static const Color cardColor = Colors.white;
  static const Color textDark = Color(0xFF1A2525);
  static const Color textGrey = Color(0xFF6B7280);

  static const Color badgeBg = Color(0xFFE6F4F2);
  static const Color infoBg = Color(0xFFEAF2FC);
  static const Color infoBorder = Color(0xFF5B93D3);
  static const Color infoTitle = Color(0xFF2B6CB0);

  static const double titleSize = 20.0;
  static const double headingSize = 14.5;
  static const double bodySize = 12.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 70,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: textDark, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "SETTINGS",
              style: TextStyle(
                color: primaryTeal,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
            SizedBox(height: 2),
            Text(
              "Linked children",
              style: TextStyle(
                color: textDark,
                fontSize: titleSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          // 1. Scrollable Body Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Card 1: Linked Children List
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      children: [
                        _childRow(
                          initials: "OK",
                          name: "Omar Khalid",
                          subtitle: "Grade 7C · Al Noor Boys School",
                          status: "Linked",
                        ),
                        Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: Colors.grey.shade200,
                        ),
                        _childRow(
                          initials: "LK",
                          name: "Lama Khalid",
                          subtitle: "Grade 3A · Al Yasmin Girls School",
                          status: "Linked",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Card 2: Blue Info Banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: infoBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: infoBorder, width: 1.2),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.shield_outlined, color: infoTitle, size: 24),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Children are linked by the school",
                                style: TextStyle(
                                  color: infoTitle,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                "Using the mobile number on the school record.",
                                style: TextStyle(
                                  color: textDark,
                                  fontSize: bodySize,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Bottom Outlined Button
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            color: Colors.white,
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: textDark,
                  side: BorderSide(color: Colors.grey.shade300),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // TODO: Contact school action
                },
                child: const Text(
                  "A child is missing — tell the school",
                  style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method for each child row
  Widget _childRow({
    required String initials,
    required String name,
    required String subtitle,
    required String status,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: badgeBg,
            child: Text(
              initials,
              style: const TextStyle(
                color: primaryTeal,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: headingSize,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: bodySize,
                    color: textGrey,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: const TextStyle(
                color: primaryTeal,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
