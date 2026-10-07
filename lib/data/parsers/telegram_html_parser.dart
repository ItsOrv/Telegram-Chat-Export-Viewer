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
