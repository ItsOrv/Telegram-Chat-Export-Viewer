import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/media_attachment.dart';

class VideoMessageWidget extends StatelessWidget {
  const VideoMessageWidget({super.key, required this.media, this.animated = false});

  final MediaAttachment media;
  final bool animated;

  String _duration() {
    final s = media.durationSeconds ?? 0;
    if (s <= 0) return animated ? 'GIF' : '';
    final m = s ~/ 60;
    final r = s % 60;
    return '$m:${r.toString().padLeft(2, '0')}';
  }

  double _aspect() {
    final w = media.width;
    final h = media.height;
    if (w == null || h == null || w == 0 || h == 0) return 1.4;
    return (w / h).clamp(0.5, 2.5);
  }

  @override
  Widget build(BuildContext context) {
    final path = media.path;
    final thumb = media.thumbnail;
    final brightness = Theme.of(context).brightness;
    final pathExists = path != null && File(path).existsSync();
    final thumbExists = thumb != null && File(thumb).existsSync();

    Widget background;
    if (thumbExists) {
      background = Image.file(File(thumb), fit: BoxFit.cover);
    } else if (pathExists && animated) {
      background = Image.file(File(path), fit: BoxFit.cover);
    } else {
      background = Container(
        color: TelegramColors.textSecondaryOf(brightness).withValues(alpha: 0.12),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(animated ? Icons.gif_box_outlined : Icons.movie_outlined,
                color: TelegramColors.textSecondaryOf(brightness), size: 38),
            const SizedBox(height: 6),
            Text(
              animated ? 'GIF unavailable' : 'Video unavailable',
              style: TextStyle(
                color: TelegramColors.textSecondaryOf(brightness),
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        if (path == null || !pathExists) return;
        context.push('/video?path=${Uri.encodeQueryComponent(path)}');
      },
      child: AspectRatio(
        aspectRatio: _aspect(),
        child: Stack(
          fit: StackFit.expand,
          children: [
            background,
            if (pathExists || thumbExists) Container(color: Colors.black26),
            if (pathExists || thumbExists)
              Center(
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.play_arrow, color: Colors.white, size: 36),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.play_arrow, color: Colors.white, size: 36),
                  ),
                ),
                Positioned(
                  left: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.videocam_outlined, color: Colors.white, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          animated ? 'GIF' : _duration(),
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
