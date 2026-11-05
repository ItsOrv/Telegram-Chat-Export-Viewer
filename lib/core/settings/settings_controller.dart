import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppThemeMode { system, light, dark }

class SettingsController extends ChangeNotifier {
  SettingsController(this._prefs) {
    _load();
  }

  final SharedPreferences _prefs;

  AppThemeMode _themeMode = AppThemeMode.system;
  double _textScale = 1.0;
  bool _wallpaper = true;

  AppThemeMode get themeMode => _themeMode;
  double get textScale => _textScale;
  bool get wallpaperEnabled => _wallpaper;

  ThemeMode get materialThemeMode {
    switch (_themeMode) {
      case AppThemeMode.system:
        return ThemeMode.system;
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
    }
  }

  void _load() {
    final raw = _prefs.getString('themeMode');
    if (raw != null) {
      _themeMode = AppThemeMode.values
          .firstWhere((t) => t.name == raw, orElse: () => AppThemeMode.system);
    }
