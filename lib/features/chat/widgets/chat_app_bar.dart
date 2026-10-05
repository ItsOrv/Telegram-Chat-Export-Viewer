import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/telegram_text_styles.dart';
import '../../../data/models/chat.dart';
import '../../../shared/widgets/telegram_avatar.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({super.key, required this.chat});

  final Chat chat;

  String _subtitle() {
    if (chat.isChannel) return 'channel';
    if (chat.isGroup) return 'group';
    return '${chat.messageCount} messages';
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => context.pop(),
      ),
      title: Row(
        children: [
          TelegramAvatar(name: chat.name, id: chat.id, size: 36),
