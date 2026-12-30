import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/screen_header.dart';
import '../../home/screens/home_children_screen.dart';

class QuickUnlockPinScreen extends StatefulWidget {
  const QuickUnlockPinScreen({super.key});

  @override
  State<QuickUnlockPinScreen> createState() => _QuickUnlockPinScreenState();
}

class _QuickUnlockPinScreenState extends State<QuickUnlockPinScreen> {
  final List<TextEditingController> _controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  bool _useFaceId = true;
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < 4; i++) {
      _focusNodes[i].addListener(() {
        if (_focusNodes[i].hasFocus && mounted) {
          setState(() => _activeIndex = i);
        }
      });
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvasBg,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenHeader(
              eyebrow: 'SECURITY',
              title: 'Set a quick-unlock PIN',
              subtitle: 'Open the app fast when an alert arrives',
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(4, (index) {
                        final isFilled = _controllers[index].text.isNotEmpty;
                        final isCurrent = _activeIndex == index;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: SizedBox(
                            width: 56,
                            height: 60,
                            child: TextField(
                              controller: _controllers[index],
                              focusNode: _focusNodes[index],
                              textAlign: TextAlign.center,
                              textAlignVertical: TextAlignVertical.center,
                              obscureText: true,
                              obscuringCharacter: '•',
                              keyboardType: TextInputType.number,
                              maxLength: 1,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              style: AppTextStyles.pageTitle().copyWith(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                height: 29 / 24,
                                color: const Color(0xFF0F2530),
                              ),
                              decoration: InputDecoration(
                                counterText: '',
                                isCollapsed: true,
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 15.5,
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: isCurrent
                                        ? const Color(0xFF0B7A75)
                                        : isFilled
                                        ? const Color(0xFF0F2530)
                                        : AppColors.borderGray,
                                    width: isCurrent ? 2.0 : 1.0,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: Color(0xFF0B7A75),
                                    width: 2.0,
                                  ),
                                ),
                              ),
                              onChanged: (value) {
                                setState(() {});
                                if (value.isNotEmpty && index < 3) {
                                  _focusNodes[index + 1].requestFocus();
                                } else if (value.isEmpty && index > 0) {
                                  _focusNodes[index - 1].requestFocus();
                                }
                              },
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderGray),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              color: AppColors.softTeal,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: CustomPaint(
                                size: const Size(20, 20),
                                painter: _FigmaFaceIdPainter(
                                  color: AppColors.primaryTeal,
                                  strokeWidth: 1.8,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Use Face ID',
                                  style: AppTextStyles.cardTitle().copyWith(
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  'Unlock without typing',
                                  style: AppTextStyles.caption(
                                    color: AppColors.mutedText,
                                  ).copyWith(fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: _useFaceId,
                            activeThumbColor: Colors.white,
                            activeTrackColor: AppColors.primaryTeal,
                            onChanged: (val) =>
                                setState(() => _useFaceId = val),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFF5FC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF6B9BD2),
                          width: 1.2,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: CustomPaint(
                              size: const Size(22, 22),
                              painter: _FigmaLockPainter(
                                color: const Color(0xFF1976D2),
                                strokeWidth: 2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'You stay signed in for 30 days',
                                  style: AppTextStyles.cardTitle(
                                    color: const Color(0xFF1565C0),
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  'After that, sign in again with a new SMS code.',
                                  style: AppTextStyles.caption(
                                    color: AppColors.darkText,
                                  ).copyWith(fontSize: 13, height: 1.35),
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
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppColors.borderGray)),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    if (_controllers.any((c) => c.text.isEmpty)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please enter a 4-digit PIN')),
                      );
                      return;
                    }
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HomeChildrenScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  child: const Text('Save & open the app'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FigmaFaceIdPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  const _FigmaFaceIdPainter({required this.color, this.strokeWidth = 1.8});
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
    final brackets = Path()
      ..moveTo(w * 0.12, h * 0.30)
      ..lineTo(w * 0.12, h * 0.18)
      ..quadraticBezierTo(w * 0.12, h * 0.12, w * 0.18, h * 0.12)
      ..lineTo(w * 0.30, h * 0.12)
      ..moveTo(w * 0.70, h * 0.12)
      ..lineTo(w * 0.82, h * 0.12)
      ..quadraticBezierTo(w * 0.88, h * 0.12, w * 0.88, h * 0.18)
      ..lineTo(w * 0.88, h * 0.30)
      ..moveTo(w * 0.12, h * 0.70)
      ..lineTo(w * 0.12, h * 0.82)
      ..quadraticBezierTo(w * 0.12, h * 0.88, w * 0.18, h * 0.88)
      ..lineTo(w * 0.30, h * 0.88)
      ..moveTo(w * 0.70, h * 0.88)
      ..lineTo(w * 0.82, h * 0.88)
      ..quadraticBezierTo(w * 0.88, h * 0.88, w * 0.88, h * 0.82)
      ..lineTo(w * 0.88, h * 0.70);
    canvas.drawPath(brackets, paint);
    canvas.drawLine(
      Offset(w * 0.36, h * 0.36),
      Offset(w * 0.36, h * 0.44),
      paint,
    );
    canvas.drawLine(
      Offset(w * 0.64, h * 0.36),
      Offset(w * 0.64, h * 0.44),
      paint,
    );
    final smile = Path()
      ..moveTo(w * 0.36, h * 0.62)
      ..quadraticBezierTo(w * 0.50, h * 0.73, w * 0.64, h * 0.62);
    canvas.drawPath(smile, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FigmaLockPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  const _FigmaLockPainter({required this.color, this.strokeWidth = 1.8});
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
    final body = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.16, h * 0.46, w * 0.84, h * 0.90),
      Radius.circular(w * 0.12),
    );
    canvas.drawRRect(body, paint);
    final shackle = Path()
      ..moveTo(w * 0.30, h * 0.46)
      ..lineTo(w * 0.30, h * 0.30)
      ..arcToPoint(
        Offset(w * 0.70, h * 0.30),
        radius: Radius.circular(w * 0.20),
        clockwise: true,
      )
      ..lineTo(w * 0.70, h * 0.46);
    canvas.drawPath(shackle, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
