import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/opal_footer.dart';
import '../widgets/opal_bottom_nav.dart';
import '../painters/opal_painter.dart';

/// Screen 8 — Main Opal dashboard.
/// Header  → glowing opal hero  → stats bar  → daily insights  →
/// active session bar  → bottom nav.
class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: [
            const IosStatusBar(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Header.
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                    child: Row(
                      children: [
                        const Text(
                          'Opal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Spacer(),
                        // Flame streak badge.
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1F2A1F),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: const [
                              Icon(Icons.local_fire_department,
                                  color: Color(0xFFFFD166), size: 16),
                              SizedBox(width: 4),
                              Text(
                                '4',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                            color: const Color(0xFFA8E6CF),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Text(
                            'Get PRO',
                            style: TextStyle(
                              color: Color(0xFF0B1F16),
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Icon(Icons.ios_share,
                            color: Colors.white, size: 22),
                      ],
                    ),
                  ),
                  // Hero: glowing opal.
                  SizedBox(
                    height: 280,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(painter: OpalPainter()),
                        ),
                      ],
                    ),
                  ),
                  // Stats bar.
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: const [
                        Expanded(
                          child: _Stat(
                            label: 'FOCUS',
                            value: '100%',
                            valueColor: Color(0xFFA8E6CF),
                          ),
                        ),
                        Expanded(
                          child: _Stat(
                            label: 'SCREEN TIME',
                            value: '3m 21s',
                            trailing: Icon(Icons.chevron_right,
                                color: Color(0xFF666666), size: 18),
                          ),
                        ),
                        Expanded(
                          child: _Stat(
                            label: 'CULPRITS',
                            customValue: _CulpritIcons(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Daily Insights.
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Text(
                              'Daily Insights',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Today's update on your focus",
                          style: TextStyle(
                            color: Color(0xFF888888),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF141414),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                                color: const Color(0xFF2A2A2A), width: 1),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1F2A1F),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.people_alt,
                                    color: Color(0xFFA8E6CF), size: 20),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: RichText(
                                  text: const TextSpan(
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      height: 1.4,
                                    ),
                                    children: [
                                      TextSpan(text: 'Your screen time was '),
                                      TextSpan(
                                        text: '88%',
                                        style: TextStyle(
                                          color: Color(0xFF7DD49C),
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      TextSpan(
                                          text:
                                              ' lower than yesterday. Great work!'),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            // Active session bar.
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(Icons.laptop_mac, color: Colors.white, size: 20),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Work Time',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '1·5:24:09',
                        style: TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 36,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () =>
                          Navigator.pushNamed(context, '/work-time'),
                      icon: const Icon(Icons.pause, size: 18),
                      label: const Text(
                        'Break',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const OpalBottomNav(activeIndex: 0),
            const OpalFooter(compact: true),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String? value;
  final Widget? trailing;
  final Widget? customValue;
  final Color? valueColor;
  const _Stat({
    required this.label,
    this.value,
    this.trailing,
    this.customValue,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF888888),
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 6),
        if (customValue != null)
          customValue!
        else
          Row(
            children: [
              Text(
                value!,
                style: TextStyle(
                  color: valueColor ?? Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
      ],
    );
  }
}

class _CulpritIcons extends StatelessWidget {
  const _CulpritIcons();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        _MiniAppIcon(letter: 'S', color: Color(0xFFFF3B30)),
        SizedBox(width: 6),
        _MiniAppIcon(letter: 'f', color: Color(0xFF1877F2)),
      ],
    );
  }
}

class _MiniAppIcon extends StatelessWidget {
  final String letter;
  final Color color;
  const _MiniAppIcon({required this.letter, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      alignment: Alignment.center,
      child: Text(
        letter,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
