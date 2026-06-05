import 'dart:io';

import 'package:flutter/material.dart';

class AtthemeColors {
  final Color? appBar;
  final Color? background;
  final Color? bubbleOut;
  final Color? bubbleIn;
  final Color? accent;
  final Color? link;
  final Color? textPrimary;
  final Color? textSecondary;
  final Color? divider;
  final Color? dateChip;

  const AtthemeColors({
    this.appBar,
    this.background,
    this.bubbleOut,
    this.bubbleIn,
    this.accent,
    this.link,
    this.textPrimary,
    this.textSecondary,
    this.divider,
    this.dateChip,
  });

  bool get isEmpty =>
      appBar == null &&
      background == null &&
      bubbleOut == null &&
      bubbleIn == null &&
      accent == null &&
      link == null &&
      textPrimary == null &&
      textSecondary == null &&
      divider == null &&
      dateChip == null;

  Map<String, String> toMap() {
    String? hex(Color? c) {
      if (c == null) return null;
      final value = c.toARGB32();
      return value.toRadixString(16).padLeft(8, '0');
    }
    final out = <String, String>{};
    void put(String key, String? v) {
      if (v != null) out[key] = v;
    }
    put('appBar', hex(appBar));
    put('background', hex(background));
    put('bubbleOut', hex(bubbleOut));
    put('bubbleIn', hex(bubbleIn));
    put('accent', hex(accent));
    put('link', hex(link));
    put('textPrimary', hex(textPrimary));
    put('textSecondary', hex(textSecondary));
    put('divider', hex(divider));
    put('dateChip', hex(dateChip));
    return out;
  }

  factory AtthemeColors.fromMap(Map<String, String> map) {
    Color? c(String key) {
      final v = map[key];
      if (v == null) return null;
      return Color(int.parse(v, radix: 16));
    }
    return AtthemeColors(
      appBar: c('appBar'),
      background: c('background'),
      bubbleOut: c('bubbleOut'),
      bubbleIn: c('bubbleIn'),
      accent: c('accent'),
      link: c('link'),
      textPrimary: c('textPrimary'),
      textSecondary: c('textSecondary'),
      divider: c('divider'),
      dateChip: c('dateChip'),
    );
  }
}

class AtthemeLoader {
  AtthemeLoader._();

  static Future<AtthemeColors?> fromFile(String path) async {
    final file = File(path);
    if (!file.existsSync()) return null;
    final bytes = await file.readAsBytes();
    final ascii = String.fromCharCodes(bytes);
    final lines = ascii.split('\n');
    final values = <String, int>{};

    for (final line in lines) {
      final eq = line.indexOf('=');
      if (eq <= 0) continue;
      final key = line.substring(0, eq).trim();
      final raw = line.substring(eq + 1).trim();
      final value = _parseColor(raw);
      if (value != null) values[key] = value;
    }

    if (values.isEmpty) return null;

    Color? from(List<String> keys) {
      for (final k in keys) {
        final v = values[k];
        if (v != null) return Color(v);
      }
      return null;
    }

    return AtthemeColors(
      appBar: from([
        'actionBarDefault',
        'windowBackgroundWhite',
      ]),
      background: from([
        'chat_wallpaper',
        'chats_background',
        'windowBackgroundGray',
      ]),
      bubbleOut: from([
        'chat_outBubble',
        'chat_outBubbleSelected',
      ]),
      bubbleIn: from([
        'chat_inBubble',
        'chat_inBubbleSelected',
      ]),
      accent: from([
        'windowBackgroundWhiteBlueText',
        'chats_secretIcon',
        'chats_actionIcon',
      ]),
      link: from([
        'chat_messageLinkIn',
        'chat_linkSelectBackground',
      ]),
      textPrimary: from([
        'chat_messageTextIn',
        'windowBackgroundWhiteBlackText',
      ]),
      textSecondary: from([
        'chat_messageTextOut',
        'windowBackgroundWhiteGrayText',
        'chats_message',
      ]),
      divider: from([
        'divider',
        'actionBarDefaultIcon',
      ]),
      dateChip: from([
        'chat_serviceBackground',
        'chat_serviceText',
      ]),
    );
  }

  static int? _parseColor(String raw) {
    var s = raw.trim();
    if (s.startsWith('#')) s = s.substring(1);
    final n = int.tryParse(s, radix: 16);
    if (n == null) return null;
    if (s.length <= 6) return 0xFF000000 | n;
    return n;
  }
}
