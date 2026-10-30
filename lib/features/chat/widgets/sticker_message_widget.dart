import 'dart:io';

import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/media_attachment.dart';

class StickerMessageWidget extends StatelessWidget {
  const StickerMessageWidget({super.key, required this.media});

  final MediaAttachment media;

  bool get _supported {
    final p = media.path?.toLowerCase() ?? '';
    return p.endsWith('.webp') || p.endsWith('.png') || p.endsWith('.gif') || p.endsWith('.jpg');
  }

  @override
  Widget build(BuildContext context) {
    const size = 140.0;
    final path = media.path;
    final brightness = Theme.of(context).brightness;
    if (path == null || !File(path).existsSync() || !_supported) {
      final color = TelegramColors.textSecondaryOf(brightness);
      return Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.emoji_emotions_outlined, size: 44, color: color),
            const SizedBox(height: 4),
            Text('Sticker',
                style: TextStyle(color: color, fontSize: 11)),
          ],
        ),
      );
    }
    return Image.file(File(path), width: size, height: size, fit: BoxFit.contain);
  }
}
