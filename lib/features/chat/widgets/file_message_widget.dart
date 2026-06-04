import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/media_attachment.dart';

class FileMessageWidget extends StatelessWidget {
  const FileMessageWidget({super.key, required this.media, this.audio = false});

  final MediaAttachment media;
  final bool audio;

  String _formatSize(int? bytes) {
    if (bytes == null || bytes == 0) return '';
    const units = ['B', 'KB', 'MB', 'GB'];
    var i = 0;
    var v = bytes.toDouble();
    while (v >= 1024 && i < units.length - 1) {
      v /= 1024;
      i++;
    }
    return '${v.toStringAsFixed(v < 10 && i > 0 ? 1 : 0)} ${units[i]}';
  }

  @override
  Widget build(BuildContext context) {
    final name = media.fileName ?? media.title ?? 'File';
    final subtitle = audio && media.performer != null
        ? media.performer!
        : _formatSize(media.fileSize);

    return Container(
      constraints: const BoxConstraints(maxWidth: 240),
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: TelegramColors.appBar,
              shape: BoxShape.circle,
            ),
            child: Icon(
              audio ? Icons.audiotrack : Icons.insert_drive_file_outlined,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                ),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: TelegramColors.textSecondary,
                    ),
                  )
              ],
            ),
          )
        ],
      ),
    );
  }
}
