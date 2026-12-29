import 'package:flutter/material.dart';

class PrivacyDataScreen extends StatelessWidget {
  const PrivacyDataScreen({super.key});

  // --- Easy to Modify: Colors & Sizes ---
  static const Color primaryTeal = Color(0xFF0B7A75);
  static const Color bgColor = Color(0xFFF6F8F8);
  static const Color cardColor = Colors.white;
  static const Color textDark = Color(0xFF1A2525);
  static const Color textGrey = Color(0xFF6B7280);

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
              "Privacy & my data",
              style: TextStyle(
                color: textDark,
                fontSize: titleSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Card 1: Privacy Options List
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  _menuRow(
                    icon: Icons.upload_outlined,
                    title: "Download my children’s data",
                    trailingText: "PDF",
                    onTap: () {
                      // TODO: Download PDF action
                    },
                  ),
                  _divider(),
                  _menuRow(
                    icon: Icons.shield_outlined,
                    title: "Who can see the records",
                    onTap: () {
                      // TODO: Open permissions screen
                    },
                  ),
                  _divider(),
                  _menuRow(
                    icon: Icons.description_outlined,
                    title: "Consent history",
                    trailingText: "6",
                    onTap: () {
                      // TODO: Open consent history screen
                    },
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
                  Icon(Icons.lock_outline, color: infoTitle, size: 24),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Stored in the Kingdom",
                          style: TextStyle(
                            color: infoTitle,
                            fontSize: 13.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Handled under the Personal Data Protection Law (PDPL).",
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

  // Helper method for each privacy option row
  Widget _menuRow({
    required IconData icon,
    required String title,
    String? trailingText,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
            if (trailingText != null) ...[
              Text(
                trailingText,
                style: const TextStyle(
                  fontSize: bodySize,
                  color: textGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 8),
            ],
            const Icon(Icons.chevron_right, color: textGrey, size: 20),
          ],
        ),
      ),
    );
  }
}
