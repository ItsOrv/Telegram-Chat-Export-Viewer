import 'package:flutter_test/flutter_test.dart';
import 'package:te_reader/data/models/media_attachment.dart';
import 'package:te_reader/data/models/message.dart';
import 'package:te_reader/data/models/text_entity.dart';
import 'package:te_reader/data/parsers/telegram_json_parser.dart';

void main() {
  final parser = TelegramJsonParser(exportRoot: '/tmp/export');

  group('telegram json parser', () {
    test('parses minimal personal chat', () {
      final root = {
        'name': 'Ali',
        'type': 'personal_chat',
        'id': 12345,
        'messages': [
          {
            'id': 1,
            'type': 'message',
            'date': '2025-01-01T10:00:00',
            'date_unixtime': '1735725600',
            'from': 'Ali',
            'from_id': 'user12345',
            'text': 'hello',
            'text_entities': [
              {'type': 'plain', 'text': 'hello'}
            ],
          }
        ]
      };

      final result = parser.parseJson(root);

      expect(result.chat.name, 'Ali');
      expect(result.messages.length, 1);
      expect(result.messages.first.fromName, 'Ali');
      expect(result.messages.first.plainText, 'hello');
    });

    test('parses text entities with mixed types', () {
      final root = {
        'name': 'Group',
        'type': 'private_group',
        'id': -100,
        'messages': [
          {
            'id': 1,
            'type': 'message',
            'date_unixtime': '1735725600',
            'date': '2025-01-01T10:00:00',
            'from': 'Bob',
            'text': '',
            'text_entities': [
              {'type': 'bold', 'text': 'hi '},
              {'type': 'italic', 'text': 'there'},
              {'type': 'plain', 'text': ' '},
              {'type': 'link', 'text': 'https://x.com'},
            ],
          }
        ]
      };

      final result = parser.parseJson(root);
      final entities = result.messages.first.entities;
      expect(entities.length, 4);
      expect(entities[0].type, EntityType.bold);
      expect(entities[1].type, EntityType.italic);
      expect(entities[3].type, EntityType.link);
    });

    test('parses photo media', () {
      final root = {
        'name': 'Ali',
        'type': 'personal_chat',
        'id': 1,
        'messages': [
          {
            'id': 1,
            'type': 'message',
            'date_unixtime': '1735725600',
            'date': '2025-01-01T10:00:00',
            'from': 'Ali',
            'photo': 'photos/photo_1.jpg',
            'width': 800,
            'height': 600,
            'text': '',
            'text_entities': [],
          }
        ]
      };

      final result = parser.parseJson(root);
      final msg = result.messages.first;
      expect(msg.media, isNotNull);
      expect(msg.media!.type, MediaType.photo);
      expect(msg.media!.path, '/tmp/export/photos/photo_1.jpg');
      expect(msg.media!.width, 800);
    });

    test('parses voice message', () {
      final root = {
        'name': 'Ali',
        'type': 'personal_chat',
        'id': 1,
        'messages': [
          {
            'id': 1,
            'type': 'message',
            'date_unixtime': '1735725600',
            'date': '2025-01-01T10:00:00',
            'from': 'Ali',
            'file': 'voice_messages/audio_1.ogg',
            'media_type': 'voice_message',
            'mime_type': 'audio/ogg',
            'duration_seconds': 5,
            'text': '',
            'text_entities': [],
          }
        ]
      };

      final result = parser.parseJson(root);
      final msg = result.messages.first;
      expect(msg.media!.type, MediaType.voice);
      expect(msg.media!.durationSeconds, 5);
    });

    test('parses sticker', () {
      final root = {
        'name': 'Ali',
        'type': 'personal_chat',
        'id': 1,
        'messages': [
          {
            'id': 1,
            'type': 'message',
            'date_unixtime': '1735725600',
            'date': '2025-01-01T10:00:00',
            'from': 'Ali',
            'file': 'stickers/sticker.webp',
            'media_type': 'sticker',
            'sticker_emoji': '😀',
            'text': '',
            'text_entities': [],
          }
        ]
      };
      final result = parser.parseJson(root);
      expect(result.messages.first.media!.type, MediaType.sticker);
    });

    test('parses service message', () {
      final root = {
        'name': 'Group',
        'type': 'private_group',
        'id': -1,
        'messages': [
          {
            'id': 1,
            'type': 'service',
            'date_unixtime': '1735725600',
            'date': '2025-01-01T10:00:00',
            'actor': 'Ali',
            'actor_id': 'user1',
            'action': 'invite_members',
            'members': ['Bob'],
            'text': '',
            'text_entities': [],
          }
        ]
      };
      final result = parser.parseJson(root);
      final msg = result.messages.first;
      expect(msg.isService, true);
      expect(msg.action, ServiceAction.inviteMembers);
      expect(msg.actionActors, ['Bob']);
    });

    test('parses reply', () {
      final root = {
        'name': 'Ali',
        'type': 'personal_chat',
        'id': 1,
        'messages': [
          {
            'id': 1,
            'type': 'message',
            'date_unixtime': '1735725600',
            'date': '2025-01-01T10:00:00',
            'from': 'Ali',
            'text': 'first',
            'text_entities': [
              {'type': 'plain', 'text': 'first'}
            ],
          },
          {
            'id': 2,
            'type': 'message',
            'date_unixtime': '1735725700',
            'date': '2025-01-01T10:01:40',
            'from': 'Bob',
            'reply_to_message_id': 1,
            'text': 'ok',
            'text_entities': [
              {'type': 'plain', 'text': 'ok'}
            ],
          },
        ]
      };
      final result = parser.parseJson(root);
      expect(result.messages[1].replyToId, 1);
    });

    test('chat preview uses last non-service message', () {
      final root = {
        'name': 'Ali',
        'type': 'personal_chat',
        'id': 1,
        'messages': [
          {
            'id': 1,
            'type': 'message',
            'date_unixtime': '1735725600',
            'date': '2025-01-01T10:00:00',
            'from': 'Ali',
            'text': 'real one',
            'text_entities': [
              {'type': 'plain', 'text': 'real one'}
            ],
          },
          {
            'id': 2,
            'type': 'service',
            'date_unixtime': '1735725700',
            'date': '2025-01-01T10:01:40',
            'actor': 'Ali',
            'action': 'pin_message',
            'text': '',
            'text_entities': [],
          },
        ]
      };
      final result = parser.parseJson(root);
      expect(result.chat.lastMessagePreview, 'real one');
    });
  });
}
