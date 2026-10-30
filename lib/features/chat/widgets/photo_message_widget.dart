import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/media_attachment.dart';

class PhotoMessageWidget extends StatelessWidget {
  const PhotoMessageWidget({super.key, required this.media});

  final MediaAttachment media;

  double _aspect() {
    final w = media.width;
    final h = media.height;
    if (w == null || h == null || w == 0 || h == 0) return 1.4;
    return (w / h).clamp(0.5, 2.5);
  }

  @override
  Widget build(BuildContext context) {
    final path = media.path;
    final exists = path != null && File(path).existsSync();
    if (!exists) return _placeholder(context);

    return GestureDetector(
      onTap: () => context.push('/photo?path=${Uri.encodeQueryComponent(path)}'),
      child: Hero(
        tag: path,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 320),
          child: AspectRatio(
            aspectRatio: _aspect(),
            child: Image.file(File(path), fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }

  Widget _placeholder(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final color = TelegramColors.textSecondaryOf(brightness);
    return AspectRatio(
      aspectRatio: _aspect(),
      child: Container(
        constraints: const BoxConstraints(minHeight: 140, maxHeight: 260),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.image_outlined, color: color, size: 38),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Photo unavailable',
                style: TextStyle(color: color, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }
}
