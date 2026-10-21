import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/media_attachment.dart';
import '../../../data/models/message.dart';
import 'contact_message_widget.dart';
import 'file_message_widget.dart';
import 'forward_header_widget.dart';
import 'location_message_widget.dart';
import 'photo_message_widget.dart';
import 'poll_message_widget.dart';
import 'reply_preview_widget.dart';
import 'sticker_message_widget.dart';
import 'text_message_widget.dart';
import 'video_message_widget.dart';
import 'voice_message_widget.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
    required this.fromSelf,
    this.showSender = true,
    this.tail = true,
  });

  final Message message;
  final bool fromSelf;
  final bool showSender;
  final bool tail;

  bool get _isSticker => message.media?.type == MediaType.sticker;
  bool get _isRoundVideo => message.media?.type == MediaType.videoMessage;
  bool get _isTransparent => _isSticker || _isRoundVideo;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    if (_isTransparent) {
      return Padding(
        padding: EdgeInsets.only(
          left: fromSelf ? 60 : 8,
          right: fromSelf ? 8 : 60,
          top: 2,
          bottom: tail ? 6 : 1,
        ),
        child: Row(
          mainAxisAlignment:
              fromSelf ? MainAxisAlignment.end : MainAxisAlignment.start,
          children: [_buildMedia()],
        ),
      );
    }

    final bg = fromSelf
        ? TelegramColors.bubbleOutOf(brightness)
        : TelegramColors.bubbleInOf(brightness);

    return Padding(
      padding: EdgeInsets.only(
        left: fromSelf ? 56 : 8,
        right: fromSelf ? 8 : 56,
        top: showSender ? 4 : 1,
        bottom: tail ? 4 : 1,
      ),
      child: Align(
        alignment: fromSelf ? Alignment.centerRight : Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.78,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: bg,
              borderRadius: _bubbleShape(),
              boxShadow: brightness == Brightness.light
                  ? const [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 1,
                        offset: Offset(0, 1),
                      )
                    ]
                  : const [
                      BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 1,
                        offset: Offset(0, 1),
                      )
                    ],
            ),
            child: ClipRRect(
              borderRadius: _bubbleShape(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: _bubbleContent(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  BorderRadius _bubbleShape() {
    const r = Radius.circular(14);
    const sharp = Radius.circular(4);
    if (fromSelf) {
      return BorderRadius.only(
        topLeft: r,
        topRight: r,
        bottomLeft: r,
        bottomRight: tail ? sharp : r,
      );
    }
    return BorderRadius.only(
      topLeft: r,
      topRight: r,
      bottomLeft: tail ? sharp : r,
      bottomRight: r,
    );
  }

  List<Widget> _bubbleContent() {
    final widgets = <Widget>[];

    if (showSender && !fromSelf && message.fromName.isNotEmpty && (message.fromId ?? 0) != 0) {
      widgets.add(Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: Text(
          message.fromName,
          style: TelegramTextStyles.senderName.copyWith(
            color: TelegramColors.senderColorFor(message.fromId ?? 0),
          ),
        ),
      ));
    }

    if (message.isForwarded) {
      widgets.add(ForwardHeaderWidget(from: message.forwardedFrom ?? ''));
    }

    if (message.isReply) {
      widgets.add(ReplyPreviewWidget(
        senderName: 'In reply to',
        preview: '#${message.replyToId}',
        fromSelf: fromSelf,
      ));
    }

    final media = message.media;
    if (media != null) widgets.add(_buildMedia(null));
    if (message.hasContact) widgets.add(ContactMessageWidget(contact: message.contact!));
    if (message.hasLocation) widgets.add(LocationMessageWidget(location: message.location!));
    if (message.hasPoll) widgets.add(PollMessageWidget(poll: message.poll!));

    if (message.entities.isNotEmpty) {
      widgets.add(Padding(
        padding: EdgeInsets.only(top: widgets.isNotEmpty ? 4 : 0),
        child: TextMessageWidget(entities: message.entities, fromSelf: fromSelf),
      ));
    }

    widgets.add(_buildFooter());
    return widgets;
  }

  Widget _buildMedia(BuildContext? context) {
    final media = message.media!;
    switch (media.type) {
      case MediaType.photo:
        return PhotoMessageWidget(media: media);
      case MediaType.video:
        return VideoMessageWidget(media: media);
      case MediaType.voice:
        return VoiceMessageWidget(media: media);
      case MediaType.audio:
        return FileMessageWidget(media: media, audio: true);
      case MediaType.videoMessage:
        return StickerMessageWidget(media: media);
      case MediaType.sticker:
        return StickerMessageWidget(media: media);
      case MediaType.animation:
        return VideoMessageWidget(media: media, animated: true);
      case MediaType.file:
        return FileMessageWidget(media: media);
      case MediaType.unknown:
        return const SizedBox.shrink();
    }
  }

  Widget _buildFooter() {
    final time = DateFormatter.messageTime(message.date);
    final color = fromSelf ? TelegramColors.timeOut : TelegramColors.timeIn;
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (message.editedDate != null) ...[
            Icon(Icons.edit_outlined, size: 11, color: color),
            const SizedBox(width: 3),
          ],
          Text(time, style: TelegramTextStyles.time.copyWith(color: color)),
        ],
      ),
    );
  }
}
