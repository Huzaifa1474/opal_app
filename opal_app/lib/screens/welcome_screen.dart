import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/opal_footer.dart';

/// Screen 1 — Welcome screen with a cluster of opal stones as the hero.
/// Layout:
///   • status bar with centered "Opal" + "Sign In" trailing
///   • hero: cluster of iridescent opals painted on a black canvas
///   • "Welcome to Opal"
///   • "Starting today, you can get back more than 6 years of your life."
///   • white "Get Started" button
///   • Opal · curated by Mobbin footer
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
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
              child: Stack(
                children: [
                  // Hero: opal cluster on a black field.
                  Positioned.fill(
                    child: CustomPaint(painter: _OpalClusterPainter()),
                  ),
                  // Bottom-aligned text + button.
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: 32,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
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
                        const SizedBox(height: 12),
                        const Text(
                          'Starting today, you can get back more than 6 years of your life.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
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
                            onPressed: () => Navigator.pushNamed(
                              context,
                              '/welcome-emblem',
                            ),
                            child: const Text(
                              'Get Started',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const OpalFooter(),
          ],
        ),
      ),
    );
  }
}

/// Paints a central iridescent opal plus a couple of smaller satellite opals
/// — the look from screen 1 of the Opal onboarding sequence.
class _OpalClusterPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Faint backdrop glow.
    final bg = Paint()
      ..shader = RadialGradient(
        center: Alignment(0, -0.2),
        colors: [
          const Color(0xFF1B2240).withOpacity(0.7),
          Colors.black,
        ],
        radius: 0.8,
      ).createShader(Rect.fromLTRB(0, 0, w, h));
    canvas.drawRect(Rect.fromLTRB(0, 0, w, h), bg);

    // Central opal.
    _drawOpal(canvas, Offset(w * 0.5, h * 0.38), w * 0.32);
    // Right satellite.
    _drawOpal(canvas, Offset(w * 0.78, h * 0.55), w * 0.14, dim: 0.7);
    // Left satellite.
    _drawOpal(canvas, Offset(w * 0.22, h * 0.6), w * 0.10, dim: 0.55);
  }

  void _drawOpal(Canvas canvas, Offset center, double r, {double dim = 1.0}) {
    // Outer glow.
    final glow = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF4FB6FF).withOpacity(0.40 * dim),
          const Color(0xFF7C5BFF).withOpacity(0.15 * dim),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: r * 1.7));
    canvas.drawCircle(center, r * 1.7, glow);

    // Body.
    final body = Paint()
      ..shader = RadialGradient(
        colors: const [
          Color(0xFF1B1B2F),
          Color(0xFF0A0A14),
          Colors.black,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: r));
    canvas.drawOval(
      Rect.fromCircle(center: center, radius: r),
      body,
    );

    final patches = <_P>[
      _P(Offset(-0.25, -0.15), 0.55, const Color(0xFF34C7FF), 0.85 * dim),
      _P(Offset(0.18, -0.22), 0.48, const Color(0xFF6BFFB8), 0.80 * dim),
      _P(Offset(0.05, 0.10), 0.55, const Color(0xFFB57BFF), 0.78 * dim),
      _P(Offset(-0.18, 0.22), 0.50, const Color(0xFFFF6FB5), 0.72 * dim),
      _P(Offset(0.28, 0.18), 0.42, const Color(0xFFFFD166), 0.70 * dim),
    ];
    for (final p in patches) {
      final c = Offset(center.dx + p.o.dx * r, center.dy + p.o.dy * r);
      final pr = p.r * r;
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            p.c.withOpacity(p.a),
            p.c.withOpacity(p.a * 0.4),
            p.c.withOpacity(0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: pr));
      canvas.drawCircle(c, pr, paint);
    }

    // Specular highlight.
    final hl = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withOpacity(0.85 * dim),
          Colors.white.withOpacity(0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(center.dx - r * 0.25, center.dy - r * 0.32),
          radius: r * 0.4,
        ),
      );
    canvas.drawCircle(
      Offset(center.dx - r * 0.25, center.dy - r * 0.32),
      r * 0.4,
      hl,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _P {
  final Offset o;
  final double r;
  final Color c;
  final double a;
  const _P(this.o, this.r, this.c, this.a);
}
