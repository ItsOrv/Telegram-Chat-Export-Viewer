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
