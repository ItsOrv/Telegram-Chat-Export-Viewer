import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/chat.dart';
import '../../../shared/widgets/telegram_avatar.dart';

class ChatListTile extends StatelessWidget {
  const ChatListTile({super.key, required this.chat, required this.onTap});

  final Chat chat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final secondary = TelegramColors.textSecondaryOf(brightness);
    final last = chat.lastMessageDate;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TelegramAvatar(name: chat.name, id: chat.id, size: 56),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            chat.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: TelegramColors.textPrimaryOf(brightness),
                            ),
                          ),
                        ),
                        if (last != null)
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text(
                              DateFormatter.chatListTime(last),
                              style: TextStyle(
                                fontSize: 12,
                                color: secondary,
                              ),
                          overflow: TextOverflow.ellipsis,
                          style: TelegramTextStyles.chatListPreview.copyWith(
                            color: TelegramColors.textSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _badge(chat.messageCount),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _badge(int count) {
    if (count <= 0) return const SizedBox.shrink();
    final formatted = _formatCount(count);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: TelegramColors.textSecondary.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Text(
        formatted,
        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
      ),
    );
  }

  String _formatCount(int n) {
    if (n < 1000) return n.toString();
    if (n < 1000000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '${(n / 1000000).toStringAsFixed(1)}M';
  }
}
