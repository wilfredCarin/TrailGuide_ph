import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// Drawn placeholder. Replace with a real MapLibre map later.
/// [progress] (0 to 1) moves the hiker dot along the drawn trail.
class TrailMap extends StatelessWidget {
  final double? height;
  final double progress;
  final bool offTrail;

  const TrailMap({super.key, this.height, this.progress = 0, this.offTrail = false});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Trail map',
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: CustomPaint(painter: MapPainter(progress, offTrail), size: Size.infinite),
      ),
    );
  }
}

class MapPainter extends CustomPainter {
  final double progress;
  final bool offTrail;

  MapPainter(this.progress, this.offTrail);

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

    // Put the hiker dot at `progress` along the drawn trail.
    final metric = path.computeMetrics().first;
    final tangent = metric.getTangentForOffset(metric.length * progress.clamp(0.0, 1.0));
    final you = tangent?.position ?? Offset(s.width * 0.1, s.height * 0.9);
    canvas.drawCircle(you, 12, Paint()..color = Colors.white);
    canvas.drawCircle(you, 8, Paint()..color = offTrail ? AppColors.rust : AppColors.blue);
  }

  @override
  bool shouldRepaint(covariant MapPainter old) =>
      old.progress != progress || old.offTrail != offTrail;
}
