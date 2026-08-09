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
