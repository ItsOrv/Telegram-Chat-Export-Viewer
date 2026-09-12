import 'package:flutter/material.dart';

import '../theme/telegram_colors.dart';

class TelegramAvatarColors {
  TelegramAvatarColors._();

  static const _palette = [
    [Color(0xFFFF885E), Color(0xFFFF516A)],
    [Color(0xFFFFCD6A), Color(0xFFFFA85C)],
    [Color(0xFFA0DE7E), Color(0xFF54CB68)],
    [Color(0xFF82B1FF), Color(0xFF665FFF)],
    [Color(0xFFE0A2F3), Color(0xFFD669ED)],
    [Color(0xFF53EDD6), Color(0xFF28C9B7)],
    [Color(0xFFB2B5BC), Color(0xFF7D7E81)],
  ];

  static List<Color> gradientFor(int id) {
    final i = id.abs() % _palette.length;
    return _palette[i];
  }

  static Color flatFor(int id) => TelegramColors.senderColorFor(id);

  static String initials(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return '?';
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length == 1) {
      final first = parts.first;
      return first.runes.length >= 2
          ? String.fromCharCodes(first.runes.take(1))
          : first;
    }
    final a = String.fromCharCodes(parts.first.runes.take(1));
    final b = String.fromCharCodes(parts.last.runes.take(1));
    return '$a$b';
  }
}
