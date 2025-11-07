import 'package:flutter/material.dart';

class NextButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isEnabled;
  final double? width;

  const NextButton({
    super.key,
    this.onPressed,
    this.isEnabled = true,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled ? onPressed : null,
      child: isEnabled
          ? // When enabled: background blurred by 50%, text and icon at full opacity
            SizedBox(
              height: 56,
              width: width ?? double.infinity,
              child: Stack(
                children: [
                  // Blurred background
                  Opacity(
                    opacity: 0.5, // 50% opacity for background
                    child: Container(
                      decoration: BoxDecoration(
                        // Linear gradient border (outer container)
                        borderRadius: BorderRadius.circular(8),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF101010), Color(0xFFFFFFFF)],
                        ),
                        border: Border.all(
                          style: BorderStyle.solid,
                          color: Color(0xFF999999),
                          width: 1,
                        ),
                        // Box shadow with blur
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.4),
                            blurRadius: 40,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          // Radial gradient background (direct, no border)
                          borderRadius: BorderRadius.circular(8),
                          gradient: const RadialGradient(
                            radius: 7,
                            colors: [
                              Color(0xFF999999),
                              Color(0xFF222222),
                              Color(0xFF999999),
                            ],
                            tileMode: TileMode.clamp,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Text and icon at full opacity
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Next',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'SpaceGrotesk',
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Image.asset(
                          'assets/icons/next.png',
                          width: 14,
                          height: 14,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          : // When disabled: border + shadow + opacity
            Opacity(
              opacity: 0.3, // 30% opacity when not enabled
              child: SizedBox(
                height: 56,
                width: width ?? double.infinity,
                child: Container(
                  decoration: BoxDecoration(
                    // Linear gradient border (outer container)
                    borderRadius: BorderRadius.circular(8),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF101010), Color(0xFFFFFFFF)],
                    ),
                    border: Border.all(
                      style: BorderStyle.solid,
                      color: Color(0xFF999999),
                      width: 1,
                    ),
                    // Box shadow with blur when disabled
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 40,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Container(
                    // Inner container with 1px margin to create border effect
                    margin: const EdgeInsets.all(1.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      // Radial gradient background
                      gradient: const RadialGradient(
                        radius: 7,
                        colors: [
                          Color(0xFF999999),
                          Color(0xFF222222),
                          Color(0xFF999999),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Next',
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'SpaceGrotesk',
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Image.asset(
                            'assets/icons/next.png',
                            width: 14,
                            height: 14,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
