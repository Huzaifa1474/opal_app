import 'package:flutter/material.dart';
import '../widgets/ios_status_bar.dart';
import '../widgets/opal_footer.dart';

/// Screen 6 — "How old are you?" vertical wheel-style age picker.
/// Uses a ListWheelScrollView with a magnifier to mimic the iOS picker look.
class AgeSelectionScreen extends StatefulWidget {
  const AgeSelectionScreen({super.key});

  @override
  State<AgeSelectionScreen> createState() => _AgeSelectionScreenState();
}

class _AgeSelectionScreenState extends State<AgeSelectionScreen> {
  static const _ages = List<int>.generate(83, (i) => i + 13); // 13..95
  late final FixedExtentScrollController _controller;
  int _selected = 9; // index → 22

  @override
  void initState() {
    super.initState();
    _controller = FixedExtentScrollController(initialItem: _selected);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
                onTap: () => Navigator.pushNamed(context, '/home'),
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    color: Color(0xFFAAAAAA),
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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 24),
                    const Text(
                      'How old are you?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'So we can suggest the best setup for you.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFE0E0E0),
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Selection highlight band.
                          Positioned(
                            top: 0,
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Container(
                                height: 56,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 0),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF222222),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                            ),
                          ),
                          // Wheel.
                          ListWheelScrollView.useDelegate(
                            controller: _controller,
                            itemExtent: 52,
                            perspective: 0.0035,
                            diameterRatio: 1.6,
                            physics: const FixedExtentScrollPhysics(),
                            onSelectedItemChanged: (i) =>
                                setState(() => _selected = i),
                            childDelegate: ListWheelChildBuilderDelegate(
                              childCount: _ages.length,
                              builder: (context, i) {
                                final isSel = i == _selected;
                                return Center(
                                  child: Text(
                                    _ages[i].toString(),
                                    style: TextStyle(
                                      color: isSel
                                          ? Colors.white
                                          : const Color(0xFF666666),
                                      fontSize: isSel ? 34 : 24,
                                      fontWeight: isSel
                                          ? FontWeight.w700
                                          : FontWeight.w400,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          // Top & bottom fade gradients.
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            height: 80,
                            child: IgnorePointer(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black,
                                      Colors.black.withOpacity(0),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            height: 80,
                            child: IgnorePointer(
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      Colors.black,
                                      Colors.black.withOpacity(0),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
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
                        onPressed: () =>
                            Navigator.pushNamed(context, '/home'),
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
