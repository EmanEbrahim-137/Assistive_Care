import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AutiGuardLogo extends StatelessWidget {
  final double size;
  final bool showWordmark;

  const AutiGuardLogo({
    super.key,
    this.size = 112,
    this.showWordmark = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surface,
            border: Border.all(color: AppColors.sageBorder, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.14),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          padding: EdgeInsets.all(size * 0.14),
          child: CustomPaint(
            painter: _AutiGuardShieldPainter(),
          ),
        ),
        if (showWordmark) ...[
          const SizedBox(height: 20),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Text.rich(
              const TextSpan(
                children: [
                  TextSpan(
                    text: 'Auti',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryDark,
                      letterSpacing: 0.4,
                    ),
                  ),
                  TextSpan(
                    text: 'Guard',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: AppColors.secondary,
                      letterSpacing: 0.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _AutiGuardShieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Protective Shield Path
    final shieldPath = Path()
      ..moveTo(w * 0.5, h * 0.04)
      ..cubicTo(w * 0.72, h * 0.06, w * 0.88, h * 0.12, w * 0.90, h * 0.18)
      ..lineTo(w * 0.90, h * 0.48)
      ..cubicTo(w * 0.90, h * 0.74, w * 0.70, h * 0.89, w * 0.50, h * 0.96)
      ..cubicTo(w * 0.30, h * 0.89, w * 0.10, h * 0.74, w * 0.10, h * 0.48)
      ..lineTo(w * 0.10, h * 0.18)
      ..cubicTo(w * 0.12, h * 0.12, w * 0.28, h * 0.06, w * 0.5, h * 0.04)
      ..close();

    final shieldPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.primary,
          AppColors.primaryDark,
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));

    canvas.drawPath(shieldPath, shieldPaint);

    // Subtle inner highlight ring on shield
    final innerBorderPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.24)
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    canvas.save();
    canvas.translate(w * 0.06, h * 0.06);
    canvas.scale(0.88, 0.88);
    canvas.drawPath(shieldPath, innerBorderPaint);
    canvas.restore();

    // Gentle heart-pulse wave inside shield
    final pulsePath = Path()
      ..moveTo(w * 0.24, h * 0.52)
      ..lineTo(w * 0.36, h * 0.52)
      ..lineTo(w * 0.43, h * 0.37)
      ..lineTo(w * 0.51, h * 0.64)
      ..lineTo(w * 0.59, h * 0.44)
      ..lineTo(w * 0.64, h * 0.52)
      ..lineTo(w * 0.76, h * 0.52);

    final pulsePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = math.max(2.6, w * 0.045)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    canvas.drawPath(pulsePath, pulsePaint);

    // Small protective care dot above pulse
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.25),
      w * 0.042,
      Paint()..color = const Color(0xFFDFF0E6),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
