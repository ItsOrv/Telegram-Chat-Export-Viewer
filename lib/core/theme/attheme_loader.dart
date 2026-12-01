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
