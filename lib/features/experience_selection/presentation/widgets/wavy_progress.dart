import 'package:flutter/material.dart';
import 'dart:math' as math;

class WavyProgressIndicator extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final Color activeColor;
  final Color inactiveColor;
  final double height;

  const WavyProgressIndicator({
    super.key,
    required this.progress,
    this.activeColor = const Color(0xFF8B8FFF), // Light purple from image
    this.inactiveColor = const Color(0xFF4A4A4A), // Dark grey from image
    this.height = 20.0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _WavyProgressPainter(
          progress: progress,
          activeColor: activeColor,
          inactiveColor: inactiveColor,
        ),
      ),
    );
  }
}

class _WavyProgressPainter extends CustomPainter {
  final double progress;
  final Color activeColor;
  final Color inactiveColor;
  final Paint _activePaint;
  final Paint _inactivePaint;

  _WavyProgressPainter({
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
  }) : _activePaint = Paint()
         ..color = activeColor
         ..style = PaintingStyle.stroke
         ..strokeWidth = 2.5
         ..strokeCap = StrokeCap.round,
       _inactivePaint = Paint()
         ..color = inactiveColor
         ..style = PaintingStyle.stroke
         ..strokeWidth = 2.5
         ..strokeCap = StrokeCap.round;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _createWavePath(size);

    // Draw the inactive (background) wave
    canvas.drawPath(path, _inactivePaint);

    // Draw the active (foreground) wave
    // We clip the canvas to only show the part of the wave
    // that corresponds to the progress.
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width * progress, size.height));
    canvas.drawPath(path, _activePaint);
  }

  Path _createWavePath(Size size) {
    final path = Path();
    final waveHeight = size.height * 0.2;
    final waveAmplitude = waveHeight * 0.5;
    final waveFrequency = 16.0;
    final waveLength = size.width / waveFrequency;

    path.moveTo(0, waveHeight);
    for (double x = 0; x <= size.width; x++) {
      final y =
          waveHeight + math.sin((x / waveLength) * 2 * math.pi) * waveAmplitude;
      path.lineTo(x, y);
    }
    return path;
  }

  @override
  bool shouldRepaint(covariant _WavyProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.inactiveColor != inactiveColor;
  }
}
