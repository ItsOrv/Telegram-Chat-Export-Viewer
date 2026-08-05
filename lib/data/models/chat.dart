import 'package:equatable/equatable.dart';

import 'message.dart';

enum ChatType {
  personal,
  bot,
  privateGroup,
  privateSupergroup,
  publicSupergroup,
  privateChannel,
  publicChannel,
  savedMessages,
  unknown,
}

class Chat extends Equatable {
  final int id;
  final String name;
  final ChatType type;
  final String exportRoot;
  final int messageCount;
  final DateTime? lastMessageDate;
  final String? lastMessagePreview;

  const Chat({
    required this.id,
    required this.name,
    required this.type,
    required this.exportRoot,
    this.messageCount = 0,
    this.lastMessageDate,
    this.lastMessagePreview,
  });

  static ChatType parseType(String raw) {
    switch (raw) {
      case 'personal_chat':
        return ChatType.personal;
      case 'bot_chat':
        return ChatType.bot;
      case 'private_group':
        return ChatType.privateGroup;
      case 'private_supergroup':
        return ChatType.privateSupergroup;
      case 'public_supergroup':
        return ChatType.publicSupergroup;
      case 'private_channel':
        return ChatType.privateChannel;
      case 'public_channel':
