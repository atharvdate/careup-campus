import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // --- Easy to Modify: Colors & Sizes ---
  static const Color primaryTeal = Color(0xFF0B7A75);
  static const Color bgColor = Color(0xFFF6F8F8);
  static const Color cardColor = Colors.white;
  static const Color textDark = Color(0xFF1A2525);
  static const Color textGrey = Color(0xFF6B7280);

  static const Color iconBg = Color(0xFFE6F4F2);
  static const Color infoBg = Color(0xFFEAF2FC);
  static const Color infoBorder = Color(0xFF5B93D3);
  static const Color infoTitle = Color(0xFF2B6CB0);

  static const double titleSize = 20.0;
  static const double headingSize = 14.5;
  static const double bodySize = 12.5;

  // Toggle states
  bool incidentAlerts = true;
  bool smsBackup = true;
  bool consentRequests = true;
  bool vaccinationResults = true;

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
              "Notifications",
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
            // Card 1: Notification Toggles
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  _switchRow(
                    icon: Icons.notifications_none,
                    title: "Incident alerts",
                    subtitle: "When your child is seen by the nurse",
                    value: incidentAlerts,
                    onChanged: (val) => setState(() => incidentAlerts = val),
                  ),
                  _divider(),
                  _switchRow(
                    icon: Icons.chat_bubble_outline,
                    title: "SMS backup",
                    subtitle: "Same alerts by SMS",
                    value: smsBackup,
                    onChanged: (val) => setState(() => smsBackup = val),
                  ),
                  _divider(),
                  _switchRow(
                    icon: Icons.shield_outlined,
                    title: "Consent requests",
                    value: consentRequests,
                    onChanged: (val) => setState(() => consentRequests = val),
                  ),
                  _divider(),
                  _switchRow(
                    icon: Icons.vaccines_outlined,
                    title: "Vaccination & screening results",
                    value: vaccinationResults,
                    onChanged: (val) =>
                        setState(() => vaccinationResults = val),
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
                  Icon(Icons.notifications_none, color: infoTitle, size: 24),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Medical incidents always come through",
                          style: TextStyle(
                            color: infoTitle,
                            fontSize: 13.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Critical alerts can't be muted.",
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

  // Helper method for each toggle row
  Widget _switchRow({
    required IconData icon,
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: iconBg,
            child: Icon(icon, color: primaryTeal, size: 20),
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
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: bodySize, color: textGrey),
                  ),
                ],
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: Colors.white,
            activeTrackColor: primaryTeal,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: Colors.grey.shade300,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
