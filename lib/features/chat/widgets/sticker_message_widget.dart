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
          Text('Sticker', style: TextStyle(color: color, fontSize: 11)),
        ],
      ),
    );
  }
}

class _TgsSticker extends StatefulWidget {
  const _TgsSticker({required this.path, required this.size});
  final String path;
  final double size;

  @override
  State<_TgsSticker> createState() => _TgsStickerState();
}

class _TgsStickerState extends State<_TgsSticker> {
  Future<LottieComposition>? _future;

  @override
  void initState() {
    super.initState();
    _future = _decode();
  }

  Future<LottieComposition> _decode() async {
    final raw = await File(widget.path).readAsBytes();
    final decoded = GZipDecoder().decodeBytes(raw);
    final bytes = Uint8List.fromList(decoded);
    return LottieComposition.fromBytes(bytes);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: FutureBuilder<LottieComposition>(
        future: _future,
        builder: (context, snap) {
          if (!snap.hasData) {
            return Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color:
                      TelegramColors.accentOf(Theme.of(context).brightness),
                ),
              ),
            );
          }
          if (snap.hasError) {
            return Center(
              child: Icon(
                Icons.broken_image_outlined,
                color: TelegramColors.textSecondaryOf(
                    Theme.of(context).brightness),
              ),
            );
          }
          return Lottie(
            composition: snap.data,
            repeat: true,
            fit: BoxFit.contain,
          );
        },
      ),
    );
  }
}
