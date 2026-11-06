import 'package:flutter/material.dart';

import '../../../core/settings/settings_controller.dart';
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
