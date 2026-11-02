import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/telegram_colors.dart';

class TelegramWallpaper extends StatelessWidget {
  const TelegramWallpaper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Container(
      color: TelegramColors.chatBackgroundOf(brightness),
      child: CustomPaint(
        painter: _DoodlePatternPainter(brightness: brightness),
        child: child,
      ),
    );
  }
}

class _DoodlePatternPainter extends CustomPainter {
  _DoodlePatternPainter({required this.brightness});

  final Brightness brightness;

  @override
  void paint(Canvas canvas, Size size) {
    final dotColor = brightness == Brightness.dark
        ? const Color(0x14FFFFFF)
        : const Color(0x14000000);

    final paintDot = Paint()..color = dotColor;
    final paintGlow = Paint()..color = dotColor.withValues(alpha: 0.04);

    const cellSize = 110.0;
    const dotSize = 2.4;
    final rand = math.Random(42);

    final cols = (size.width / cellSize).ceil() + 1;
    final rows = (size.height / cellSize).ceil() + 1;

    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final baseX = c * cellSize;
        final baseY = r * cellSize;
        final variant = (r + c) % 4;

        switch (variant) {
          case 0:
            _drawCircle(canvas, baseX + 22, baseY + 18, dotSize, paintDot);
            _drawCircle(canvas, baseX + 22, baseY + 18, dotSize * 2.2, paintGlow);
            break;
          case 1:
            _drawCircle(canvas, baseX + 70, baseY + 36, dotSize, paintDot);
            _drawArc(canvas, baseX + 60, baseY + 70, 18, paintDot);
            break;
          case 2:
            _drawTriangle(canvas, baseX + 38, baseY + 60, 8, paintDot);
            break;
          case 3:
            _drawCircle(canvas, baseX + 90, baseY + 84, dotSize, paintDot);
            _drawCircle(
                canvas,
                baseX + 14 + rand.nextDouble() * 8,
                baseY + 30 + rand.nextDouble() * 8,
                dotSize,
                paintDot);
            break;
        }
      }
    }
  }

  void _drawCircle(Canvas canvas, double x, double y, double r, Paint p) {
    canvas.drawCircle(Offset(x, y), r, p);
  }

  void _drawArc(Canvas canvas, double x, double y, double r, Paint p) {
    final rect = Rect.fromCircle(center: Offset(x, y), radius: r);
    final stroke = Paint()
      ..color = p.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    canvas.drawArc(rect, math.pi * 0.1, math.pi * 1.2, false, stroke);
  }

  void _drawTriangle(Canvas canvas, double x, double y, double size, Paint p) {
    final stroke = Paint()
      ..color = p.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final path = Path()
      ..moveTo(x, y - size)
      ..lineTo(x + size, y + size * 0.7)
      ..lineTo(x - size, y + size * 0.7)
      ..close();
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(covariant _DoodlePatternPainter oldDelegate) =>
      oldDelegate.brightness != brightness;
}
