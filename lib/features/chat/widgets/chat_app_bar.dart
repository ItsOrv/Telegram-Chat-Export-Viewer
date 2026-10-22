import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
      leadingWidth: 36,
      leading: IconButton(
        padding: EdgeInsets.zero,
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => context.pop(),
      ),
      title: InkWell(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              const SizedBox(width: 4),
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
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _subtitle(),
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 12,
                        height: 1.0,
                      ),
                    ),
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
