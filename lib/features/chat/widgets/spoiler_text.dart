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
