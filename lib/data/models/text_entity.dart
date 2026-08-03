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
