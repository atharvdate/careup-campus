import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  // --- Easy to Modify: Colors & Sizes ---
  static const Color primaryTeal = Color(0xFF0B7A75);
  static const Color bgColor = Color(0xFFF6F8F8);
  static const Color cardColor = Colors.white;
  static const Color iconBg = Color(0xFFE6F4F2);
  static const Color textDark = Color(0xFF1A2525);
  static const Color textGrey = Color(0xFF6B7280);

  static const double titleSize = 20.0;
  static const double headingSize = 14.5;
  static const double bodySize = 13.0;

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
              "HELP",
              style: TextStyle(
                color: primaryTeal,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
            SizedBox(height: 2),
            Text(
              "Help & support",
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
                  // Card 1: Guides List
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.fromLTRB(16, 16, 16, 6),
                          child: Text(
                            "GUIDES",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: textGrey,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                        _guideRow(
                          icon: Icons.lock_outline,
                          title: "Signing in with OTP",
                          onTap: () {
                            // TODO: Open OTP guide
                          },
                        ),
                        _divider(),
                        _guideRow(
                          icon: Icons.shield_outlined,
                          title: "Giving consent",
                          onTap: () {
                            // TODO: Open consent guide
                          },
                        ),
                        _divider(),
                        _guideRow(
                          icon: Icons.videocam_outlined,
                          title: "Booking a teleconsult",
                          onTap: () {
                            // TODO: Open teleconsult guide
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Card 2: 24/7 Helpdesk
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      children: [
                        const Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundColor: iconBg,
                              child: Icon(
                                Icons.call_outlined,
                                color: primaryTeal,
                                size: 20,
                              ),
                            ),
                            SizedBox(width: 12),
                            Text(
                              "24/7 helpdesk",
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.bold,
                                color: textDark,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _detailRow("Phone", "920 0•• •••"),
                        const SizedBox(height: 12),
                        _detailRow("Chat", "In the app"),
                        const SizedBox(height: 12),
                        _detailRow("Email", "support@careup.ai"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Bottom Primary Button
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            color: Colors.white,
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryTeal,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // TODO: Open support chat
                },
                child: const Text(
                  "Chat with support",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      indent: 16,
      endIndent: 16,
      color: Colors.grey.shade200,
    );
  }

  // Helper method for each guide row
  Widget _guideRow({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: primaryTeal, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: headingSize,
                  fontWeight: FontWeight.w600,
                  color: textDark,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: textGrey, size: 20),
          ],
        ),
      ),
    );
  }

  // Helper method for key-value rows in "24/7 helpdesk"
  Widget _detailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: bodySize, color: textGrey),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: bodySize,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ],
    );
  }
}
