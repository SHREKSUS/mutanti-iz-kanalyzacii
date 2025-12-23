import 'package:flutter/material.dart';

class MarqueeText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final double speed;

  const MarqueeText({
    super.key,
    required this.text,
    this.style,
    this.speed = 50.0,
  });

  @override
  State<MarqueeText> createState() => _MarqueeTextState();
}

class _MarqueeTextState extends State<MarqueeText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(
        milliseconds: (widget.speed * 100).toInt(),
      ),
    )..repeat();
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textPainter = TextPainter(
          text: TextSpan(
            text: widget.text,
            style: widget.style,
          ),
          maxLines: 1,
          textDirection: TextDirection.ltr,
        );
        textPainter.layout();

        if (textPainter.width <= constraints.maxWidth) {
          return Text(
            widget.text,
            style: widget.style,
            overflow: TextOverflow.ellipsis,
          );
        }

        return AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return ClipRect(
              child: Stack(
                children: [
                  Positioned(
                    left: -(_animation.value * (textPainter.width + 50)),
                    child: Text(
                      widget.text,
                      style: widget.style,
                    ),
                  ),
                  Positioned(
                    left: -(_animation.value * (textPainter.width + 50)) +
                        textPainter.width +
                        50,
                    child: Text(
                      widget.text,
                      style: widget.style,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

