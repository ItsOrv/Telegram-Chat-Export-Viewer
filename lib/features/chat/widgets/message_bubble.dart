import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/media_attachment.dart';
import '../../../data/models/message.dart';
import 'message_actions_sheet.dart';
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
    this.highlight = false,
    this.replyTarget,
    this.onReplyTap,
  });

  final Message message;
  final bool fromSelf;
  final bool showSender;
  final bool tail;
  final bool highlight;
  final Message? replyTarget;
  final ValueChanged<int>? onReplyTap;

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
          child: GestureDetector(
            onLongPress: () => showMessageActions(context, message),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 1200),
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                color: highlight
                    ? Color.alphaBlend(
                        TelegramColors.accentOf(brightness)
                            .withValues(alpha: 0.4),
                        bg)
                    : bg,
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
                  children: _bubbleContent(brightness),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  BorderRadius _bubbleShape() {
    const big = Radius.circular(16);
    const small = Radius.circular(3);
    if (fromSelf) {
      return BorderRadius.only(
        topLeft: big,
        topRight: big,
        bottomLeft: big,
        bottomRight: tail ? small : big,
      );
    }
    return BorderRadius.only(
      topLeft: big,
      topRight: big,
      bottomLeft: tail ? small : big,
      bottomRight: big,
    );
  }

  List<Widget> _bubbleContent(Brightness brightness) {
    final widgets = <Widget>[];
    final media = message.media;
    final hasFullWidthMedia = media != null &&
        (media.type == MediaType.photo ||
            media.type == MediaType.video ||
            media.type == MediaType.animation);

    if (hasFullWidthMedia) {
      widgets.add(_buildMedia());
    }

    final inner = <Widget>[];

    if (showSender && !fromSelf && message.fromName.isNotEmpty) {
      final colorSeed = message.fromId ?? message.fromName.hashCode;
      inner.add(Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: Text(
          message.fromName,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: TelegramColors.senderColorFor(colorSeed),
          ),
        ),
      ));
    }

    if (message.isForwarded) {
      inner.add(ForwardHeaderWidget(
        from: message.forwardedFrom ?? '',
        darkMode: brightness == Brightness.dark,
      ));
    }

    if (message.isReply) {
      inner.add(GestureDetector(
        onTap: () {
          if (onReplyTap != null && message.replyToId != null) {
            onReplyTap!(message.replyToId!);
          }
        },
        child: ReplyPreviewWidget(
          replyToId: message.replyToId!,
          target: replyTarget,
          fromSelf: fromSelf,
          darkMode: brightness == Brightness.dark,
        ),
      ));
    }

    if (media != null && !hasFullWidthMedia) {
      inner.add(_buildMedia());
    }
    if (message.hasContact) {
      inner.add(ContactMessageWidget(contact: message.contact!));
    }
    if (message.hasLocation) {
      inner.add(LocationMessageWidget(location: message.location!));
    }
    if (message.hasPoll) {
      inner.add(PollMessageWidget(poll: message.poll!));
    }

    if (message.entities.isNotEmpty) {
      inner.add(Padding(
        padding: EdgeInsets.only(top: inner.isNotEmpty ? 4 : 0),
        child: TextMessageWidget(
          entities: message.entities,
          fromSelf: fromSelf,
          darkMode: brightness == Brightness.dark,
        ),
      ));
    }

    inner.add(_buildFooter(brightness));

    widgets.add(Padding(
      padding: EdgeInsets.fromLTRB(
        hasFullWidthMedia ? 9 : 9,
        hasFullWidthMedia ? 6 : 6,
        9,
        6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: inner,
      ),
    ));

    return widgets;
  }

  Widget _buildMedia() {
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

  Widget _buildFooter(Brightness brightness) {
    final time = DateFormatter.messageTime(message.date);
    final color = fromSelf
        ? TelegramColors.timeOutOf(brightness)
        : TelegramColors.timeInOf(brightness);
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (message.editedDate != null) ...[
            Text('edited',
                style: TextStyle(
                    fontSize: 11, color: color, fontStyle: FontStyle.italic)),
            const SizedBox(width: 4),
          ],
          Text(time,
              style: TextStyle(fontSize: 11, color: color, height: 1.0)),
        ],
      ),
    );
  }
}
