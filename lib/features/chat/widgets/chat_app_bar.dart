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
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  chat.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TelegramTextStyles.chatTitle.copyWith(color: Colors.white),
                ),
                Text(
                  _subtitle(),
                  style: TelegramTextStyles.chatSubtitle.copyWith(
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      actions: [
        IconButton(icon: const Icon(Icons.search), onPressed: () => context.push('/search?chat=${chat.id}')),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
