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
    return MessagesCompanion.insert(
      chatId: chatId,
      messageId: m.id,
      kind: m.kind.name,
      date: m.date,
      fromName: m.fromName,
      editedDate: Value(m.editedDate),
      fromId: Value(m.fromId),
      plainText: Value(m.plainText),
      entitiesJson: Value(_encodeEntities(m.entities)),
      replyToId: Value(m.replyToId),
      forwardedFrom: Value(m.forwardedFrom),
      forwardedDate: Value(m.forwardedDate),
      mediaJson: Value(_encodeMedia(m.media)),
      contactJson: Value(_encodeContact(m.contact)),
      locationJson: Value(_encodeLocation(m.location)),
      pollJson: Value(_encodePoll(m.poll)),
      action: Value(m.action?.name),
      actionActorsJson: Value(m.actionActors.isEmpty ? null : json.encode(m.actionActors)),
      actionTitle: Value(m.actionTitle),
      viaBotId: Value(m.viaBotId),
      viaBotName: Value(m.viaBotName),
      pinned: Value(m.pinned),
    );
  }

  Future<List<Chat>> listChats() async {
    final rows = await (_db.select(_db.chats)
          ..orderBy([
            (t) => OrderingTerm(
                expression: t.lastMessageDate, mode: OrderingMode.desc)
          ]))
        .get();
    return rows.map(_chatFromRow).toList();
  }

  Future<Chat?> chatById(int id) async {
    final row = await (_db.select(_db.chats)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _chatFromRow(row);
  }
