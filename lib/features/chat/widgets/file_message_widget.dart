import 'dart:io';

import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';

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

  IconData _iconFor() {
    if (audio) return Icons.audiotrack_rounded;
    final ext = media.fileName?.split('.').last.toLowerCase() ?? '';
    switch (ext) {
      case 'pdf':
        return Icons.picture_as_pdf_rounded;
      case 'doc':
      case 'docx':
        return Icons.description_rounded;
      case 'xls':
      case 'xlsx':
      case 'csv':
        return Icons.table_chart_rounded;
      case 'ppt':
      case 'pptx':
        return Icons.slideshow_rounded;
      case 'zip':
      case 'rar':
      case '7z':
        return Icons.folder_zip_rounded;
      case 'mp3':
      case 'wav':
      case 'flac':
      case 'm4a':
        return Icons.audiotrack_rounded;
      case 'mp4':
      case 'mov':
      case 'mkv':
        return Icons.movie_rounded;
      default:
        return Icons.insert_drive_file_rounded;
    }
  }

  Future<void> _open(BuildContext context) async {
    final path = media.path;
    if (path == null || !File(path).existsSync()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('File is not available')),
      );
      return;
    }
    final result = await OpenFilex.open(path);
    if (!context.mounted) return;
    if (result.type != ResultType.done) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final name = media.fileName ?? media.title ?? 'File';
    final subtitle = audio && media.performer != null
        ? media.performer!
        : _formatSize(media.fileSize);
    final exists = media.path != null && File(media.path!).existsSync();

    return InkWell(
      onTap: () => _open(context),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 260),
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: TelegramColors.accentOf(brightness),
                shape: BoxShape.circle,
              ),
              child: Icon(_iconFor(), color: Colors.white),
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
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: TelegramColors.textPrimaryOf(brightness),
                    ),
                  ),
                  if (subtitle.isNotEmpty || !exists)
                    Text(
                      exists ? subtitle : 'File unavailable',
                      style: TextStyle(
                        fontSize: 12,
                        color: TelegramColors.textSecondaryOf(brightness),
                      ),
                    )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
