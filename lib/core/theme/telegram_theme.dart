import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'attheme_loader.dart';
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

  static ThemeData light({AtthemeColors? custom}) {
    final base = ThemeData.light(useMaterial3: false);
    final appBar = custom?.appBar ?? TelegramColors.appBarLight;
    final accent = custom?.accent ?? TelegramColors.accentLight;
    final scaffold = custom?.background ?? Colors.white;
    return base.copyWith(
      brightness: Brightness.light,
      primaryColor: appBar,
      scaffoldBackgroundColor: scaffold,
      canvasColor: Colors.white,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: appBar,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: const Color(0x33000000),
        centerTitle: false,
        titleSpacing: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: appBar,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 19,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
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
      colorScheme: ColorScheme.light(
        primary: accent,
        secondary: accent,
        surface: Colors.white,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: accent,
        foregroundColor: Colors.white,
        elevation: 6,
        highlightElevation: 8,
        sizeConstraints: const BoxConstraints.tightFor(width: 56, height: 56),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: Color(0xFF323232),
        contentTextStyle: TextStyle(color: Colors.white),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static ThemeData dark({AtthemeColors? custom}) {
    final base = ThemeData.dark(useMaterial3: false);
    final appBar = custom?.appBar ?? TelegramColors.appBarDark;
    final accent = custom?.accent ?? TelegramColors.accentDark;
    final scaffold = custom?.background ?? TelegramColors.chatBackgroundDark;
    return base.copyWith(
      brightness: Brightness.dark,
      primaryColor: appBar,
      scaffoldBackgroundColor: scaffold,
      canvasColor: TelegramColors.surfaceDark,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: appBar,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: Colors.black54,
        centerTitle: false,
        titleSpacing: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: appBar,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 19,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      dividerTheme: const DividerThemeData(
        color: TelegramColors.dividerDark,
        thickness: 0.5,
        space: 0.5,
      ),
      iconTheme: const IconThemeData(color: TelegramColors.textSecondaryDark),
      textTheme: base.textTheme.apply(
        bodyColor: TelegramColors.textPrimaryDark,
        displayColor: TelegramColors.textPrimaryDark,
      ),
      colorScheme: ColorScheme.dark(
        primary: accent,
        secondary: accent,
        surface: TelegramColors.surfaceDark,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: accent,
        foregroundColor: Colors.white,
        elevation: 6,
        highlightElevation: 8,
        sizeConstraints: const BoxConstraints.tightFor(width: 56, height: 56),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: TelegramColors.surfaceDark,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: Color(0xFF1B2733),
        contentTextStyle: TextStyle(color: Colors.white),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
