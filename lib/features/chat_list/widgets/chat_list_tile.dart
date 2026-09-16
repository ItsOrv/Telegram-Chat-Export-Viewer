import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/theme/telegram_text_styles.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/chat.dart';
import '../../../shared/widgets/telegram_avatar.dart';

class ChatListTile extends StatelessWidget {
  const ChatListTile({super.key, required this.chat, required this.onTap});

  final Chat chat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final last = chat.lastMessageDate;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TelegramAvatar(name: chat.name, id: chat.id, size: 54),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          chat.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TelegramTextStyles.chatListTitle,
                        ),
                      ),
                      if (last != null)
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Text(
                            DateFormatter.chatListTime(last),
                            style: TelegramTextStyles.chatListTime.copyWith(
                              color: TelegramColors.textSecondary,
                            ),
                          ),
                        ),
