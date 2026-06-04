import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/theme/telegram_text_styles.dart';
import '../../../data/models/message.dart';

class ServiceMessageWidget extends StatelessWidget {
  const ServiceMessageWidget({super.key, required this.message});

  final Message message;

  String _label() {
    final from = message.fromName;
    switch (message.action) {
      case ServiceAction.pinMessage:
        return '$from pinned a message';
      case ServiceAction.editChatTitle:
        return '$from changed the chat title';
      case ServiceAction.editChatPhoto:
        return '$from updated the chat photo';
      case ServiceAction.deleteChatPhoto:
        return '$from removed the chat photo';
      case ServiceAction.createGroup:
        return '$from created the group';
      case ServiceAction.createChannel:
        return '$from created the channel';
      case ServiceAction.inviteMembers:
        return '$from added ${message.actionActors.join(", ")}';
      case ServiceAction.removeMembers:
        return '$from removed ${message.actionActors.join(", ")}';
      case ServiceAction.joinedByLink:
        return '$from joined the chat';
      case ServiceAction.migrateFromGroup:
        return 'Group migrated from a normal group';
      case ServiceAction.migrateToSupergroup:
        return 'Group migrated to a supergroup';
      case ServiceAction.phoneCall:
        return '$from started a call';
      case ServiceAction.groupCallStarted:
        return 'Voice chat started';
      case ServiceAction.groupCallEnded:
        return 'Voice chat ended';
      case ServiceAction.topicCreated:
        return 'Topic created: ${message.actionTitle ?? ""}';
      case ServiceAction.topicEdited:
        return 'Topic edited';
      case ServiceAction.scoreInGame:
        return '$from scored in a game';
      case ServiceAction.giftPremium:
        return '$from sent a Telegram Premium gift';
      case ServiceAction.unknown:
      case null:
        return message.plainText.isNotEmpty
            ? message.plainText
            : 'Service message';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: TelegramColors.serviceMessage,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(_label(), style: TelegramTextStyles.serviceMessage),
        ),
      ),
    );
  }
}
