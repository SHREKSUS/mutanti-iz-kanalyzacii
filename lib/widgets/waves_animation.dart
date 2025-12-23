import 'dart:math' as math;
import 'package:flutter/material.dart';

class WavesAnimation extends StatefulWidget {
  const WavesAnimation({super.key});

  @override
  State<WavesAnimation> createState() => _WavesAnimationState();
}

class _WavesAnimationState extends State<WavesAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: WavesPainter(_controller.value),
          size: Size.infinite,
        );
      },
    );
  }
}

class WavesPainter extends CustomPainter {
  final double animationValue;

  WavesPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = Colors.blue.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    final paint2 = Paint()
      ..color = Colors.blue.withOpacity(0.2)
      ..style = PaintingStyle.fill;

    // First wave
    final path1 = Path();
    path1.moveTo(0, size.height * 0.5);
    for (double x = 0; x <= size.width; x++) {
      final y = size.height * 0.5 +
          (size.height * 0.1) *
              math.sin((x / size.width * 2 * math.pi) + (animationValue * 2 * math.pi));
      path1.lineTo(x, y);
    }
    path1.lineTo(size.width, size.height);
    path1.lineTo(0, size.height);
    path1.close();
    canvas.drawPath(path1, paint1);

    // Second wave
    final path2 = Path();
    path2.moveTo(0, size.height * 0.6);
    for (double x = 0; x <= size.width; x++) {
      final y = size.height * 0.6 +
          (size.height * 0.08) *
              math.sin((x / size.width * 2 * math.pi) - (animationValue * 2 * math.pi));
      path2.lineTo(x, y);
    }
    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(WavesPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}

