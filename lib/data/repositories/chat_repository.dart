import 'dart:convert';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../models/chat.dart';
import '../models/contact_info.dart';
import '../models/media_attachment.dart';
import '../models/message.dart';
import '../models/text_entity.dart';

class ChatRepository {
  ChatRepository(this._db);

  final AppDatabase _db;

  Future<int> upsertChat(Chat chat) async {
    await _db.into(_db.chats).insertOnConflictUpdate(ChatsCompanion(
          id: Value(chat.id),
          name: Value(chat.name),
          type: Value(chat.type.name),
          exportRoot: Value(chat.exportRoot),
          messageCount: Value(chat.messageCount),
          lastMessageDate: Value(chat.lastMessageDate),
          lastMessagePreview: Value(chat.lastMessagePreview),
        ));
    return chat.id;
  }

  Future<void> insertMessages(int chatId, List<Message> messages) async {
    await _db.batch((b) {
      for (final m in messages) {
        b.insert(
          _db.messages,
          _messageCompanion(chatId, m),
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }

  MessagesCompanion _messageCompanion(int chatId, Message m) {
