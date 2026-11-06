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
    _textScale = _prefs.getDouble('textScale') ?? 1.0;
    _wallpaper = _prefs.getBool('wallpaper') ?? true;
  }

  Future<void> setThemeMode(AppThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    await _prefs.setString('themeMode', mode.name);
  }

  Future<void> setTextScale(double scale) async {
    _textScale = scale.clamp(0.8, 1.4);
    notifyListeners();
    await _prefs.setDouble('textScale', _textScale);
  }

  Future<void> setWallpaper(bool enabled) async {
    _wallpaper = enabled;
    notifyListeners();
    await _prefs.setBool('wallpaper', enabled);
  }
}
