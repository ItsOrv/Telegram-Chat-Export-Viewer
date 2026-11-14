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
  final String? photoPath;

  const Chat({
    required this.id,
    required this.name,
    required this.type,
    required this.exportRoot,
    this.messageCount = 0,
    this.lastMessageDate,
    this.lastMessagePreview,
    this.photoPath,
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
        return ChatType.publicChannel;
      case 'saved_messages':
        return ChatType.savedMessages;
      default:
        return ChatType.unknown;
    }
  }

  bool get isGroup =>
      type == ChatType.privateGroup ||
      type == ChatType.privateSupergroup ||
      type == ChatType.publicSupergroup;

  bool get isChannel =>
      type == ChatType.privateChannel || type == ChatType.publicChannel;

  Chat copyWith({
    int? messageCount,
    DateTime? lastMessageDate,
    String? lastMessagePreview,
    String? photoPath,
  }) {
    return Chat(
      id: id,
      name: name,
      type: type,
      exportRoot: exportRoot,
      messageCount: messageCount ?? this.messageCount,
      lastMessageDate: lastMessageDate ?? this.lastMessageDate,
      lastMessagePreview: lastMessagePreview ?? this.lastMessagePreview,
      photoPath: photoPath ?? this.photoPath,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        exportRoot,
        messageCount,
        lastMessageDate,
        lastMessagePreview,
        photoPath,
      ];
}

class ParsedExport {
  final Chat chat;
  final List<Message> messages;

  const ParsedExport({required this.chat, required this.messages});
}
