import 'dart:io';

import 'package:flutter/material.dart';

import '../../core/utils/telegram_avatar_colors.dart';

class TelegramAvatar extends StatelessWidget {
  const TelegramAvatar({
    super.key,
    required this.name,
    required this.id,
    this.size = 54,
    this.photoPath,
  });

  final String name;
  final int id;
  final double size;
  final String? photoPath;

  bool get _hasPhoto =>
      photoPath != null &&
      photoPath!.isNotEmpty &&
      File(photoPath!).existsSync();

  @override
  Widget build(BuildContext context) {
    if (_hasPhoto) {
      return ClipOval(
        child: SizedBox(
          width: size,
          height: size,
          child: Image.file(File(photoPath!), fit: BoxFit.cover),
        ),
      );
    }

    final colors = TelegramAvatarColors.gradientFor(id);
    final initials = TelegramAvatarColors.initials(name);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.4,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
