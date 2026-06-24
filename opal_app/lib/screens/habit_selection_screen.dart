import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/opal_footer.dart';

/// Screen 4 — "What habit would you like to change?" multi-select radio list.
class HabitSelectionScreen extends StatefulWidget {
  const HabitSelectionScreen({super.key});

  @override
  State<HabitSelectionScreen> createState() => _HabitSelectionScreenState();
}

class _HabitSelectionScreenState extends State<HabitSelectionScreen> {
  final _habits = <String>[
    'Using the phone while driving',
    'Ignoring people around you',
    'Scrolling first thing in morning',
    'Using my phone in bed',
    'Constantly checking on my phone',
    'Feeling bad after using my phone',
    'Interrupting my work',
    'Mindless scrolling',
  ];
  final _selected = <String>{};

  bool get _canContinue => _selected.isNotEmpty;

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
                      'What habit would you like to change?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Select one or multiple',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFBDBDBD),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.zero,
                        itemCount: _habits.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 4),
                        itemBuilder: (context, i) {
                          final h = _habits[i];
                          final selected = _selected.contains(h);
                          return _HabitRow(
                            label: h,
                            selected: selected,
                            onTap: () => setState(() {
                              if (selected) {
                                _selected.remove(h);
                              } else {
                                _selected.add(h);
                              }
                            }),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _canContinue
                              ? Colors.white
                              : const Color(0xFF1A1A1A),
                          foregroundColor:
                              _canContinue ? Colors.black : const Color(0xFF888888),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                        ),
                        onPressed: _canContinue
                            ? () => Navigator.pushNamed(context, '/plan')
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

class _HabitRow extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _HabitRow({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? const Color(0xFF0099FF) : Colors.transparent,
                border: Border.all(
                  color: selected
                      ? const Color(0xFF0099FF)
                      : const Color(0xFF888888),
                  width: 2,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
