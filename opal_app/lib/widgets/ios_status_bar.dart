import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A faux iOS-style status bar matching the Opal screenshots:
///   9:41  •  signal  •  wifi  •  battery
///
/// Renders above the SafeArea so it visually replaces the real status bar
/// while still keeping content below the system cutouts.
class IosStatusBar extends StatelessWidget {
  final bool darkIcons;
  final String? centerLabel;
  final Widget? trailing;

  const IosStatusBar({
    super.key,
    this.darkIcons = false,
    this.centerLabel,
    this.trailing,
  });

  Color get _fg => darkIcons ? const Color(0xFF000000) : const Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    final viewPadding = MediaQuery.of(context).viewPadding;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: darkIcons
          ? SystemUiOverlayStyle.dark
          : SystemUiOverlayStyle.light,
      child: Container(
        padding: EdgeInsets.only(
          top: viewPadding.top > 0 ? viewPadding.top : 20,
          left: 24,
          right: 24,
          bottom: 6,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '9:41',
              style: TextStyle(
                color: _fg,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
              ),
            ),
            if (centerLabel != null) ...[
              const Spacer(),
              Text(
                centerLabel!,
                style: TextStyle(
                  color: _fg,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
            ] else
              const Spacer(),
            _SignalIcon(color: _fg),
            const SizedBox(width: 6),
            _WifiIcon(color: _fg),
            const SizedBox(width: 6),
            _BatteryIcon(color: _fg),
            if (trailing != null) ...[
              const SizedBox(width: 8),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}

class _SignalIcon extends StatelessWidget {
  final Color color;
  const _SignalIcon({required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 18,
      height: 12,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(4, (i) {
          final h = 4.0 + i * 3;
          return Container(
            margin: const EdgeInsets.only(left: 1.5),
            width: 3,
            height: h,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(1),
            ),
          );
        }),
      ),
    );
  }
}

class _WifiIcon extends StatelessWidget {
  final Color color;
  const _WifiIcon({required this.color});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(16, 12),
      painter: _WifiPainter(color: color),
    );
  }
}

class _WifiPainter extends CustomPainter {
  final Color color;
  _WifiPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final cx = size.width / 2;
    final cy = size.height - 1;

    // Three arcs of decreasing radius.
    for (var i = 0; i < 3; i++) {
      final r = 3.0 + i * 3.5;
      final rect = Rect.fromCircle(center: Offset(cx, cy), radius: r);
      canvas.drawArc(rect, 3.6, 1.85, false, paint..strokeWidth = 1.6..style = PaintingStyle.stroke);
    }
    // Dot at the bottom.
    canvas.drawCircle(Offset(cx, cy), 1.2, paint..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BatteryIcon extends StatelessWidget {
  final Color color;
  const _BatteryIcon({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 13,
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1, style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(3),
      ),
      padding: const EdgeInsets.all(1.4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: 0.78,
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ),
      ),
    );
  }
}
