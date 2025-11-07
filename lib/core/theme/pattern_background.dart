import 'package:flutter/material.dart';

class PatternBackground extends StatelessWidget {
  final Widget child;

  const PatternBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      // This is the base color of the app
      color: const Color(0xFF101010),
      // The Stack lets us layer the pattern behind the content
      child: Stack(
        children: [
          // This Container draws the repeating background image
          // Positioned.fill ensures it covers the entire screen
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/wave_pattern.png'),
                  // When using repeat, fit should be none or not specified
                  repeat: ImageRepeat.repeat,
                  // Make the pattern subtle, just like in the screenshots
                  opacity: 0.2,
                ),
              ),
            ),
          ),
          // This is the actual screen content (e.g., your Scaffold)
          child,
        ],
      ),
    );
  }
}
