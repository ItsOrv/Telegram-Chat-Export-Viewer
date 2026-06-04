import 'package:flutter/material.dart';

class TelegramColors {
  TelegramColors._();

  static const appBarLight = Color(0xFF527DA3);
  static const appBarDark = Color(0xFF212D3B);

  static const surfaceLight = Color(0xFFFFFFFF);
  static const surfaceDark = Color(0xFF212D3B);

  static const chatBackgroundLight = Color(0xFFE6EBEE);
  static const chatBackgroundDark = Color(0xFF17212B);

  static const bubbleOutLight = Color(0xFFEFFDDE);
  static const bubbleInLight = Color(0xFFFFFFFF);
  static const bubbleOutDark = Color(0xFF2B5278);
  static const bubbleInDark = Color(0xFF182533);

  static const textPrimaryLight = Color(0xFF000000);
  static const textPrimaryDark = Color(0xFFFFFFFF);
  static const textSecondaryLight = Color(0xFF707579);
  static const textSecondaryDark = Color(0xFF7D8E98);

  static const accentLight = Color(0xFF3390EC);
  static const accentDark = Color(0xFF6AB3F3);

  static const linkLight = Color(0xFF168ACD);
  static const linkDark = Color(0xFF6AB3F3);

  static const timeOutLight = Color(0xFF6CC264);
  static const timeInLight = Color(0xFFA1AAB3);
  static const timeOutDark = Color(0xFF7DC97A);
  static const timeInDark = Color(0xFF7D8E98);

  static const dividerLight = Color(0xFFE5E5E5);
  static const dividerDark = Color(0xFF101921);

  static const dateChip = Color(0x66000000);
  static const dateChipDark = Color(0x99162032);
  static const serviceMessage = Color(0x66000000);
  static const serviceMessageDark = Color(0x99162032);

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

  static Color appBarOf(Brightness b) =>
      b == Brightness.dark ? appBarDark : appBarLight;
  static Color surfaceOf(Brightness b) =>
      b == Brightness.dark ? surfaceDark : surfaceLight;
  static Color chatBackgroundOf(Brightness b) =>
      b == Brightness.dark ? chatBackgroundDark : chatBackgroundLight;
  static Color bubbleOutOf(Brightness b) =>
      b == Brightness.dark ? bubbleOutDark : bubbleOutLight;
  static Color bubbleInOf(Brightness b) =>
      b == Brightness.dark ? bubbleInDark : bubbleInLight;
  static Color textPrimaryOf(Brightness b) =>
      b == Brightness.dark ? textPrimaryDark : textPrimaryLight;
  static Color textSecondaryOf(Brightness b) =>
      b == Brightness.dark ? textSecondaryDark : textSecondaryLight;
  static Color accentOf(Brightness b) =>
      b == Brightness.dark ? accentDark : accentLight;
  static Color linkOf(Brightness b) =>
      b == Brightness.dark ? linkDark : linkLight;
  static Color timeOutOf(Brightness b) =>
      b == Brightness.dark ? timeOutDark : timeOutLight;
  static Color timeInOf(Brightness b) =>
      b == Brightness.dark ? timeInDark : timeInLight;
  static Color dividerOf(Brightness b) =>
      b == Brightness.dark ? dividerDark : dividerLight;
  static Color dateChipOf(Brightness b) =>
      b == Brightness.dark ? dateChipDark : dateChip;
  static Color serviceMessageOf(Brightness b) =>
      b == Brightness.dark ? serviceMessageDark : serviceMessage;

  // legacy aliases kept for old references
  static const appBar = appBarLight;
  static const chatBackground = chatBackgroundLight;
  static const bubbleOut = bubbleOutLight;
  static const bubbleIn = bubbleInLight;
  static const textPrimary = textPrimaryLight;
  static const textSecondary = textSecondaryLight;
  static const link = linkLight;
  static const timeOut = timeOutLight;
  static const timeIn = timeInLight;
  static const divider = dividerLight;
}
