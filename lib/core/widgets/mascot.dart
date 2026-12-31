import 'package:flutter/material.dart';
import 'package:birrly/app/theme.dart';

enum MascotMood { happy, worried, sad, sleepy }

class MascotWidget extends StatelessWidget {
  const MascotWidget({
    super.key,
    this.size = 40,
    this.mood = MascotMood.happy,
  });

  final double size;
  final MascotMood mood;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<BirrlyColors>() ?? BirrlyColors.light;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return CustomPaint(
      size: Size(size, size),
      painter: MascotPainter(
        mood: mood,
        isDark: isDark,
        sproutColor: isDark ? const Color(0xFF34D399) : colors.pine,
        coinColor: isDark ? const Color(0xFFF59E0B) : const Color(0xFFF59E0B),
      ),
    );
  }
}

class MascotPainter extends CustomPainter {
  MascotPainter({
    required this.mood,
    required this.isDark,
    required this.coinColor,
    required this.sproutColor,
  });

  final MascotMood mood;
  final bool isDark;
  final Color coinColor;
  final Color sproutColor;

  // Facial features always use warm dark espresso/charcoal so Birrly NEVER turns into a ghost
  static const Color faceInkColor = Color(0xFF1E1A17);

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final center = Offset(s / 2, s * 0.58);
    final coinRadius = s * 0.38;

