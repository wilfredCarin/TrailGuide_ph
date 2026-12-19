import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// Drawn placeholder. Replace with a real MapLibre map later.
class TrailMap extends StatelessWidget {
  final double? height;
  final Offset dot;

  const TrailMap({super.key, this.height, this.dot = const Offset(0.1, 0.9)});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Trail map',
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: CustomPaint(painter: MapPainter(dot), size: Size.infinite),
      ),
    );
  }
}

class MapPainter extends CustomPainter {
  final Offset dot;

  MapPainter(this.dot);

  @override
  void paint(Canvas canvas, Size s) {
    canvas.drawRect(Offset.zero & s, Paint()..color = AppColors.mapGreen);

    final contour = Paint()
      ..color = AppColors.contour
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (final k in [1.0, 0.7, 0.4]) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(s.width * 0.65, s.height / 2),
          width: s.width * k,
          height: s.height * 0.9 * k,
        ),
        contour,
      );
    }

    final path = Path()
      ..moveTo(s.width * 0.1, s.height * 0.9)
      ..cubicTo(s.width * 0.25, s.height * 0.8, s.width * 0.2, s.height * 0.6,
          s.width * 0.4, s.height * 0.55)
      ..cubicTo(s.width * 0.6, s.height * 0.5, s.width * 0.65, s.height * 0.35,
          s.width * 0.67, s.height * 0.3);
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.green
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );

    final summit = Offset(s.width * 0.67, s.height * 0.3);
    canvas.drawCircle(summit, 10, Paint()..color = Colors.white);
    canvas.drawCircle(summit, 7, Paint()..color = AppColors.rust);

    final you = Offset(s.width * dot.dx, s.height * dot.dy);
    canvas.drawCircle(you, 12, Paint()..color = Colors.white);
    canvas.drawCircle(you, 8, Paint()..color = AppColors.blue);
  }

  @override
  bool shouldRepaint(covariant MapPainter old) => old.dot != dot;
}
