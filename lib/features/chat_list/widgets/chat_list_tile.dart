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
              TelegramAvatar(
                name: chat.name,
                id: chat.id,
                size: 56,
                photoPath: chat.photoPath,
              ),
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
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            chat.lastMessagePreview ?? ' ',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              height: 1.3,
                              color: secondary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _badge(chat.messageCount, brightness),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _badge(int count, Brightness brightness) {
    if (count <= 0) return const SizedBox.shrink();
    final secondary = TelegramColors.textSecondaryOf(brightness);
    return Container(
      constraints: const BoxConstraints(minWidth: 24),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: secondary.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(
        _formatCount(count),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _formatCount(int n) {
    if (n < 1000) return n.toString();
    if (n < 1000000) {
      final v = n / 1000;
      return v >= 100 ? '${v.toInt()}K' : '${v.toStringAsFixed(1)}K';
    }
    final v = n / 1000000;
    return '${v.toStringAsFixed(1)}M';
  }
}
