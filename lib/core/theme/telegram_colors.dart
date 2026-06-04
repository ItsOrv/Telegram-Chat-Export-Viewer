import 'package:flutter/material.dart';

class TelegramColors {
  TelegramColors._();

  static const appBar = Color(0xFF517DA2);
  static const appBarDark = Color(0xFF242F3D);

  static const chatBackground = Color(0xFFE6EBEE);
  static const chatBackgroundDark = Color(0xFF0E1621);

  static const bubbleOut = Color(0xFFEFFDDE);
  static const bubbleIn = Color(0xFFFFFFFF);
  static const bubbleOutDark = Color(0xFF2B5278);
  static const bubbleInDark = Color(0xFF182533);

  static const textPrimary = Color(0xFF000000);
  static const textPrimaryDark = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFF707579);
  static const textSecondaryDark = Color(0xFF7D8E98);

  static const link = Color(0xFF2678B6);
  static const linkDark = Color(0xFF6CACE0);

  static const timeOut = Color(0xFF6CC264);
  static const timeIn = Color(0xFFA1AAB3);
  static const timeOutDark = Color(0xFF7DC97A);
  static const timeInDark = Color(0xFF6D7F8B);

  static const divider = Color(0xFFE6E6E6);
  static const dividerDark = Color(0xFF1F2A37);

  static const dateChip = Color(0x66000000);
  static const serviceMessage = Color(0x66000000);

  static const replyBar = Color(0xFF3A9DE0);

  static const senderColors = [
    Color(0xFFE17076),
    Color(0xFFEDA86C),
    Color(0xFFA695E7),
    Color(0xFF7BC862),
    Color(0xFF65AADD),
    Color(0xFFEE7AAE),
    Color(0xFF6EC9CB),
  ];

  static Color senderColorFor(int id) {
    final i = id.abs() % senderColors.length;
    return senderColors[i];
  }
}
