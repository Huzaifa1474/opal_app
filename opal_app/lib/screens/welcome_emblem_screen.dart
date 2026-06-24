import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/opal_footer.dart';

/// Screen 2 — Welcome variant with a circular laurel-wreath emblem.
/// The emblem reads "THE FOCUS COMPANY" (top) and "SISTE PERTURBATIONIBUS"
/// (bottom), with "MMXX" Roman numerals at the centre.
class WelcomeEmblemScreen extends StatelessWidget {
  const WelcomeEmblemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050816),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: [
            IosStatusBar(
              centerLabel: 'Opal',
              trailing: GestureDetector(
                onTap: () {},
                child: const Text(
                  'Sign In',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const Spacer(flex: 1),
                    SizedBox(
                      width: 260,
                      height: 260,
                      child: CustomPaint(painter: _LaurelEmblemPainter()),
                    ),
                    const Spacer(flex: 1),
                    const Text(
                      'Welcome to Opal',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Starting today, you can get back more than 6 years of your life.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                        height: 1.45,
                      ),
                    ),
                    const Spacer(flex: 2),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                        ),
                        onPressed: () =>
                            Navigator.pushNamed(context, '/phone-usage'),
                        child: const Text(
                          'Get Started',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            const OpalFooter(),
          ],
        ),
      ),
    );
  }
}

