import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/opal_footer.dart';

/// Screen 5 — "How do you plan to use Opal?" 3-option card selector.
class PlanUsageScreen extends StatefulWidget {
  const PlanUsageScreen({super.key});

  @override
  State<PlanUsageScreen> createState() => _PlanUsageScreenState();
}

class _PlanUsageScreenState extends State<PlanUsageScreen> {
  int? _selected;

  static const _options = <_PlanOption>[
    _PlanOption(
      label: 'On my Own',
      icon: '👑',
      iconColor: Color(0xFFFFC75A),
    ),
    _PlanOption(
      label: 'With my Family or Kids',
      icon: '👨‍👩‍👧',
      iconColor: Color(0xFF7BC8F6),
    ),
    _PlanOption(
      label: 'With my Friends',
      icon: '👯',
      iconColor: Color(0xFFFFD166),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: [
            const IosStatusBar(centerLabel: 'Opal'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 28),
                    const Text(
                      'How do you plan to use Opal?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 36),
                    ...List.generate(_options.length, (i) {
                      final o = _options[i];
                      final selected = _selected == i;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _PlanCard(
                          option: o,
                          selected: selected,
                          onTap: () => setState(() => _selected = i),
                        ),
                      );
                    }),
                    const Spacer(),
                    SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _selected != null
                              ? Colors.white
                              : const Color(0xFF2A2A2A),
                          foregroundColor: _selected != null
                              ? Colors.black
                              : const Color(0xFF888888),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                        ),
                        onPressed: _selected != null
                            ? () => Navigator.pushNamed(context, '/age')
                            : null,
                        child: const Text(
                          'Continue',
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

class _PlanOption {
  final String label;
  final String icon;
  final Color iconColor;
  const _PlanOption({
    required this.label,
    required this.icon,
    required this.iconColor,
  });
}

class _PlanCard extends StatelessWidget {
  final _PlanOption option;
  final bool selected;
  final VoidCallback onTap;
  const _PlanCard({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C1E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? Colors.white : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 30,
              child: Text(
                option.icon,
                style: const TextStyle(fontSize: 22),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                option.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected ? Colors.white : const Color(0xFF666666),
                  width: 2,
                ),
                color: selected ? Colors.white : Colors.transparent,
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.black, size: 14)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
