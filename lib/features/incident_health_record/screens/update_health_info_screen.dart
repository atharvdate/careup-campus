import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/info_banner.dart';
import '../../../core/widgets/primary_footer_button.dart';
import '../../../core/widgets/screen_header.dart';
import '../widgets/input_field_group.dart';
import 'my_updates_screen.dart';

class UpdateHealthInfoScreen extends StatelessWidget {
  const UpdateHealthInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              eyebrow: 'OMAR KHALID',
              title: 'Update health info',
              subtitle: 'The school nurse reviews changes',
              onBack: () => Navigator.pop(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const InputFieldGroup(
                    label: 'What changed?',
                    initialValue: 'New regular medicine',
                  ),
                  const SizedBox(height: 12),
                  const InputFieldGroup(
                    label: 'Details',
                    initialValue: 'Hay fever — cetirizine 10 mg daily',
                  ),
                  const SizedBox(height: 12),
                  const InputFieldGroup(
                    label: 'Regular medicine (optional)',
                    initialValue: 'Cetirizine',
                    textColor: AppColors.mutedText,
                  ),
                  const SizedBox(height: 12),
                  CustomPaint(
                    painter: _DashedBorderPainter(
                      color: AppColors.borderGray,
                      radius: 14,
                    ),
                    child: Container(
                      height: 96,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const AppIcon(
                            type: AppIconType.camera,
                            color: AppColors.primaryTeal,
                            size: 22,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Upload doctor’s report',
                            textHeightBehavior: AppTextStyles.tightHeight,
                            style: AppTextStyles.caption(
                              color: AppColors.primaryTeal,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const InfoBanner(
                    icon: AppIconType.shield,
                    title: 'Nurse checks first',
                    body:
                        'It will show as an alert to responders once verified.',
                  ),
                ],
              ),
            ),
            PrimaryFooterButton(
              label: 'Submit for review',
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const MyUpdatesScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;

  _DashedBorderPainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + 6), paint);
        distance += 10;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
