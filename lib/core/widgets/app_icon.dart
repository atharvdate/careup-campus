import 'package:flutter/material.dart';

enum AppIconType {
  user,
  check,
  alert,
  file,
  shield,
  video,
  spark,
  home,
  chat,
  clock,
  help,
  bell,
  camera,
  vaccine,
}

class AppIcon extends StatelessWidget {
  final AppIconType type;
  final Color color;
  final double size;

  const AppIcon({
    super.key,
    required this.type,
    required this.color,
    this.size = 18,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _AppIconPainter(type: type, color: color),
      ),
    );
  }
}

class _AppIconPainter extends CustomPainter {
  final AppIconType type;
  final Color color;

  _AppIconPainter({required this.type, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    switch (type) {
      case AppIconType.user:
        canvas.drawCircle(Offset(w * 0.5, h * 0.31), w * 0.17, paint);
        final body = Path()
          ..moveTo(w * 0.21, h * 0.875)
          ..lineTo(w * 0.21, h * 0.78)
          ..quadraticBezierTo(w * 0.21, h * 0.625, w * 0.37, h * 0.625)
          ..lineTo(w * 0.63, h * 0.625)
          ..quadraticBezierTo(w * 0.79, h * 0.625, w * 0.79, h * 0.78)
          ..lineTo(w * 0.79, h * 0.875);
        canvas.drawPath(body, paint);
        break;

      case AppIconType.check:
        final path = Path()
          ..moveTo(w * 0.17, h * 0.52)
          ..lineTo(w * 0.39, h * 0.74)
          ..lineTo(w * 0.83, h * 0.26);
        canvas.drawPath(path, paint);
        break;

      case AppIconType.alert:
        final tri = Path()
          ..moveTo(w * 0.43, h * 0.16)
          ..lineTo(w * 0.10, h * 0.76)
          ..quadraticBezierTo(w * 0.08, h * 0.875, w * 0.19, h * 0.875)
          ..lineTo(w * 0.81, h * 0.875)
          ..quadraticBezierTo(w * 0.92, h * 0.875, w * 0.90, h * 0.76)
          ..lineTo(w * 0.57, h * 0.16)
          ..quadraticBezierTo(w * 0.50, h * 0.09, w * 0.43, h * 0.16);
        canvas.drawPath(tri, paint);
        canvas.drawLine(
          Offset(w * 0.5, h * 0.375),
          Offset(w * 0.5, h * 0.54),
          paint,
        );
        canvas.drawCircle(
          Offset(w * 0.5, h * 0.71),
          0.8,
          paint..style = PaintingStyle.fill,
        );
        break;

      case AppIconType.file:
        final doc = Path()
          ..moveTo(w * 0.58, h * 0.083)
          ..lineTo(w * 0.25, h * 0.083)
          ..quadraticBezierTo(w * 0.167, h * 0.083, w * 0.167, h * 0.167)
          ..lineTo(w * 0.167, h * 0.833)
          ..quadraticBezierTo(w * 0.167, h * 0.917, w * 0.25, h * 0.917)
          ..lineTo(w * 0.75, h * 0.917)
          ..quadraticBezierTo(w * 0.833, h * 0.917, w * 0.833, h * 0.833)
          ..lineTo(w * 0.833, h * 0.333)
          ..close();
        canvas.drawPath(doc, paint);
        final fold = Path()
          ..moveTo(w * 0.58, h * 0.083)
          ..lineTo(w * 0.58, h * 0.333)
          ..lineTo(w * 0.833, h * 0.333);
        canvas.drawPath(fold, paint);
        break;

      case AppIconType.shield:
        final shield = Path()
          ..moveTo(w * 0.5, h * 0.917)
          ..quadraticBezierTo(w * 0.833, h * 0.75, w * 0.833, h * 0.48)
          ..lineTo(w * 0.833, h * 0.21)
          ..lineTo(w * 0.5, h * 0.083)
          ..lineTo(w * 0.167, h * 0.21)
          ..lineTo(w * 0.167, h * 0.48)
          ..quadraticBezierTo(w * 0.167, h * 0.75, w * 0.5, h * 0.917);
        canvas.drawPath(shield, paint);
        break;

      case AppIconType.video:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.083, h * 0.25, w * 0.584, h * 0.5),
            Radius.circular(w * 0.1),
          ),
          paint,
        );
        final lens = Path()
          ..moveTo(w * 0.667, h * 0.42)
          ..lineTo(w * 0.917, h * 0.29)
          ..lineTo(w * 0.917, h * 0.71)
          ..lineTo(w * 0.667, h * 0.58);
        canvas.drawPath(lens, paint);
        break;

      case AppIconType.spark:
        final spark = Path()
          ..moveTo(w * 0.5, h * 0.125)
          ..quadraticBezierTo(w * 0.52, h * 0.44, w * 0.833, h * 0.46)
          ..quadraticBezierTo(w * 0.52, h * 0.48, w * 0.5, h * 0.79)
          ..quadraticBezierTo(w * 0.48, h * 0.48, w * 0.167, h * 0.46)
          ..quadraticBezierTo(w * 0.48, h * 0.44, w * 0.5, h * 0.125);
        canvas.drawPath(spark, paint);
        break;

