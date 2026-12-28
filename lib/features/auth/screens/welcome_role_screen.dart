import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'sign_in_otp_screen.dart';

class WelcomeRoleScreen extends StatefulWidget {
  const WelcomeRoleScreen({super.key});

  @override
  State<WelcomeRoleScreen> createState() => _WelcomeRoleScreenState();
}

class _WelcomeRoleScreenState extends State<WelcomeRoleScreen> {
  bool _isParentSelected = true;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.canvasBg,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.canvasBg,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 36),
                      Center(
                        child: Column(
                          children: [
                            Container(
                              width: 88,
                              height: 88,
                              decoration: const BoxDecoration(
                                color: Color(0xFF0B7A75),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: CustomPaint(
                                  size: const Size(36.33, 30),
                                  painter: _FigmaHeartPainter(
                                    color: Colors.white,
                                    strokeWidth: 2.0,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'careup Campus',
                              style: AppTextStyles.pageTitle().copyWith(
                                fontSize: 26,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'School health & medical incidents',
                              style: AppTextStyles.body(
                                color: AppColors.mutedText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 36),
                      Text(
                        'SIGN IN AS',
                        style: AppTextStyles.eyebrow(
                          color: AppColors.mutedText,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _RoleOptionCard(
                        title: 'School staff',
                        subtitle: 'Guard, nurse, teacher, principal',
                        isParentCard: false,
                        isSelected: !_isParentSelected,
                        onTap: () => setState(() => _isParentSelected = false),
                      ),
                      const SizedBox(height: 12),
                      _RoleOptionCard(
                        title: 'Parent / guardian',
                        subtitle: "See your children's health and alerts",
                        isParentCard: true,
                        isSelected: _isParentSelected,
                        onTap: () => setState(() => _isParentSelected = true),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: AppColors.borderGray)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignInOtpScreen(),
                            ),
                          );
                        },
                        child: const Text('Continue'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Language: English · العربية',
                      textAlign: TextAlign.center,
                      style:
                          AppTextStyles.caption(color: const Color(0xFF5B6F78))
                              .copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                height: 1.45,
                                letterSpacing: 0,
                              ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleOptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isParentCard;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleOptionCard({
    required this.title,
    required this.subtitle,
    required this.isParentCard,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = isSelected ? Colors.white : AppColors.primaryTeal;

    return Material(
      color: isSelected ? AppColors.softTeal : Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? AppColors.primaryTeal : AppColors.borderGray,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryTeal
                      : AppColors.softTeal,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: isParentCard
                      ? CustomPaint(
                          size: const Size(20, 20),
                          painter: _FigmaProfilePainter(
                            color: iconColor,
                            strokeWidth: 2.0,
                          ),
                        )
                      : Icon(Icons.shield_outlined, color: iconColor, size: 21),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.cardTitle().copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: AppTextStyles.caption(color: AppColors.mutedText)
                          .copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FigmaHeartPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  const _FigmaHeartPainter({required this.color, this.strokeWidth = 2.0});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * 0.50, h * 0.90)
      ..cubicTo(w * 0.14, h * 0.64, w * 0.06, h * 0.34, w * 0.20, h * 0.17)
      ..cubicTo(w * 0.30, h * 0.05, w * 0.45, h * 0.11, w * 0.50, h * 0.25)
      ..cubicTo(w * 0.55, h * 0.11, w * 0.70, h * 0.05, w * 0.80, h * 0.17)
      ..cubicTo(w * 0.94, h * 0.34, w * 0.86, h * 0.64, w * 0.50, h * 0.90);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FigmaProfilePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  const _FigmaProfilePainter({required this.color, this.strokeWidth = 2.0});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    canvas.drawCircle(Offset(w * 0.50, h * 0.31), w * 0.20, paint);
    final shoulders = Path()
      ..moveTo(w * 0.16, h * 0.86)
      ..lineTo(w * 0.16, h * 0.78)
      ..quadraticBezierTo(w * 0.16, h * 0.62, w * 0.36, h * 0.62)
      ..lineTo(w * 0.64, h * 0.62)
      ..quadraticBezierTo(w * 0.84, h * 0.62, w * 0.84, h * 0.78)
      ..lineTo(w * 0.84, h * 0.86);
    canvas.drawPath(shoulders, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
