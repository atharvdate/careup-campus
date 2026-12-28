import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/incident/screens/incident_notification_screen.dart';

void main() {
  runApp(const Flow2PreviewApp());
}

class Flow2PreviewApp extends StatelessWidget {
  const Flow2PreviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const IncidentNotificationScreen(),
    );
  }
}
