import 'package:equatable/equatable.dart';

enum EntityType {
  plain,
  bold,
  italic,
  underline,
  strikethrough,
  code,
  pre,
  link,
  textLink,
  mention,
  mentionName,
  hashtag,
  cashtag,
  botCommand,
  email,
  phone,
  spoiler,
  customEmoji,
  blockquote,
  bankCard,
}

class TextEntity extends Equatable {
  final EntityType type;
  final String text;
  final String? href;
  final int? userId;
  final String? language;
  final String? documentId;

  const TextEntity({
    required this.type,
    required this.text,
    this.href,
    this.userId,
    this.language,
    this.documentId,
  });

  static EntityType parseType(String raw) {
    switch (raw) {
      case 'plain':
        return EntityType.plain;
      case 'bold':
        return EntityType.bold;
      case 'italic':
        return EntityType.italic;
      case 'underline':
        return EntityType.underline;
      case 'strikethrough':
        return EntityType.strikethrough;
      case 'code':
        return EntityType.code;
      case 'pre':
        return EntityType.pre;
      case 'link':
        return EntityType.link;
      case 'text_link':
        return EntityType.textLink;
      case 'mention':
        return EntityType.mention;
      case 'mention_name':
        return EntityType.mentionName;
      case 'hashtag':
        return EntityType.hashtag;
      case 'cashtag':
        return EntityType.cashtag;
      case 'bot_command':
        return EntityType.botCommand;
      case 'email':
        return EntityType.email;
      case 'phone':
        return EntityType.phone;
      case 'spoiler':
        return EntityType.spoiler;
      case 'custom_emoji':
        return EntityType.customEmoji;
      case 'blockquote':
        return EntityType.blockquote;
      case 'bank_card':
        return EntityType.bankCard;
      default:
        return EntityType.plain;
    }
  }

  factory TextEntity.fromJson(Map<String, dynamic> json) {
    return TextEntity(
      type: parseType(json['type'] as String? ?? 'plain'),
      text: json['text'] as String? ?? '',
      href: json['href'] as String?,
      userId: json['user_id'] is int ? json['user_id'] as int : null,
      language: json['language'] as String?,
      documentId: json['document_id']?.toString(),
    );
  }

  @override
  List<Object?> get props => [type, text, href, userId, language, documentId];
}
