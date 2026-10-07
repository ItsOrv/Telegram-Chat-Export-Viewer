import 'dart:io';

import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html_parser;
import 'package:path/path.dart' as p;

import '../models/chat.dart';
import '../models/contact_info.dart';
import '../models/media_attachment.dart';
import '../models/message.dart';
import '../models/text_entity.dart';

class TelegramHtmlParser {
  TelegramHtmlParser({required this.exportRoot});

  final String exportRoot;

  Future<ParsedExport> parseFolder() async {
    final files = await _listMessageFiles(exportRoot);
    files.sort((a, b) => a.path.compareTo(b.path));

    String? chatName;
    ChatType chatType = ChatType.unknown;
    int? chatId;
    final messages = <Message>[];
    Message? lastReal;

    for (final f in files) {
      final doc = html_parser.parse(await f.readAsString());
      chatName ??= _extractChatName(doc);
      chatType = chatType == ChatType.unknown ? _extractChatType(doc) : chatType;
      chatId ??= _extractChatId(doc);

      Message? prev;
      for (final el in doc.querySelectorAll('.message')) {
        final m = _parseMessage(el, prev);
        if (m == null) continue;
        messages.add(m);
        if (!m.isService) {
          lastReal = m;
          prev = m;
        }
      }
    }

    final preview = lastReal == null ? null : _preview(lastReal);

    return ParsedExport(
      chat: Chat(
        id: chatId ?? exportRoot.hashCode,
        name: chatName ?? 'Imported chat',
        type: chatType,
        exportRoot: exportRoot,
        messageCount: messages.length,
        lastMessageDate: lastReal?.date,
        lastMessagePreview: preview,
      ),
      messages: messages,
    );
  }

  Future<List<File>> _listMessageFiles(String root) async {
    final dir = Directory(root);
    if (!dir.existsSync()) return const [];
    final result = <File>[];
    await for (final ent in dir.list(followLinks: false)) {
      if (ent is File) {
        final name = p.basename(ent.path);
        if (name.startsWith('messages') && name.endsWith('.html')) {
          result.add(ent);
        }
      }
    }
    return result;
  }

  String? _extractChatName(dom.Document doc) {
    final el = doc.querySelector('.page_header .text.bold') ??
        doc.querySelector('.text.bold');
    return el?.text.trim();
  }

  ChatType _extractChatType(dom.Document doc) {
