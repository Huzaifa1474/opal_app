import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/opal_footer.dart';
import '../widgets/opal_bottom_nav.dart';

/// Screen 7 — "Blocks" dashboard.
/// Header  → Now card  → Have-an-issue row  → Upcoming card  →
/// Get More Done horizontal cards  → Active session bar  → bottom nav.
class BlocksScreen extends StatelessWidget {
  const BlocksScreen({super.key});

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
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  const SizedBox(height: 8),
                  // Header.
                  Row(
                    children: [
                      const Text(
                        'Blocks',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      _CircleIcon(
                        color: const Color(0xFF1A1A1A),
                        child: const Icon(Icons.settings_outlined,
                            color: Colors.white, size: 18),
                      ),
                      const SizedBox(width: 10),
                      _CircleIcon(
                        color: const Color(0xFFA8E6CF),
                        child: const Icon(Icons.add,
                            color: Color(0xFF0B1F16), size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  // Now section.
                  const _SectionTitle(text: 'Now'),
                  const SizedBox(height: 10),
                  _BlockCard(
                    icon: Icons.laptop_mac,
                    iconColor: const Color(0xFF888888),
                    title: 'Work Time',
                    subtitle: 'Remaining 1:15:06',
                    badge: const _BlockingBadge(),
                    progress: 0.62,
                  ),
                  const SizedBox(height: 12),
                  // Have-an-issue row.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        'Have an issue?',
                        style: TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.refresh, color: Color(0xFF888888), size: 16),
                      SizedBox(width: 6),
                      Text(
                        'Reload Blocks',
                        style: TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  // Upcoming section.
                  const _SectionTitle(text: 'Upcoming'),
                  const SizedBox(height: 10),
                  _BlockCard(
                    icon: Icons.self_improvement,
                    iconColor: const Color(0xFFFFD166),
                    title: 'Weekend Zen',
                    subtitle: 'Weekends, 9:00 AM - 11:00 AM',
                    badge: const _StartingBadge(
                        label: 'Starting Saturday'),
                  ),
                  const SizedBox(height: 22),
                  // Get More Done.
                  const _SectionTitle(text: 'Get More Done'),
                  const SizedBox(height: 4),
                  const Text(
                    'Maximize your productivity while staying sane.',
                    style: TextStyle(
                      color: Color(0xFF888888),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 120,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        _SuggestionCard(
                          title: 'Laser Focus',
                          subtitle: 'Your daily focus hour',
                          icon: Icons.local_fire_department,
                          iconColor: Color(0xFFFF8A65),
                        ),
                        SizedBox(width: 12),
                        _SuggestionCard(
                          title: 'Rise & Shine',
                          subtitle: 'Wake up without',
                          icon: Icons.wb_sunny_outlined,
                          iconColor: Color(0xFFFFD166),
                        ),
                        SizedBox(width: 12),
                        _SuggestionCard(
                          title: 'Deep Work',
                          subtitle: '90-min focus sprints',
                          icon: Icons.psychology_outlined,
                          iconColor: Color(0xFFB57BFF),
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A).withOpacity(0.9),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.laptop_mac, color: Colors.white, size: 22),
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
                        '1·1:15:07',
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
            const OpalBottomNav(activeIndex: 1),
            const OpalFooter(compact: true),
          ],
        ),
      ),
    );
  }
}

// ── Components ─────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  final Color color;
  final Widget child;
  const _CircleIcon({required this.color, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Center(child: child),
    );
  }
}

class _BlockCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget? badge;
  final double? progress;
  const _BlockCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.badge,
    this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A2A), width: 1),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF222222),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 13,
                        ),
                      ),
                      if (badge != null) ...[
                        const SizedBox(height: 8),
                        badge!,
                      ],
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right,
                    color: Color(0xFF666666), size: 22),
              ],
            ),
          ),
          if (progress != null)
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 3,
                backgroundColor: Colors.transparent,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Color(0xFFA8E6CF)),
              ),
            ),
        ],
      ),
    );
  }
}

class _BlockingBadge extends StatelessWidget {
  const _BlockingBadge();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFF1F3D2C),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: const [
              _PulseDot(color: Color(0xFF4CAF50)),
              SizedBox(width: 6),
              Text(
                'Blocking',
                style: TextStyle(
                  color: Color(0xFF7DD49C),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 8),
              _MiniAppIcon(letter: 'S', color: Color(0xFFFF3B30)),
              SizedBox(width: 4),
              _MiniAppIcon(letter: 'f', color: Color(0xFF1877F2)),
            ],
          ),
        ),
      ],
    );
  }
}

class _PulseDot extends StatelessWidget {
  final Color color;
  const _PulseDot({required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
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
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: Text(
        letter,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _StartingBadge extends StatelessWidget {
  final String label;
  const _StartingBadge({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.access_time, color: Color(0xFFAAAAAA), size: 12),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFAAAAAA),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  const _SuggestionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A2A), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFF222222),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF888888),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
