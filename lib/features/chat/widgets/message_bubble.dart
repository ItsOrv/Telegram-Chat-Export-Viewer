import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/theme/telegram_text_styles.dart';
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

  bool get _isSticker =>
      message.media?.type == MediaType.sticker ||
      message.media?.type == MediaType.videoMessage;

  @override
  Widget build(BuildContext context) {
    if (_isSticker) {
      return Padding(
