import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/media_attachment.dart';
import '../../../data/models/message.dart';

class ReplyPreviewWidget extends StatelessWidget {
  const ReplyPreviewWidget({
    super.key,
    required this.replyToId,
    this.target,
    this.fromSelf = false,
    this.darkMode = false,
  });

  final int replyToId;
  final Message? target;
  final bool fromSelf;
  final bool darkMode;

  String get _senderName {
    if (target == null) return 'Replied message';
    final name = target!.fromName;
    return name.isEmpty ? 'Unknown' : name;
  }

  String get _previewText {
    final t = target;
    if (t == null) return '#$replyToId';
    final body = t.plainText.trim();
    if (body.isNotEmpty) return body;
    final media = t.media;
    if (media != null) {
      switch (media.type) {
        case MediaType.photo:
          return 'Photo';
        case MediaType.video:
          return 'Video';
        case MediaType.voice:
          return 'Voice message';
        case MediaType.audio:
          return media.title ?? 'Audio';
        case MediaType.sticker:
          return 'Sticker';
        case MediaType.videoMessage:
          return 'Video message';
        case MediaType.animation:
          return 'GIF';
        case MediaType.file:
          return media.fileName ?? 'File';
        case MediaType.unknown:
          break;
      }
    }
    if (t.contact != null) return 'Contact';
    if (t.location != null) return 'Location';
    if (t.poll != null) return 'Poll: ${t.poll!.question}';
    return '#$replyToId';
  }

  @override
  Widget build(BuildContext context) {
    final brightness = darkMode ? Brightness.dark : Brightness.light;
    final tint = TelegramColors.accentOf(brightness);
    final textColor = TelegramColors.textPrimaryOf(brightness);
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.fromLTRB(0, 2, 8, 2),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 3,
              decoration: BoxDecoration(
                color: tint,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _senderName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: tint,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    _previewText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: textColor.withValues(alpha: 0.7),
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
