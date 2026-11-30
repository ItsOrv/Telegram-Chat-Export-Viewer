import 'dart:convert';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../models/chat.dart';
import '../models/chat_stats.dart';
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
          photoPath: Value(chat.photoPath),
        ));
    return chat.id;
  }

  Future<void> insertMessages(
    int chatId,
    List<Message> messages, {
    int chunkSize = 1000,
    void Function(int done, int total)? onProgress,
  }) async {
    final total = messages.length;
    for (var start = 0; start < total; start += chunkSize) {
      final end = (start + chunkSize).clamp(0, total);
      final slice = messages.sublist(start, end);
      await _db.batch((b) {
        for (final m in slice) {
          b.insert(
            _db.messages,
            _messageCompanion(chatId, m),
            mode: InsertMode.insertOrReplace,
          );
        }
      });
      onProgress?.call(end, total);
    }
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

  Future<int> deleteChat(int id) async {
    return _db.transaction(() async {
      await (_db.delete(_db.messages)..where((t) => t.chatId.equals(id))).go();
      return (_db.delete(_db.chats)..where((t) => t.id.equals(id))).go();
    });
  }

  Future<List<Message>> loadPage({
    required int chatId,
    required int limit,
    int? beforeMessageId,
    int? afterMessageId,
  }) async {
    final query = _db.select(_db.messages)..where((t) => t.chatId.equals(chatId));
    if (beforeMessageId != null) {
      query.where((t) => t.messageId.isSmallerThanValue(beforeMessageId));
      query.orderBy(
          [(t) => OrderingTerm(expression: t.messageId, mode: OrderingMode.desc)]);
    } else if (afterMessageId != null) {
      query.where((t) => t.messageId.isBiggerThanValue(afterMessageId));
      query.orderBy(
          [(t) => OrderingTerm(expression: t.messageId, mode: OrderingMode.asc)]);
    } else {
      query.orderBy(
          [(t) => OrderingTerm(expression: t.messageId, mode: OrderingMode.desc)]);
    }
    query.limit(limit);
    final rows = await query.get();
    final ordered = beforeMessageId == null && afterMessageId == null
        ? rows.reversed.toList()
        : rows.reversed.toList();
    return ordered.map(_messageFromRow).toList();
  }

  Future<Map<int, Message>> fetchMessagesByIds(int chatId, Set<int> ids) async {
    if (ids.isEmpty) return const {};
    final rows = await (_db.select(_db.messages)
          ..where((t) => t.chatId.equals(chatId) & t.messageId.isIn(ids)))
        .get();
    return {for (final r in rows) r.messageId: _messageFromRow(r)};
  }

  Future<List<String>> photoPathsInChat(int chatId) async {
    final rows = await (_db.select(_db.messages)
          ..where((t) =>
              t.chatId.equals(chatId) &
              t.mediaJson.isNotNull() &
              t.mediaJson.like('%"type":"photo"%'))
          ..orderBy([(t) => OrderingTerm(expression: t.messageId)]))
        .get();
    final paths = <String>[];
    for (final r in rows) {
      final media = _decodeMedia(r.mediaJson);
      if (media?.path != null) paths.add(media!.path!);
    }
    return paths;
  }

  Future<ChatStats> chatStats(int chatId) async {
    final rows = await (_db.select(_db.messages)
          ..where((t) => t.chatId.equals(chatId)))
        .get();

    final senderCounts = <String, int>{};
    final hourCounts = List<int>.filled(24, 0);
    final monthCounts = <String, int>{};
    var totalMessages = 0;
    var serviceMessages = 0;
    var photoCount = 0;
    var videoCount = 0;
    var voiceCount = 0;
    var stickerCount = 0;
    var fileCount = 0;
    var linkCount = 0;
    var replyCount = 0;
    var forwardCount = 0;
    var editedCount = 0;
    var charCount = 0;

    DateTime? first;
    DateTime? last;

    for (final r in rows) {
      totalMessages++;
      if (r.kind == 'service') {
        serviceMessages++;
      } else if (r.fromName.isNotEmpty) {
        senderCounts[r.fromName] = (senderCounts[r.fromName] ?? 0) + 1;
      }
      hourCounts[r.date.hour]++;
      final ym = '${r.date.year}-${r.date.month.toString().padLeft(2, '0')}';
      monthCounts[ym] = (monthCounts[ym] ?? 0) + 1;
      first = first == null || r.date.isBefore(first) ? r.date : first;
      last = last == null || r.date.isAfter(last) ? r.date : last;
      charCount += r.plainText.length;
      if (r.replyToId != null) replyCount++;
      if (r.forwardedFrom != null) forwardCount++;
      if (r.editedDate != null) editedCount++;
      if (r.entitiesJson != null && r.entitiesJson!.contains('"type":"link"')) {
        linkCount++;
      }
      if (r.mediaJson != null) {
        final mediaStr = r.mediaJson!;
        if (mediaStr.contains('"type":"photo"')) photoCount++;
        if (mediaStr.contains('"type":"video"')) videoCount++;
        if (mediaStr.contains('"type":"voice"')) voiceCount++;
        if (mediaStr.contains('"type":"sticker"')) stickerCount++;
        if (mediaStr.contains('"type":"file"')) fileCount++;
      }
    }

    return ChatStats(
      totalMessages: totalMessages,
      textMessages: totalMessages - serviceMessages,
      serviceMessages: serviceMessages,
      photoCount: photoCount,
      videoCount: videoCount,
      voiceCount: voiceCount,
      stickerCount: stickerCount,
      fileCount: fileCount,
      linkCount: linkCount,
      replyCount: replyCount,
      forwardCount: forwardCount,
      editedCount: editedCount,
      charCount: charCount,
      first: first,
      last: last,
      senderCounts: senderCounts,
      hourCounts: hourCounts,
      monthCounts: monthCounts,
    );
  }

  Future<List<MessageRow>> searchByText(
      {required String query, int limit = 100}) async {
    if (query.trim().isEmpty) return const [];
    final escaped = query.replaceAll('"', '""');
    final result = await _db.customSelect(
      'SELECT m.* FROM messages m '
      'JOIN messages_fts f ON f.rowid = m.row_id '
      'WHERE messages_fts MATCH ? '
      'ORDER BY m.date DESC LIMIT ?',
      variables: [Variable.withString('"$escaped"*'), Variable.withInt(limit)],
      readsFrom: {_db.messages},
    ).get();
    return result.map((r) => _db.messages.map(r.data)).toList();
  }

  Chat _chatFromRow(ChatRow r) => Chat(
        id: r.id,
        name: r.name,
        type: Chat.parseType(r.type),
        exportRoot: r.exportRoot,
        messageCount: r.messageCount,
        lastMessageDate: r.lastMessageDate,
        lastMessagePreview: r.lastMessagePreview,
        photoPath: r.photoPath,
      );

  Message _messageFromRow(MessageRow r) => Message(
        id: r.messageId,
        kind: r.kind == 'service' ? MessageKind.service : MessageKind.message,
        date: r.date,
        editedDate: r.editedDate,
        fromName: r.fromName,
        fromId: r.fromId,
        entities: _decodeEntities(r.entitiesJson),
        replyToId: r.replyToId,
        forwardedFrom: r.forwardedFrom,
        forwardedDate: r.forwardedDate,
        media: _decodeMedia(r.mediaJson),
        contact: _decodeContact(r.contactJson),
        location: _decodeLocation(r.locationJson),
        poll: _decodePoll(r.pollJson),
        action: _decodeAction(r.action),
        actionActors: _decodeActors(r.actionActorsJson),
        actionTitle: r.actionTitle,
        viaBotId: r.viaBotId,
        viaBotName: r.viaBotName,
        pinned: r.pinned,
      );

  String? _encodeEntities(List<TextEntity> entities) {
    if (entities.isEmpty) return null;
    return json.encode(entities
        .map((e) => {
              'type': e.type.name,
              'text': e.text,
              if (e.href != null) 'href': e.href,
              if (e.userId != null) 'user_id': e.userId,
              if (e.language != null) 'language': e.language,
              if (e.documentId != null) 'document_id': e.documentId,
            })
        .toList());
  }

  List<TextEntity> _decodeEntities(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    final list = json.decode(raw) as List;
    return list.map((e) {
      final m = e as Map<String, dynamic>;
      return TextEntity(
        type: _entityType(m['type'] as String),
        text: m['text'] as String? ?? '',
        href: m['href'] as String?,
        userId: m['user_id'] as int?,
        language: m['language'] as String?,
        documentId: m['document_id']?.toString(),
      );
    }).toList();
  }

  EntityType _entityType(String name) {
    for (final t in EntityType.values) {
      if (t.name == name) return t;
    }
    return EntityType.plain;
  }

  String? _encodeMedia(MediaAttachment? m) {
    if (m == null) return null;
    return json.encode({
      'type': m.type.name,
      if (m.path != null) 'path': m.path,
      if (m.thumbnail != null) 'thumbnail': m.thumbnail,
      if (m.width != null) 'width': m.width,
      if (m.height != null) 'height': m.height,
      if (m.durationSeconds != null) 'duration_seconds': m.durationSeconds,
      if (m.mimeType != null) 'mime_type': m.mimeType,
      if (m.fileName != null) 'file_name': m.fileName,
      if (m.fileSize != null) 'file_size': m.fileSize,
      if (m.title != null) 'title': m.title,
      if (m.performer != null) 'performer': m.performer,
      'sticker': m.sticker,
    });
  }

  MediaAttachment? _decodeMedia(String? raw) {
    if (raw == null) return null;
    final m = json.decode(raw) as Map<String, dynamic>;
    return MediaAttachment(
      type: _mediaType(m['type'] as String),
      path: m['path'] as String?,
      thumbnail: m['thumbnail'] as String?,
      width: m['width'] as int?,
      height: m['height'] as int?,
      durationSeconds: m['duration_seconds'] as int?,
      mimeType: m['mime_type'] as String?,
      fileName: m['file_name'] as String?,
      fileSize: m['file_size'] as int?,
      title: m['title'] as String?,
      performer: m['performer'] as String?,
      sticker: m['sticker'] as bool? ?? false,
    );
  }

  MediaType _mediaType(String name) {
    for (final t in MediaType.values) {
      if (t.name == name) return t;
    }
    return MediaType.unknown;
  }

  String? _encodeContact(ContactInfo? c) {
    if (c == null) return null;
    return json.encode({
      'first_name': c.firstName,
      if (c.lastName != null) 'last_name': c.lastName,
      if (c.phoneNumber != null) 'phone_number': c.phoneNumber,
      if (c.vcard != null) 'vcard': c.vcard,
    });
  }

  ContactInfo? _decodeContact(String? raw) {
    if (raw == null) return null;
    final m = json.decode(raw) as Map<String, dynamic>;
    return ContactInfo(
      firstName: m['first_name'] as String? ?? '',
      lastName: m['last_name'] as String?,
      phoneNumber: m['phone_number'] as String?,
      vcard: m['vcard'] as String?,
    );
  }

  String? _encodeLocation(LocationInfo? l) {
    if (l == null) return null;
    return json.encode({
      'latitude': l.latitude,
      'longitude': l.longitude,
      if (l.title != null) 'title': l.title,
      if (l.address != null) 'address': l.address,
      if (l.livePeriodSeconds != null) 'live_period_seconds': l.livePeriodSeconds,
    });
  }

  LocationInfo? _decodeLocation(String? raw) {
    if (raw == null) return null;
    final m = json.decode(raw) as Map<String, dynamic>;
    return LocationInfo(
      latitude: (m['latitude'] as num).toDouble(),
      longitude: (m['longitude'] as num).toDouble(),
      title: m['title'] as String?,
      address: m['address'] as String?,
      livePeriodSeconds: m['live_period_seconds'] as int?,
    );
  }

  String? _encodePoll(PollInfo? p) {
    if (p == null) return null;
    return json.encode({
      'question': p.question,
      'total_voters': p.totalVoters,
      'closed': p.closed,
      'answers': p.answers
          .map((a) => {'text': a.text, 'voters': a.voters, 'chosen': a.chosen})
          .toList(),
    });
  }

  PollInfo? _decodePoll(String? raw) {
    if (raw == null) return null;
    final m = json.decode(raw) as Map<String, dynamic>;
    final answers = (m['answers'] as List)
        .map((a) => PollAnswer(
              text: a['text'] as String,
              voters: a['voters'] as int? ?? 0,
              chosen: a['chosen'] as bool? ?? false,
            ))
        .toList();
    return PollInfo(
      question: m['question'] as String,
      answers: answers,
      totalVoters: m['total_voters'] as int? ?? 0,
      closed: m['closed'] as bool? ?? false,
    );
  }

  ServiceAction? _decodeAction(String? name) {
    if (name == null) return null;
    for (final a in ServiceAction.values) {
      if (a.name == name) return a;
    }
    return ServiceAction.unknown;
  }

  List<String> _decodeActors(String? raw) {
    if (raw == null) return const [];
    return (json.decode(raw) as List).cast<String>();
  }
}
