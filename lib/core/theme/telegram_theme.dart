import 'package:flutter/material.dart';

import 'telegram_colors.dart';

class TelegramTheme {
  TelegramTheme._();

  static ThemeData light() {
    return ThemeData(
      useMaterial3: false,
      brightness: Brightness.light,
      primaryColor: TelegramColors.appBar,
      scaffoldBackgroundColor: Colors.white,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: TelegramColors.appBar,
        foregroundColor: Colors.white,
        elevation: 1,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      dividerTheme: const DividerThemeData(
        color: TelegramColors.divider,
        thickness: 0.5,
        space: 0.5,
      ),
      colorScheme: const ColorScheme.light(
        primary: TelegramColors.appBar,
        secondary: TelegramColors.link,
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: false,
      brightness: Brightness.dark,
      primaryColor: TelegramColors.appBarDark,
      scaffoldBackgroundColor: TelegramColors.chatBackgroundDark,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: TelegramColors.appBarDark,
        foregroundColor: Colors.white,
        elevation: 1,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      dividerTheme: const DividerThemeData(
        color: TelegramColors.dividerDark,
        thickness: 0.5,
        space: 0.5,
      ),
      colorScheme: const ColorScheme.dark(
        primary: TelegramColors.appBarDark,
        secondary: TelegramColors.linkDark,
        surface: TelegramColors.bubbleInDark,
      ),
    );
  }
}
