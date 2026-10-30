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
  }

  @override
  Widget build(BuildContext context) {
    final path = media.path;
    final thumb = media.thumbnail;

    Widget background;
    if (thumb != null && File(thumb).existsSync()) {
      background = Image.file(File(thumb), fit: BoxFit.cover);
    } else if (path != null && File(path).existsSync() && animated) {
      background = Container(color: Colors.black);
    } else {
      background = Container(color: Colors.black);
    }

    return GestureDetector(
      onTap: () {
        if (path == null) return;
        context.push('/video?path=${Uri.encodeQueryComponent(path)}');
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 320),
          child: AspectRatio(
            aspectRatio: 1.4,
            child: Stack(
              fit: StackFit.expand,
              children: [
                background,
                Container(color: Colors.black26),
                Center(
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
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
