import 'dart:io';

import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/media_attachment.dart';

class StickerMessageWidget extends StatelessWidget {
  const StickerMessageWidget({super.key, required this.media});

  final MediaAttachment media;

  bool get _supported {
    final p = media.path?.toLowerCase() ?? '';
    return p.endsWith('.webp') || p.endsWith('.png') || p.endsWith('.gif');
  }

  @override
  Widget build(BuildContext context) {
    final size = 140.0;
    final path = media.path;
    if (path == null || !File(path).existsSync() || !_supported) {
      return Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: TelegramColors.textSecondary.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.emoji_emotions_outlined, size: 48, color: Colors.white),
      );
    }
    return Image.file(File(path), width: size, height: size, fit: BoxFit.contain);
  }
}