class _LaurelEmblemPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.46;

    // Outer thin ring.
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = const Color(0xFFB9A86A),
    );
    // Inner ring.
    canvas.drawCircle(
      center,
      radius - 6,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.6
        ..color = const Color(0xFFB9A86A).withOpacity(0.6),
    );

    // Laurel wreath — two symmetric leafy arcs on left & right.
    _drawLaurelBranch(canvas, center, radius, left: true);
    _drawLaurelBranch(canvas, center, radius, left: false);

    // Curved text: "THE FOCUS COMPANY" (top) and "SISTE PERTURBATIONIBUS" (bottom).
    _drawCurvedText(
      canvas,
      center,
      radius - 16,
      'THE FOCUS COMPANY',
      top: true,
    );
    _drawCurvedText(
      canvas,
      center,
      radius - 16,
      'SISTE PERTURBATIONIBUS',
      top: false,
    );

    // Central "opal" mark — small iridescent blob.
    final opalCenter = Offset(center.dx, center.dy - 6);
    final opalR = radius * 0.22;
    final glow = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF4FB6FF).withOpacity(0.7),
          const Color(0xFF7C5BFF).withOpacity(0.25),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: opalCenter, radius: opalR * 1.6));
    canvas.drawCircle(opalCenter, opalR * 1.6, glow);

    final body = Paint()
      ..shader = RadialGradient(
        colors: const [
          Color(0xFF1B1B2F),
          Color(0xFF0A0A14),
          Colors.black,
        ],
      ).createShader(Rect.fromCircle(center: opalCenter, radius: opalR));
    canvas.drawOval(
      Rect.fromCircle(center: opalCenter, radius: opalR),
      body,
    );

    for (final p in [
      [Offset(-0.2, -0.1), const Color(0xFF34C7FF)],
      [Offset(0.18, -0.15), const Color(0xFF6BFFB8)],
      [Offset(0.05, 0.15), const Color(0xFFB57BFF)],
      [Offset(-0.15, 0.18), const Color(0xFFFF6FB5)],
    ]) {
      final c = Offset(
        opalCenter.dx + (p[0] as Offset).dx * opalR,
        opalCenter.dy + (p[0] as Offset).dy * opalR,
      );
      final color = p[1] as Color;
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            color.withOpacity(0.8),
            color.withOpacity(0.3),
            color.withOpacity(0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: opalR * 0.6));
      canvas.drawCircle(c, opalR * 0.6, paint);
    }

    // Specular highlight.
    final hl = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.8),
          Colors.white.withOpacity(0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(opalCenter.dx - opalR * 0.25, opalCenter.dy - opalR * 0.3),
          radius: opalR * 0.4,
        ),
      );
    canvas.drawCircle(
      Offset(opalCenter.dx - opalR * 0.25, opalCenter.dy - opalR * 0.3),
      opalR * 0.4,
      hl,
    );

    // "MMXX" below the opal.
    final tp = TextPainter(
      text: const TextSpan(
        text: 'MMXX',
        style: TextStyle(
          color: Color(0xFFD8C58A),
          fontSize: 14,
          letterSpacing: 4,
          fontWeight: FontWeight.w500,
          fontFamily: 'serif',
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(
      canvas,
      Offset(center.dx - tp.width / 2, center.dy + radius * 0.30),
    );
  }

  void _drawLaurelBranch(
    Canvas canvas,
    Offset center,
    double radius, {
    required bool left,
  }) {
    final paint = Paint()
      ..color = const Color(0xFFB9A86A)
      ..style = PaintingStyle.fill
      ..strokeWidth = 1.4;

    // Main curved stem from bottom up to top — leaving a gap at the very top.
    final sign = left ? -1 : 1;
    final startAngle = left ? (90 + 25) * math.pi / 180 : (90 - 25) * math.pi / 180;
    final endAngle = left ? (270 - 25) * math.pi / 180 : (270 + 25) * math.pi / 180;

    // Stem as stroked arc.
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 18),
      left ? -math.pi / 2 - (math.pi - 0.85) : -math.pi / 2 + 0.05,
      left ? (math.pi - 0.85) - 0.05 : (math.pi - 0.9),
      false,
      Paint()
        ..color = const Color(0xFFB9A86A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    // Leaves along the stem.
    final leafCount = 9;
    for (var i = 0; i < leafCount; i++) {
      final t = i / (leafCount - 1);
      // Sweep from bottom (≈95°) up to top (≈85°) — but only on one side.
      final angleDeg = (left ? 95 : 85) - (left ? -1 : 1) * (190 * t);
      final ang = angleDeg * math.pi / 180;
      final leafCenter = Offset(
        center.dx + (radius - 18) * math.cos(ang),
        center.dy + (radius - 18) * math.sin(ang),
      );
      // Leaf orientation — alternate inward/outward.
      final outward = i.isEven;
      _drawLeaf(canvas, leafCenter, ang + (outward ? -0.5 : 0.5) * (left ? 1 : -1), paint);
    }
  }

  void _drawLeaf(Canvas canvas, Offset center, double angle, Paint paint) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);

    final path = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(4, -3, 10, 0)
      ..quadraticBezierTo(4, 3, 0, 0);
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  void _drawCurvedText(
    Canvas canvas,
    Offset center,
    double radius, {
    required String text,
    required bool top,
  }) {
    final style = const TextStyle(
      color: Color(0xFFD8C58A),
      fontSize: 10,
      letterSpacing: 2.5,
      fontWeight: FontWeight.w600,
    );

    // Measure each char.
    final chars = text.split('');
    final widths = <double>[];
    var total = 0.0;
    for (final ch in chars) {
      final tp = TextPainter(
        text: TextSpan(text: ch, style: style),
        textDirection: TextDirection.ltr,
      )..layout();
      widths.add(tp.width);
      total += tp.width;
    }
    // Sweep angle needed.
    final sweep = total / radius;
    // Start angle.
    final baseAngle = top ? -math.pi / 2 : math.pi / 2;
    final start = baseAngle - (top ? sweep / 2 : -sweep / 2);

    var acc = 0.0;
    for (var i = 0; i < chars.length; i++) {
      final w = widths[i];
      final mid = acc + w / 2;
      acc += w;
      final angle = top ? start + mid / radius : start - mid / radius;
      final tp = TextPainter(
        text: TextSpan(text: chars[i], style: style),
        textDirection: TextDirection.ltr,
      )..layout();
      final pos = Offset(
        center.dx + radius * math.cos(angle) - tp.width / 2,
        center.dy + radius * math.sin(angle) - tp.height / 2,
      );
      // Rotate text tangentially.
      canvas.save();
      canvas.translate(pos.dx + tp.width / 2, pos.dy + tp.height / 2);
      canvas.rotate(angle + (top ? math.pi / 2 : -math.pi / 2));
      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
