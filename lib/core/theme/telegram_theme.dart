import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'telegram_colors.dart';

class TelegramTheme {
  TelegramTheme._();

  static SystemUiOverlayStyle systemOverlay(Brightness b) =>
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:
            b == Brightness.dark ? Brightness.light : Brightness.light,
        statusBarBrightness: b == Brightness.dark ? Brightness.dark : Brightness.dark,
        systemNavigationBarColor:
            b == Brightness.dark ? TelegramColors.chatBackgroundDark : Colors.white,
        systemNavigationBarIconBrightness:
            b == Brightness.dark ? Brightness.light : Brightness.dark,
      );

  static ThemeData light() {
    final base = ThemeData.light(useMaterial3: false);
    return base.copyWith(
      brightness: Brightness.light,
      primaryColor: TelegramColors.appBarLight,
      scaffoldBackgroundColor: Colors.white,
      canvasColor: Colors.white,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: const AppBarTheme(
        backgroundColor: TelegramColors.appBarLight,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: Color(0x33000000),
        centerTitle: false,
        titleSpacing: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: TelegramColors.appBarLight,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 19,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      dividerTheme: const DividerThemeData(
        color: TelegramColors.dividerLight,
        thickness: 0.5,
        space: 0.5,
      ),
      iconTheme: const IconThemeData(color: TelegramColors.textSecondaryLight),
      textTheme: base.textTheme.apply(
        bodyColor: TelegramColors.textPrimaryLight,
        displayColor: TelegramColors.textPrimaryLight,
      ),
      colorScheme: const ColorScheme.light(
        primary: TelegramColors.accentLight,
        secondary: TelegramColors.accentLight,
        surface: Colors.white,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: TelegramColors.accentLight,
        foregroundColor: Colors.white,
        elevation: 6,
        highlightElevation: 8,
        sizeConstraints: BoxConstraints.tightFor(width: 56, height: 56),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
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
