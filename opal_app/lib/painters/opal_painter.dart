import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Paints an iridescent, opal-stone-like blob with multiple radial gradients
/// layered on top of each other. Used on the welcome & dashboard screens.
class OpalPainter extends CustomPainter {
  final double seed;
  const OpalPainter({this.seed = 0});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w * 0.5;
    final cy = h * 0.55;

    // Base dark oval that anchors the opal.
    canvas.save();
    canvas.translate(cx, cy);

    final baseRadius = w * 0.46;

    // Outer glow.
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF4FB6FF).withOpacity(0.45),
          const Color(0xFF7C5BFF).withOpacity(0.18),
          Colors.transparent,
        ],
        stops: const [0.0, 0.4, 1.0],
      ).createShader(Rect.fromCircle(center: Offset.zero, radius: baseRadius * 1.6));
    canvas.drawCircle(Offset.zero, baseRadius * 1.6, glowPaint);

    // Main opal body — dark base.
    final bodyPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF1B1B2F),
          const Color(0xFF0A0A14),
          Colors.black,
        ],
        stops: const [0.0, 0.6, 1.0],
      ).createShader(Rect.fromCircle(center: Offset.zero, radius: baseRadius));
    canvas.drawOval(
      Rect.fromCircle(center: Offset.zero, radius: baseRadius),
      bodyPaint,
    );

    // Iridescent colour patches — layered translucent blobs.
    final patches = <_Patch>[
      _Patch(const Offset(-0.25, -0.15), 0.55, const Color(0xFF34C7FF), 0.85),
      _Patch(const Offset(0.18, -0.22), 0.48, const Color(0xFF6BFFB8), 0.80),
      _Patch(const Offset(0.05, 0.10), 0.55, const Color(0xFFB57BFF), 0.78),
      _Patch(const Offset(-0.18, 0.20), 0.50, const Color(0xFFFF6FB5), 0.72),
      _Patch(const Offset(0.28, 0.18), 0.42, const Color(0xFFFFD166), 0.70),
      _Patch(const Offset(-0.05, -0.30), 0.38, const Color(0xFFFFFFFF), 0.55),
    ];

    for (final p in patches) {
      final center = Offset(p.offset.dx * baseRadius, p.offset.dy * baseRadius);
      final r = p.radius * baseRadius;
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            p.color.withOpacity(p.alpha),
            p.color.withOpacity(p.alpha * 0.4),
            p.color.withOpacity(0.0),
          ],
          stops: const [0.0, 0.55, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: r));
      canvas.drawCircle(center, r, paint);
    }

    // Soft specular highlights.
    final highlight = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.85),
          Colors.white.withOpacity(0.0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(-baseRadius * 0.25, -baseRadius * 0.32),
          radius: baseRadius * 0.35,
        ),
      );
    canvas.drawCircle(
      Offset(-baseRadius * 0.25, -baseRadius * 0.32),
      baseRadius * 0.35,
      highlight,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant OpalPainter oldDelegate) => seed != oldDelegate.seed;
}

class _Patch {
  final Offset offset;
  final double radius;
  final Color color;
  final double alpha;
  const _Patch(this.offset, this.radius, this.color, this.alpha);
}

/// Mountain + lake background for the Work-Time session screen.
/// Pure gradients — no external assets.
class MountainBackgroundPainter extends CustomPainter {
  const MountainBackgroundPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Sky — soft dawn gradient.
    final sky = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF9FC9E8),
          Color(0xFFCDE3F0),
          Color(0xFFE8F1F4),
        ],
        stops: [0.0, 0.55, 1.0],
      ).createShader(Rect.fromLTRB(0, 0, w, h * 0.55));
    canvas.drawRect(Rect.fromLTRB(0, 0, w, h * 0.55), sky);

    // Far mountain range.
    final farMtn = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF6E8FA8), Color(0xFF9DB4CC)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTRB(0, h * 0.28, w, h * 0.55));
    final farPath = Path()
      ..moveTo(0, h * 0.55)
      ..lineTo(w * 0.08, h * 0.42)
      ..lineTo(w * 0.18, h * 0.48)
      ..lineTo(w * 0.30, h * 0.36)
      ..lineTo(w * 0.42, h * 0.45)
      ..lineTo(w * 0.55, h * 0.34)
      ..lineTo(w * 0.68, h * 0.43)
      ..lineTo(w * 0.80, h * 0.38)
      ..lineTo(w * 0.92, h * 0.46)
      ..lineTo(w, h * 0.42)
      ..lineTo(w, h * 0.55)
      ..close();
    canvas.drawPath(farPath, farMtn);

    // Near mountain range — darker.
    final nearMtn = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF3E5872), Color(0xFF5C7A95)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTRB(0, h * 0.40, w, h * 0.62));
    final nearPath = Path()
      ..moveTo(0, h * 0.62)
      ..lineTo(w * 0.12, h * 0.48)
      ..lineTo(w * 0.22, h * 0.52)
      ..lineTo(w * 0.36, h * 0.40)
      ..lineTo(w * 0.50, h * 0.50)
      ..lineTo(w * 0.64, h * 0.44)
      ..lineTo(w * 0.78, h * 0.52)
      ..lineTo(w * 0.90, h * 0.46)
      ..lineTo(w, h * 0.50)
      ..lineTo(w, h * 0.62)
      ..close();
    canvas.drawPath(nearPath, nearMtn);

    // Forest strip at the shore line.
    final forest = Paint()..color = const Color(0xFF2B3E4F);
    canvas.drawRect(Rect.fromLTRB(0, h * 0.60, w, h * 0.63), forest);

    // Lake — turquoise reflection.
    final lake = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF3FA7B5),
          Color(0xFF1F6B83),
          Color(0xFF0E3D55),
        ],
      ).createShader(Rect.fromLTRB(0, h * 0.62, w, h));
    canvas.drawRect(Rect.fromLTRB(0, h * 0.62, w, h), lake);

    // Subtle lake highlights.
    final shimmer = Paint()
      ..color = Colors.white.withOpacity(0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    for (var i = 0; i < 6; i++) {
      final y = h * 0.66 + i * h * 0.05;
      canvas.drawLine(
        Offset(w * (0.15 + i * 0.02), y),
        Offset(w * (0.85 - i * 0.02), y),
        shimmer,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
