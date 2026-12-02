import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../../core/settings/settings_controller.dart';
import '../../../core/theme/attheme_loader.dart';
import '../../../core/theme/telegram_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.controller});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final brightness = Theme.of(context).brightness;
        return Scaffold(
          appBar: AppBar(
            title: const Padding(
              padding: EdgeInsets.only(left: 16),
              child: Text('Settings'),
            ),
          ),
          body: ListView(
            children: [
              _sectionHeader(context, 'Appearance'),
              _themeTile(context, AppThemeMode.system, 'System default',
                  Icons.brightness_auto_rounded),
              _themeTile(context, AppThemeMode.light, 'Light theme',
                  Icons.light_mode_rounded),
              _themeTile(context, AppThemeMode.dark, 'Dark theme',
                  Icons.dark_mode_rounded),
              _divider(brightness),
              _sectionHeader(context, 'Custom themes'),
              _themeFileTile(context, Brightness.light),
              _themeFileTile(context, Brightness.dark),
              _divider(brightness),
              _sectionHeader(context, 'Chat'),
              SwitchListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                value: controller.wallpaperEnabled,
                onChanged: controller.setWallpaper,
                title: const Text('Show chat wallpaper'),
                subtitle: const Text('Subtle Telegram-style doodle pattern'),
                activeThumbColor: TelegramColors.accentOf(brightness),
              ),
              ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                title: const Text('Text size'),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: [
                      const Text('A', style: TextStyle(fontSize: 14)),
                      Expanded(
                        child: Slider(
                          value: controller.textScale,
                          min: 0.8,
                          max: 1.4,
                          divisions: 6,
                          activeColor: TelegramColors.accentOf(brightness),
                          onChanged: controller.setTextScale,
                        ),
                      ),
                      const Text('A', style: TextStyle(fontSize: 22)),
                    ],
                  ),
                ),
              ),
              _divider(brightness),
              _sectionHeader(context, 'About'),
              const ListTile(
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                title: Text('TE Reader'),
                subtitle: Text('Version 0.1.0'),
              ),
              const ListTile(
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                title: Text('Built with Flutter'),
                subtitle: Text('Read your Telegram archive, like Telegram'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _themeFileTile(BuildContext context, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final name = isDark ? controller.customDarkName : controller.customLightName;
    final label = isDark ? 'Dark theme file' : 'Light theme file';
    final subtitle = name ?? 'Default · tap to load a .attheme';
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      leading: Icon(
  Widget _sectionHeader(BuildContext context, String text) {
    final brightness = Theme.of(context).brightness;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 6),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
          color: TelegramColors.accentOf(brightness),
        ),
      ),
    );
  }

  Widget _themeTile(BuildContext context, AppThemeMode mode, String label,
      IconData icon) {
    final brightness = Theme.of(context).brightness;
    final selected = controller.themeMode == mode;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      leading: Icon(
        icon,
        color: selected
            ? TelegramColors.accentOf(brightness)
            : TelegramColors.textSecondaryOf(brightness),
      ),
      title: Text(label),
      trailing: selected
          ? Icon(Icons.check_rounded,
              color: TelegramColors.accentOf(brightness))
          : null,
      onTap: () => controller.setThemeMode(mode),
    );
  }

  Widget _divider(Brightness b) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Container(
            height: 6, color: TelegramColors.dividerOf(b).withValues(alpha: 0.4)),
      );
}
