import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;

import '../models/chat.dart';
import '../models/contact_info.dart';
import '../models/media_attachment.dart';
import '../models/message.dart';
import '../models/text_entity.dart';

class TelegramJsonParser {
  TelegramJsonParser({required this.exportRoot});

  final String exportRoot;

  Future<ParsedExport> parseFile(String resultJsonPath) async {
    final file = File(resultJsonPath);
    final raw = await file.readAsString();
    final data = json.decode(raw) as Map<String, dynamic>;
    return parseJson(data);
  }

  ParsedExport parseJson(Map<String, dynamic> root) {
    final chatId = _asInt(root['id']) ?? _asInt(root['chat_id']) ?? 0;
    final name = (root['name'] as String?) ?? 'Chat';
    final type = Chat.parseType(root['type'] as String? ?? 'unknown');

    final rawMessages = root['messages'] as List? ?? const [];
    final messages = <Message>[];
    for (final raw in rawMessages) {
      if (raw is Map<String, dynamic>) {
        messages.add(_parseMessage(raw));
      }
    }

    DateTime? last;
    String? preview;
    for (var i = messages.length - 1; i >= 0; i--) {
      final m = messages[i];
      if (m.isService) continue;
