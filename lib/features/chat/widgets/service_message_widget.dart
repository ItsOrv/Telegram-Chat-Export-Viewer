import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/message.dart';

class ServiceMessageWidget extends StatelessWidget {
  const ServiceMessageWidget({super.key, required this.message});

  final Message message;

  String _label() {
    final from = message.fromName.isNotEmpty ? message.fromName : 'Someone';
    switch (message.action) {
      case ServiceAction.pinMessage:
        return '$from pinned a message';
      case ServiceAction.editChatTitle:
        final newTitle = message.actionTitle;
        return newTitle != null
            ? '$from changed the chat title to "$newTitle"'
            : '$from changed the chat title';
      case ServiceAction.editChatPhoto:
        return '$from updated the chat photo';
      case ServiceAction.deleteChatPhoto:
        return '$from removed the chat photo';
      case ServiceAction.createGroup:
        return '$from created the group';
      case ServiceAction.createChannel:
        return '$from created the channel';
      case ServiceAction.inviteMembers:
        final actors = message.actionActors.join(', ');
        return actors.isEmpty
            ? '$from added someone'
            : '$from added $actors';
      case ServiceAction.removeMembers:
        final actors = message.actionActors.join(', ');
        return actors.isEmpty
            ? '$from removed someone'
            : '$from removed $actors';
      case ServiceAction.joinedByLink:
        return '$from joined the chat';
      case ServiceAction.migrateFromGroup:
        return 'Group migrated from a regular group';
      case ServiceAction.migrateToSupergroup:
        return 'Group upgraded to a supergroup';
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
        if (message.plainText.isNotEmpty) return message.plainText;
        if (message.actionTitle?.isNotEmpty == true) return message.actionTitle!;
        if (message.fromName.isNotEmpty) return '${message.fromName} updated the chat';
        return 'Updated the chat';
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 32),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
          decoration: BoxDecoration(
            color: TelegramColors.serviceMessageOf(brightness),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            _label(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
