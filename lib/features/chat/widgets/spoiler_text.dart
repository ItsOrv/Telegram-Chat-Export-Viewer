import 'dart:math' as math;

import 'package:flutter/material.dart';

class SpoilerText extends StatefulWidget {
  const SpoilerText({super.key, required this.text, required this.style});

  final String text;
  final TextStyle style;

  @override
  State<SpoilerText> createState() => _SpoilerTextState();
}

class _SpoilerTextState extends State<SpoilerText>
    with SingleTickerProviderStateMixin {
  bool _revealed = false;
  late AnimationController _shimmer;

  @override
  void initState() {
    super.initState();
    _shimmer = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _shimmer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _revealed = !_revealed),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: _revealed
            ? Text(widget.text, style: widget.style)
            : AnimatedBuilder(
                key: const ValueKey('hidden'),
                animation: _shimmer,
                builder: (context, _) {
                  return CustomPaint(
                    painter: _SpoilerPainter(
                      progress: _shimmer.value,
                      color: widget.style.color ?? Colors.white,
                    ),
                    child: Opacity(
                      opacity: 0,
                      child: Text(widget.text, style: widget.style),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class _SpoilerPainter extends CustomPainter {
  _SpoilerPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  static final _rand = math.Random(13);
  static final _dots = List.generate(
      80,
      (_) => Offset(_rand.nextDouble(), _rand.nextDouble()));

  @override
  void paint(Canvas canvas, Size size) {
    final paintDot = Paint()..color = color.withValues(alpha: 0.65);
    for (final d in _dots) {
      final x = d.dx * size.width;
      final y = d.dy * size.height;
      final phase = (d.dx + d.dy + progress) % 1.0;
      final r = 0.8 + (math.sin(phase * math.pi * 2) + 1) * 0.6;
      canvas.drawCircle(Offset(x, y), r, paintDot);
    }
  }

  @override
  bool shouldRepaint(covariant _SpoilerPainter old) =>
      old.progress != progress || old.color != color;
}
