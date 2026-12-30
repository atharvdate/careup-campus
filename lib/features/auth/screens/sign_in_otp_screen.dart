import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'verify_otp_screen.dart';

class SignInOtpScreen extends StatefulWidget {
  const SignInOtpScreen({super.key});

  @override
  State<SignInOtpScreen> createState() => _SignInOtpScreenState();
}

class _SignInOtpScreenState extends State<SignInOtpScreen> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.canvasBg,
        body: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    bottom: BorderSide(color: AppColors.borderGray),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(8),
                      child: const SizedBox(
                        width: 24,
                        height: 24,
                        child: Icon(
                          Icons.chevron_left_rounded,
                          size: 24,
                          color: Color(0xFF0F2530),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'PARENT / GUARDIAN',
                            style:
                                AppTextStyles.eyebrow(
                                  color: const Color(0xFF0B7A75),
                                ).copyWith(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.72,
                                  height: 1.25,
                                ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Sign in',
                            style: AppTextStyles.pageTitle().copyWith(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                              color: const Color(0xFF0F2530),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'With the mobile number your school has on file',
                            style:
                                AppTextStyles.caption(
                                  color: const Color(0xFF5B6F78),
                                ).copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  height: 1.35,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderGray),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: const BoxDecoration(
                                color: AppColors.softTeal,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: CustomPaint(
                                  size: const Size(17, 17),
                                  painter: _FigmaPhonePainter(
                                    color: AppColors.primaryTeal,
                                    strokeWidth: 1.8,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Mobile number + OTP',
                              style: AppTextStyles.cardTitle().copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          "Use the mobile number registered with your child's school.",
                          style: AppTextStyles.body(color: AppColors.mutedText),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Mobile number',
                          style: AppTextStyles.caption(
                            color: AppColors.mutedText,
                          ).copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _phoneController,
                          keyboardType: TextInputType.number,
                          autofocus: true,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(10),
                          ],
                          onChanged: (_) => setState(() {}),
                          style:
                              AppTextStyles.body(color: const Color(0xFF0F2530))
                                  .copyWith(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    height: 1.4,
                                    letterSpacing: 0,
                                  ),
                          decoration: InputDecoration(
                            hintText: 'Enter mobile number',
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(14),
                              child: CustomPaint(
                                size: const Size(18, 18),
                                painter: _FigmaPhonePainter(
                                  color: AppColors.mutedText,
                                  strokeWidth: 1.7,
                                ),
                              ),
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              minWidth: 46,
                              minHeight: 46,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor: AppColors.borderGray,
                              disabledForegroundColor: AppColors.mutedText,
                            ),
                            onPressed: _phoneController.text.length == 10
                                ? () {
                                    final phone = _phoneController.text;
                                    Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    VerifyOtpScreen(phoneNumber: phone),
                              ),
                            );
                                  }
                                : null,
                            child: const Text('Send OTP'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FigmaPhonePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  const _FigmaPhonePainter({required this.color, this.strokeWidth = 1.8});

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
      ..moveTo(w * 0.22, h * 0.12)
      ..lineTo(w * 0.36, h * 0.12)
      ..quadraticBezierTo(w * 0.42, h * 0.12, w * 0.43, h * 0.18)
      ..lineTo(w * 0.46, h * 0.32)
      ..quadraticBezierTo(w * 0.47, h * 0.38, w * 0.42, h * 0.42)
      ..lineTo(w * 0.35, h * 0.47)
      ..quadraticBezierTo(w * 0.44, h * 0.62, w * 0.58, h * 0.68)
      ..lineTo(w * 0.63, h * 0.61)
      ..quadraticBezierTo(w * 0.67, h * 0.56, w * 0.73, h * 0.57)
      ..lineTo(w * 0.86, h * 0.60)
      ..quadraticBezierTo(w * 0.92, h * 0.62, w * 0.92, h * 0.68)
      ..lineTo(w * 0.92, h * 0.80)
      ..quadraticBezierTo(w * 0.92, h * 0.90, w * 0.81, h * 0.90)
      ..cubicTo(w * 0.38, h * 0.88, w * 0.12, h * 0.58, w * 0.12, h * 0.21)
      ..quadraticBezierTo(w * 0.12, h * 0.12, w * 0.22, h * 0.12);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