    // In dark mode: draw a warm golden ambient glow behind the coin so it sits plushly on dark background
    if (isDark) {
      final glowPaint = Paint()
        ..color = const Color(0xFFF59E0B).withValues(alpha: 0.16)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, coinRadius * 0.30);
      canvas.drawCircle(center, coinRadius * 1.06, glowPaint);
    }

    // 1. Sprout at the top
    final sproutPaint = Paint()
      ..color = sproutColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final stemTop = Offset(s / 2, s * 0.20);
    final stemBottom = Offset(s / 2, s * 0.28);
    final stemPaint = Paint()
      ..color = sproutColor
      ..strokeWidth = s * 0.045
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(stemBottom, stemTop, stemPaint);

    if (mood == MascotMood.sad) {
      // Drooping leaves
      final leftLeaf = Path()
        ..moveTo(stemTop.dx, stemTop.dy)
        ..quadraticBezierTo(s * 0.22, s * 0.22, s * 0.20, s * 0.36)
        ..quadraticBezierTo(s * 0.35, s * 0.34, stemTop.dx, stemTop.dy);
      canvas.drawPath(leftLeaf, sproutPaint);

      final rightLeaf = Path()
        ..moveTo(stemTop.dx, stemTop.dy)
        ..quadraticBezierTo(s * 0.78, s * 0.22, s * 0.80, s * 0.36)
        ..quadraticBezierTo(s * 0.65, s * 0.34, stemTop.dx, stemTop.dy);
      canvas.drawPath(rightLeaf, sproutPaint);
    } else if (mood == MascotMood.worried) {
      // Tilted / slightly lower leaves
      final leftLeaf = Path()
        ..moveTo(stemTop.dx, stemTop.dy)
        ..quadraticBezierTo(s * 0.24, s * 0.16, s * 0.20, s * 0.24)
        ..quadraticBezierTo(s * 0.34, s * 0.26, stemTop.dx, stemTop.dy);
      canvas.drawPath(leftLeaf, sproutPaint);

      final rightLeaf = Path()
        ..moveTo(stemTop.dx, stemTop.dy)
        ..quadraticBezierTo(s * 0.76, s * 0.10, s * 0.82, s * 0.16)
        ..quadraticBezierTo(s * 0.68, s * 0.20, stemTop.dx, stemTop.dy);
      canvas.drawPath(rightLeaf, sproutPaint);
    } else {
      // Happy / sleepy: upright perky rounded leaves
      final lPath = Path()
        ..moveTo(stemTop.dx, stemTop.dy)
        ..quadraticBezierTo(s * 0.20, s * 0.06, s * 0.18, s * 0.18)
        ..quadraticBezierTo(s * 0.32, s * 0.24, stemTop.dx, stemTop.dy);
      canvas.drawPath(lPath, sproutPaint);

      final rPath = Path()
        ..moveTo(stemTop.dx, stemTop.dy)
        ..quadraticBezierTo(s * 0.80, s * 0.06, s * 0.82, s * 0.18)
        ..quadraticBezierTo(s * 0.68, s * 0.24, stemTop.dx, stemTop.dy);
      canvas.drawPath(rPath, sproutPaint);
    }

    // 2. Coin Body with rich warm golden gradient & plush depth
    final coinPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.25, -0.30),
        radius: 0.95,
        colors: isDark
            ? [
                const Color(0xFFFDE68A),
                const Color(0xFFF59E0B),
                const Color(0xFFB45309),
              ]
            : [
                const Color(0xFFFEF3C7),
                const Color(0xFFF59E0B),
                const Color(0xFFD97706),
              ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: coinRadius))
      ..isAntiAlias = true;
    canvas.drawCircle(center, coinRadius, coinPaint);

    // Inner rim line for a subtle polished coin bezel
    final rimPaint = Paint()
      ..color = (isDark ? const Color(0xFFFEF3C7) : const Color(0xFF78350F))
          .withValues(alpha: isDark ? 0.25 : 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.022;
    canvas.drawCircle(center, coinRadius * 0.86, rimPaint);

    // Cute glossy highlight shine on the top-left of the coin
    final glossPaint = Paint()
      ..color = Colors.white.withValues(alpha: isDark ? 0.32 : 0.38)
      ..style = PaintingStyle.fill;
    final glossPath = Path()
      ..addOval(Rect.fromCenter(
        center: Offset(center.dx - coinRadius * 0.42, center.dy - coinRadius * 0.42),
        width: coinRadius * 0.36,
        height: coinRadius * 0.18,
      ));
    canvas.save();
    canvas.translate(center.dx - coinRadius * 0.42, center.dy - coinRadius * 0.42);
    canvas.rotate(-0.7);
    canvas.translate(-(center.dx - coinRadius * 0.42), -(center.dy - coinRadius * 0.42));
    canvas.drawPath(glossPath, glossPaint);
    canvas.restore();

    // 3. Rosy Blush Cheeks (Warm peach-pink Kawaii glow)
    final blushPaint = Paint()
      ..color = const Color(0xFFFF6584).withValues(alpha: isDark ? 0.45 : 0.40)
      ..style = PaintingStyle.fill;

    final eyeY = center.dy - coinRadius * 0.10;
    final leftEyeX = center.dx - coinRadius * 0.34;
    final rightEyeX = center.dx + coinRadius * 0.34;
    final eyeRadius = s * 0.048;

    final blushY = eyeY + eyeRadius * 1.6;
    final leftBlushX = leftEyeX - eyeRadius * 0.4;
    final rightBlushX = rightEyeX + eyeRadius * 0.4;
    final blushWidth = s * 0.10;
    final blushHeight = s * 0.052;

    canvas.drawOval(
      Rect.fromCenter(center: Offset(leftBlushX, blushY), width: blushWidth, height: blushHeight),
      blushPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(rightBlushX, blushY), width: blushWidth, height: blushHeight),
      blushPaint,
    );

    // 4. Face & Expressions - ALWAYS dark charcoal ink so it never becomes a ghost
    final facePaint = Paint()
      ..color = faceInkColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final strokePaint = Paint()
      ..color = faceInkColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.038
      ..strokeCap = StrokeCap.round;

    final whiteSparkle = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    switch (mood) {
      case MascotMood.happy:
        // Sparkling anime eyes with double twinkle highlights
        canvas.drawCircle(Offset(leftEyeX, eyeY), eyeRadius, facePaint);
        canvas.drawCircle(Offset(rightEyeX, eyeY), eyeRadius, facePaint);

        // Big sparkles (top-left)
        canvas.drawCircle(
          Offset(leftEyeX - eyeRadius * 0.32, eyeY - eyeRadius * 0.32),
          eyeRadius * 0.42,
          whiteSparkle,
        );
        canvas.drawCircle(
          Offset(rightEyeX - eyeRadius * 0.32, eyeY - eyeRadius * 0.32),
          eyeRadius * 0.42,
          whiteSparkle,
        );

        // Tiny sparkles (bottom-right)
        canvas.drawCircle(
          Offset(leftEyeX + eyeRadius * 0.36, eyeY + eyeRadius * 0.36),
          eyeRadius * 0.22,
          whiteSparkle,
        );
        canvas.drawCircle(
          Offset(rightEyeX + eyeRadius * 0.36, eyeY + eyeRadius * 0.36),
          eyeRadius * 0.22,
          whiteSparkle,
        );

        // Joyful open cute smile with sweet little tongue
        final mouthTop = center.dy + coinRadius * 0.12;
        final mouthBottom = center.dy + coinRadius * 0.42;
        final mouthWidth = coinRadius * 0.28;

        final mouthPath = Path()
          ..moveTo(center.dx - mouthWidth, mouthTop)
          ..quadraticBezierTo(center.dx, mouthBottom + coinRadius * 0.08, center.dx + mouthWidth, mouthTop)
          ..close();
        canvas.drawPath(mouthPath, facePaint);

        // Pink tongue inside mouth
        canvas.save();
        canvas.clipPath(mouthPath);
        final tonguePaint = Paint()..color = const Color(0xFFFF7E95);
        canvas.drawCircle(
          Offset(center.dx, mouthBottom + coinRadius * 0.02),
          mouthWidth * 0.72,
          tonguePaint,
        );
        canvas.restore();
        break;

      case MascotMood.worried:
        // Big glistening eyes, tilted cute eyebrows, soft wobbly mouth
        canvas.drawCircle(Offset(leftEyeX, eyeY), eyeRadius * 1.05, facePaint);
        canvas.drawCircle(Offset(rightEyeX, eyeY), eyeRadius * 1.05, facePaint);

        // Big reflective sparkles
        canvas.drawCircle(
          Offset(leftEyeX - eyeRadius * 0.28, eyeY - eyeRadius * 0.28),
          eyeRadius * 0.44,
          whiteSparkle,
        );
        canvas.drawCircle(
          Offset(rightEyeX - eyeRadius * 0.28, eyeY - eyeRadius * 0.28),
          eyeRadius * 0.44,
          whiteSparkle,
        );

        // Worried soft eyebrows
        final browPaint = Paint()
          ..color = faceInkColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = s * 0.028
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(
          Offset(leftEyeX - eyeRadius * 1.1, eyeY - eyeRadius * 1.8),
          Offset(leftEyeX + eyeRadius * 0.8, eyeY - eyeRadius * 1.2),
          browPaint,
        );
        canvas.drawLine(
          Offset(rightEyeX + eyeRadius * 1.1, eyeY - eyeRadius * 1.8),
          Offset(rightEyeX - eyeRadius * 0.8, eyeY - eyeRadius * 1.2),
          browPaint,
        );

        // Soft curved slightly wavy mouth
        final mouth = Path()
          ..moveTo(center.dx - coinRadius * 0.20, center.dy + coinRadius * 0.24)
          ..quadraticBezierTo(
            center.dx - coinRadius * 0.05,
            center.dy + coinRadius * 0.16,
            center.dx,
            center.dy + coinRadius * 0.22,
          )
          ..quadraticBezierTo(
            center.dx + coinRadius * 0.05,
            center.dy + coinRadius * 0.26,
            center.dx + coinRadius * 0.20,
            center.dy + coinRadius * 0.18,
          );
        canvas.drawPath(mouth, strokePaint);
        break;

      case MascotMood.sad:
        // Big teary anime eyes with glassy reflections, gentle frown & teardrop
        canvas.drawCircle(Offset(leftEyeX, eyeY), eyeRadius * 1.05, facePaint);
        canvas.drawCircle(Offset(rightEyeX, eyeY), eyeRadius * 1.05, facePaint);

        canvas.drawCircle(
          Offset(leftEyeX - eyeRadius * 0.25, eyeY - eyeRadius * 0.25),
          eyeRadius * 0.45,
          whiteSparkle,
        );
        canvas.drawCircle(
          Offset(rightEyeX - eyeRadius * 0.25, eyeY - eyeRadius * 0.25),
          eyeRadius * 0.45,
          whiteSparkle,
        );

        // Soft sad brows
        final browPaint = Paint()
          ..color = faceInkColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = s * 0.028
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(
          Offset(leftEyeX - eyeRadius * 0.8, eyeY - eyeRadius * 1.2),
          Offset(leftEyeX + eyeRadius * 1.1, eyeY - eyeRadius * 1.8),
          browPaint,
        );
        canvas.drawLine(
          Offset(rightEyeX - eyeRadius * 1.1, eyeY - eyeRadius * 1.8),
          Offset(rightEyeX + eyeRadius * 0.8, eyeY - eyeRadius * 1.2),
          browPaint,
        );

        // Cute little trembling frown
        final frown = Path()
          ..moveTo(center.dx - coinRadius * 0.18, center.dy + coinRadius * 0.32)
          ..quadraticBezierTo(
            center.dx,
            center.dy + coinRadius * 0.18,
            center.dx + coinRadius * 0.18,
            center.dy + coinRadius * 0.32,
          );
        canvas.drawPath(frown, strokePaint);

        // A glistening cute tear on the right cheek
        final tearPaint = Paint()
          ..color = const Color(0xFF45A2B0)
          ..style = PaintingStyle.fill;
        final tear = Path()
          ..moveTo(rightEyeX + eyeRadius * 1.6, eyeY + eyeRadius * 1.2)
          ..quadraticBezierTo(
            rightEyeX + eyeRadius * 2.3,
            eyeY + eyeRadius * 2.6,
            rightEyeX + eyeRadius * 1.6,
            eyeY + eyeRadius * 3.2,
          )
          ..quadraticBezierTo(
            rightEyeX + eyeRadius * 0.9,
            eyeY + eyeRadius * 2.6,
            rightEyeX + eyeRadius * 1.6,
            eyeY + eyeRadius * 1.2,
          );
        canvas.drawPath(tear, tearPaint);

        // White sparkle highlight on tear
        canvas.drawCircle(
          Offset(rightEyeX + eyeRadius * 1.45, eyeY + eyeRadius * 2.5),
          eyeRadius * 0.20,
          whiteSparkle,
        );
        break;

      case MascotMood.sleepy:
        // Sweet curved sleeping eye arcs (◜ ◡ ◝)
        final eyeLinePaint = Paint()
          ..color = faceInkColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = s * 0.038
          ..strokeCap = StrokeCap.round;

        final leftClosedEye = Path()
          ..moveTo(leftEyeX - eyeRadius * 1.3, eyeY + eyeRadius * 0.2)
          ..quadraticBezierTo(
            leftEyeX,
            eyeY - eyeRadius * 0.9,
            leftEyeX + eyeRadius * 1.3,
            eyeY + eyeRadius * 0.2,
          );
        canvas.drawPath(leftClosedEye, eyeLinePaint);

        final rightClosedEye = Path()
          ..moveTo(rightEyeX - eyeRadius * 1.3, eyeY + eyeRadius * 0.2)
          ..quadraticBezierTo(
            rightEyeX,
            eyeY - eyeRadius * 0.9,
            rightEyeX + eyeRadius * 1.3,
            eyeY + eyeRadius * 0.2,
          );
        canvas.drawPath(rightClosedEye, eyeLinePaint);

        final calmSmile = Path()
          ..moveTo(center.dx - coinRadius * 0.16, center.dy + coinRadius * 0.18)
          ..quadraticBezierTo(
            center.dx,
            center.dy + coinRadius * 0.28,
            center.dx + coinRadius * 0.16,
            center.dy + coinRadius * 0.18,
          );
        canvas.drawPath(calmSmile, strokePaint);
        break;
    }
  }

  @override
  bool shouldRepaint(covariant MascotPainter oldDelegate) =>
      oldDelegate.mood != mood ||
      oldDelegate.isDark != isDark ||
      oldDelegate.coinColor != coinColor ||
      oldDelegate.sproutColor != sproutColor;
}
