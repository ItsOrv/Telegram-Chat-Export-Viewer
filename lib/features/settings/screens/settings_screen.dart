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
