import 'dart:math' as math;
import 'package:flutter/material.dart';

class TabWaveTransition extends StatefulWidget {
  final Widget child;
  final int currentIndex;
  final int previousIndex;

  const TabWaveTransition({
    super.key,
    required this.child,
    required this.currentIndex,
    required this.previousIndex,
  });

  @override
  State<TabWaveTransition> createState() => _TabWaveTransitionState();
}

class _TabWaveTransitionState extends State<TabWaveTransition>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _animation.addStatusListener((status) {
      if (status == AnimationStatus.completed || status == AnimationStatus.dismissed) {
        setState(() {
          _isAnimating = false;
        });
      }
    });
  }

  @override
  void didUpdateWidget(TabWaveTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      setState(() {
        _isAnimating = true;
      });
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAnimating) {
      return widget.child;
    }
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        if (_animation.value == 0 || _animation.value == 1) {
          return widget.child;
        }
        return Stack(
          children: [
            widget.child,
            IgnorePointer(
              child: CustomPaint(
                painter: WaveTransitionPainter(
                  _animation.value,
                  widget.currentIndex > widget.previousIndex,
                ),
                size: Size.infinite,
              ),
            ),
          ],
        );
      },
    );
  }
}

class WaveTransitionPainter extends CustomPainter {
  final double progress;
  final bool isForward;

  WaveTransitionPainter(this.progress, this.isForward);

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0 || progress == 1) return;

    final opacity = (1 - progress.abs()) * 0.4;
    final paint = Paint()
      ..color = Colors.blue.withOpacity(opacity)
      ..style = PaintingStyle.fill;

    final direction = isForward ? 1.0 : -1.0;
    final waveOffset = progress * size.width * direction * 1.5;

    // Create wave path
    final path = Path();
    final startY = size.height * 0.2;
    path.moveTo(0, startY);

    for (double x = 0; x <= size.width; x++) {
      final waveX = (x / size.width) + (waveOffset / size.width);
      final y = startY +
          (size.height * 0.15) *
              math.sin((waveX * 6 * math.pi) + (progress * 4 * math.pi));
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);

    // Second wave for more effect
    final path2 = Path();
    final startY2 = size.height * 0.25;
    path2.moveTo(0, startY2);

    for (double x = 0; x <= size.width; x++) {
      final waveX = (x / size.width) + (waveOffset / size.width);
      final y = startY2 +
          (size.height * 0.1) *
              math.sin((waveX * 8 * math.pi) - (progress * 4 * math.pi));
      path2.lineTo(x, y);
    }

    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();

    final paint2 = Paint()
      ..color = Colors.blue.withOpacity(opacity * 0.6)
      ..style = PaintingStyle.fill;
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(WaveTransitionPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isForward != isForward;
  }
}

