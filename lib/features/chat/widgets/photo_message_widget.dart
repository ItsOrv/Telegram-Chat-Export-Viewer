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
    return w / h;
  }

  @override
  Widget build(BuildContext context) {
    final path = media.path;
    if (path == null || !File(path).existsSync()) {
      return _placeholder();
    }
    return GestureDetector(
      onTap: () => context.push('/photo?path=${Uri.encodeQueryComponent(path)}'),
      child: Hero(
        tag: path,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 320),
            child: AspectRatio(
              aspectRatio: _aspect().clamp(0.5, 2.5),
              child: Image.file(File(path), fit: BoxFit.cover),
            ),
          ),
        ),
      ),
