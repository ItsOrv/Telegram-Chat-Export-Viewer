import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/media_attachment.dart';
import '../bloc/chat_bloc.dart';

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

    final chatId = context.read<ChatBloc>().state.chat?.id;
    final query = 'path=${Uri.encodeQueryComponent(path)}'
        '${chatId != null ? '&chat=$chatId' : ''}';

    return GestureDetector(
      onTap: () => context.push('/photo?$query'),
      child: Hero(
        tag: path,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxW = constraints.hasBoundedWidth
                ? constraints.maxWidth
                : MediaQuery.of(context).size.width * 0.7;
            final ratio = _aspect();
            final width = maxW.clamp(160.0, 280.0);
            final height = (width / ratio).clamp(120.0, 320.0);
            return SizedBox(
              width: width,
              height: height,
              child: Image.file(File(path), fit: BoxFit.cover),
            );
          },
        ),
      ),
    );
  }

  Widget _placeholder(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final color = TelegramColors.textSecondaryOf(brightness);
    return Container(
      width: 240,
      height: 160,
      color: color.withValues(alpha: 0.12),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.image_outlined, color: color, size: 32),
          const SizedBox(height: 6),
          Text(
            'Photo unavailable',
            style: TextStyle(color: color, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
