import 'package:flutter/material.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  // --- Easy to Modify: Colors & Sizes ---
  static const Color primaryTeal = Color(0xFF0B7A75);
  static const Color bgColor = Color(0xFFF6F8F8);
  static const Color cardColor = Colors.white;
  static const Color iconBg = Color(0xFFE6F4F2);
  static const Color textDark = Color(0xFF1A2525);
  static const Color textGrey = Color(0xFF6B7280);

  static const double titleSize = 20.0;
  static const double headingSize = 15.0;
  static const double bodySize = 12.5;

  // Tracks which language is selected ("English" or "Arabic")
  String selectedLanguage = "English";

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
              "Language",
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
          // 1. Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Language Options Card
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      children: [
                        _languageRow(
                          value: "English",
                          title: "English",
                          subtitle: "Current",
                        ),
                        Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: Colors.grey.shade200,
                        ),
                        _languageRow(
                          value: "Arabic",
                          title: "العربية",
                          subtitle: "Arabic · right-to-left",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Helper Note
                  const Text(
                    "SMS alerts are sent in the same language.",
                    style: TextStyle(fontSize: bodySize, color: textGrey),
                  ),
                ],
              ),
            ),
          ),

          // 2. Bottom Save Button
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
                  // TODO: Save selectedLanguage and go back
                  Navigator.pop(context, selectedLanguage);
                },
                child: const Text(
                  "Save",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper method for each language row
  Widget _languageRow({
    required String value,
    required String title,
    required String subtitle,
  }) {
    final bool isSelected = selectedLanguage == value;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        setState(() {
          selectedLanguage = value;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundColor: iconBg,
              child: Icon(Icons.language, color: primaryTeal, size: 20),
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
                      fontWeight: FontWeight.bold,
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
            // Custom thick teal radio circle matching Screenshot (159).png
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? primaryTeal : Colors.transparent,
                border: Border.all(
                  color: isSelected ? primaryTeal : Colors.grey.shade300,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
