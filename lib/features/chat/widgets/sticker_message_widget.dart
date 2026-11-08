import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/media_attachment.dart';

class StickerMessageWidget extends StatelessWidget {
  const StickerMessageWidget({super.key, required this.media});

  final MediaAttachment media;

  bool get _isImage {
    final p = media.path?.toLowerCase() ?? '';
    return p.endsWith('.webp') ||
        p.endsWith('.png') ||
        p.endsWith('.gif') ||
        p.endsWith('.jpg') ||
        p.endsWith('.jpeg');
  }

  bool get _isTgs => (media.path?.toLowerCase() ?? '').endsWith('.tgs');

  @override
  Widget build(BuildContext context) {
    const size = 140.0;
    final path = media.path;
    final brightness = Theme.of(context).brightness;
    if (path == null || !File(path).existsSync()) {
      return _placeholder(brightness, size);
    }
    if (_isTgs) return _TgsSticker(path: path, size: size);
    if (_isImage) {
      return Image.file(File(path), width: size, height: size, fit: BoxFit.contain);
    }
    return _placeholder(brightness, size);
  }

  Widget _placeholder(Brightness brightness, double size) {
    final color = TelegramColors.textSecondaryOf(brightness);
    return Container(
  }
}
