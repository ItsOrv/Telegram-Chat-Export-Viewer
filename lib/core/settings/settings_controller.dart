import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/attheme_loader.dart';

enum AppThemeMode { system, light, dark }

class SettingsController extends ChangeNotifier {
  SettingsController(this._prefs) {
    _load();
  }

  final SharedPreferences _prefs;

  AppThemeMode _themeMode = AppThemeMode.system;
  double _textScale = 1.0;
  bool _wallpaper = true;
  AtthemeColors? _customLight;
  AtthemeColors? _customDark;
  String? _customLightName;
  String? _customDarkName;

  AppThemeMode get themeMode => _themeMode;
  double get textScale => _textScale;
  bool get wallpaperEnabled => _wallpaper;
  AtthemeColors? get customLight => _customLight;
  AtthemeColors? get customDark => _customDark;
  String? get customLightName => _customLightName;
  String? get customDarkName => _customDarkName;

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
    final light = _prefs.getString('customLight');
    if (light != null) {
      _customLight = AtthemeColors.fromMap(
          (json.decode(light) as Map).cast<String, String>());
    }
    final dark = _prefs.getString('customDark');
    if (dark != null) {
      _customDark = AtthemeColors.fromMap(
          (json.decode(dark) as Map).cast<String, String>());
    }
    _customLightName = _prefs.getString('customLightName');
    _customDarkName = _prefs.getString('customDarkName');
  }

  Future<void> setCustomTheme(
      AtthemeColors colors, String name, Brightness brightness) async {
    final encoded = json.encode(colors.toMap());
    if (brightness == Brightness.dark) {
      _customDark = colors;
      _customDarkName = name;
      await _prefs.setString('customDark', encoded);
      await _prefs.setString('customDarkName', name);
    } else {
      _customLight = colors;
      _customLightName = name;
      await _prefs.setString('customLight', encoded);
      await _prefs.setString('customLightName', name);
    }
    notifyListeners();
  }

  Future<void> clearCustomTheme(Brightness brightness) async {
    if (brightness == Brightness.dark) {
      _customDark = null;
      _customDarkName = null;
      await _prefs.remove('customDark');
      await _prefs.remove('customDarkName');
    } else {
      _customLight = null;
      _customLightName = null;
      await _prefs.remove('customLight');
      await _prefs.remove('customLightName');
    }
    notifyListeners();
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