      case AppIconType.home:
        final house = Path()
          ..moveTo(w * 0.125, h * 0.39)
          ..lineTo(w * 0.5, h * 0.09)
          ..lineTo(w * 0.875, h * 0.39)
          ..lineTo(w * 0.875, h * 0.83)
          ..quadraticBezierTo(w * 0.875, h * 0.91, w * 0.79, h * 0.91)
          ..lineTo(w * 0.21, h * 0.91)
          ..quadraticBezierTo(w * 0.125, h * 0.91, w * 0.125, h * 0.83)
          ..close();
        canvas.drawPath(house, paint);
        final door = Path()
          ..moveTo(w * 0.375, h * 0.91)
          ..lineTo(w * 0.375, h * 0.52)
          ..lineTo(w * 0.625, h * 0.52)
          ..lineTo(w * 0.625, h * 0.91);
        canvas.drawPath(door, paint);
        break;

      case AppIconType.chat:
        final chat = Path()
          ..moveTo(w * 0.125, h * 0.21)
          ..quadraticBezierTo(w * 0.125, h * 0.125, w * 0.21, h * 0.125)
          ..lineTo(w * 0.79, h * 0.125)
          ..quadraticBezierTo(w * 0.875, h * 0.125, w * 0.875, h * 0.21)
          ..lineTo(w * 0.875, h * 0.62)
          ..quadraticBezierTo(w * 0.875, h * 0.705, w * 0.79, h * 0.705)
          ..lineTo(w * 0.29, h * 0.705)
          ..lineTo(w * 0.125, h * 0.875)
          ..close();
        canvas.drawPath(chat, paint);
        break;

      case AppIconType.clock:
        canvas.drawCircle(Offset(w * 0.5, h * 0.5), w * 0.39, paint);
        final hands = Path()
          ..moveTo(w * 0.5, h * 0.28)
          ..lineTo(w * 0.5, h * 0.52)
          ..lineTo(w * 0.65, h * 0.60);
        canvas.drawPath(hands, paint);
        break;

      case AppIconType.help:
        canvas.drawCircle(Offset(w * 0.5, h * 0.5), w * 0.39, paint);
        final q = Path()
          ..moveTo(w * 0.39, h * 0.38)
          ..quadraticBezierTo(w * 0.5, h * 0.25, w * 0.61, h * 0.38)
          ..quadraticBezierTo(w * 0.61, h * 0.48, w * 0.5, h * 0.54);
        canvas.drawPath(q, paint);
        canvas.drawCircle(
          Offset(w * 0.5, h * 0.69),
          0.8,
          paint..style = PaintingStyle.fill,
        );
        break;

      case AppIconType.bell:
        final sx = w / 24.0;
        final sy = h / 24.0;
        final bell = Path()
          ..moveTo(18 * sx, 8 * sy)
          ..arcToPoint(
            Offset(6 * sx, 8 * sy),
            radius: Radius.circular(6 * sx),
            clockwise: false,
          )
          ..cubicTo(6 * sx, 15 * sy, 3 * sx, 17 * sy, 3 * sx, 17 * sy)
          ..lineTo(21 * sx, 17 * sy)
          ..cubicTo(21 * sx, 17 * sy, 18 * sx, 15 * sy, 18 * sx, 8 * sy);
        canvas.drawPath(bell, paint);
        final clapper = Path()
          ..moveTo(10.3 * sx, 21 * sy)
          ..arcToPoint(
            Offset(13.7 * sx, 21 * sy),
            radius: Radius.circular(2 * sx),
            clockwise: false,
          );
        canvas.drawPath(clapper, paint);
        break;

      case AppIconType.camera:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.1, h * 0.27, w * 0.8, h * 0.56),
            Radius.circular(w * 0.12),
          ),
          paint,
        );
        final top = Path()
          ..moveTo(w * 0.33, h * 0.27)
          ..lineTo(w * 0.40, h * 0.15)
          ..lineTo(w * 0.60, h * 0.15)
          ..lineTo(w * 0.67, h * 0.27);
        canvas.drawPath(top, paint);
        canvas.drawCircle(Offset(w * 0.5, h * 0.55), w * 0.14, paint);
        break;

      case AppIconType.vaccine:
        final sx = w / 24.0;
        final sy = h / 24.0;
        canvas.drawLine(
          Offset(18 * sx, 2 * sy),
          Offset(22 * sx, 6 * sy),
          paint,
        );
        canvas.drawLine(
          Offset(17 * sx, 7 * sy),
          Offset(20 * sx, 4 * sy),
          paint,
        );
        canvas.drawLine(
          Offset(19 * sx, 9 * sy),
          Offset(8.7 * sx, 19.3 * sy),
          paint,
        );
        final tipCurve = Path()
          ..moveTo(8.7 * sx, 19.3 * sy)
          ..quadraticBezierTo(6.8 * sx, 21.2 * sy, 4.7 * sx, 19.3 * sy)
          ..quadraticBezierTo(2.8 * sx, 17.2 * sy, 4.7 * sx, 15.3 * sy)
          ..lineTo(15 * sx, 5 * sy);
        canvas.drawPath(tipCurve, paint);
        canvas.drawLine(
          Offset(9 * sx, 11 * sy),
          Offset(13 * sx, 15 * sy),
          paint,
        );
        canvas.drawLine(
          Offset(5 * sx, 19 * sy),
          Offset(2 * sx, 22 * sy),
          paint,
        );
        canvas.drawLine(
          Offset(14 * sx, 4 * sy),
          Offset(20 * sx, 10 * sy),
          paint,
        );
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _AppIconPainter oldDelegate) =>
      oldDelegate.type != type || oldDelegate.color != color;
}
