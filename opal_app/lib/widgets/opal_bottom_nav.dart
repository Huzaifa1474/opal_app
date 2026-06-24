import 'package:flutter/material.dart';

/// Bottom tab bar used on the dashboard / blocks screens.
/// Five items: Home, Add, Sleep, Trophy, Profile.
class OpalBottomNav extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int>? onTap;
  const OpalBottomNav({super.key, this.activeIndex = 0, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _NavItem(
            active: activeIndex == 0,
            icon: _HomeIcon(),
            onTap: () => onTap?.call(0),
          ),
          _NavItem(
            active: activeIndex == 1,
            icon: _AddIcon(),
            onTap: () => onTap?.call(1),
          ),
          _NavItem(
            active: activeIndex == 2,
            icon: _SleepIcon(),
            onTap: () => onTap?.call(2),
          ),
          _NavItem(
            active: activeIndex == 3,
            icon: _TrophyIcon(),
            onTap: () => onTap?.call(3),
          ),
          _NavItem(
            active: activeIndex == 4,
            icon: _ProfileIcon(),
            onTap: () => onTap?.call(4),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final bool active;
  final Widget icon;
  final VoidCallback onTap;
  const _NavItem({required this.active, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 44,
        height: 32,
        child: Center(
          child: Opacity(
            opacity: active ? 1 : 0.45,
            child: icon,
          ),
        ),
      ),
    );
  }
}

// ── Hand-rolled SVG-ish icons to match the Opal screenshots ──────────────

class _HomeIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
    );
  }
}

class _AddIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Icon(Icons.add, color: Colors.black, size: 18),
    );
  }
}

class _SleepIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(painter: _BedPainter()),
    );
  }
}

class _BedPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    final w = size.width;
    final h = size.height;
    // Bed outline: head post, mattress, leg
    final path = Path()
      ..moveTo(4, h - 4)
      ..lineTo(4, 8)
      ..moveTo(4, 14)
      ..lineTo(w - 4, 14)
      ..lineTo(w - 4, h - 4)
      ..moveTo(2, h - 4)
      ..lineTo(w - 2, h - 4)
      // Pillow
      ..moveTo(6, 8)
      ..lineTo(11, 8)
      ..lineTo(11, 14);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TrophyIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(painter: _TrophyPainter()),
    );
  }
}

class _TrophyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    final w = size.width;
    final h = size.height;

    final cup = Path()
      ..moveTo(w * 0.3, h * 0.25)
      ..lineTo(w * 0.7, h * 0.25)
      ..cubicTo(w * 0.7, h * 0.55, w * 0.6, h * 0.6, w * 0.5, h * 0.6)
      ..cubicTo(w * 0.4, h * 0.6, w * 0.3, h * 0.55, w * 0.3, h * 0.25)
      ..close();
    canvas.drawPath(cup, paint);

    // Handles
    canvas.drawArc(
      Rect.fromLTWH(w * 0.12, h * 0.28, w * 0.18, h * 0.18),
      -1.6,
      3.2,
      false,
      paint,
    );
    canvas.drawArc(
      Rect.fromLTWH(w * 0.7, h * 0.28, w * 0.18, h * 0.18),
      -1.6,
      3.2,
      false,
      paint,
    );

    // Stem & base
    canvas.drawLine(Offset(w * 0.5, h * 0.6), Offset(w * 0.5, h * 0.78), paint);
    canvas.drawLine(Offset(w * 0.32, h * 0.82), Offset(w * 0.68, h * 0.82), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ProfileIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(painter: _ProfilePainter()),
    );
  }
}

class _ProfilePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;

    final w = size.width;
    final h = size.height;

    canvas.drawCircle(Offset(w * 0.5, h * 0.36), h * 0.18, paint);
    canvas.drawArc(
      Rect.fromLTWH(w * 0.18, h * 0.62, w * 0.64, h * 0.6),
      3.5,
      2.0,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
