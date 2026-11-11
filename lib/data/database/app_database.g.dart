// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ChatsTable extends Chats with TableInfo<$ChatsTable, ChatRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChatsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exportRootMeta = const VerificationMeta(
    'exportRoot',
  );
  @override
  late final GeneratedColumn<String> exportRoot = GeneratedColumn<String>(
    'export_root',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageCountMeta = const VerificationMeta(
    'messageCount',
  );
  @override
  late final GeneratedColumn<int> messageCount = GeneratedColumn<int>(
    'message_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastMessageDateMeta = const VerificationMeta(
    'lastMessageDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastMessageDate =
      GeneratedColumn<DateTime>(
        'last_message_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastMessagePreviewMeta =
      const VerificationMeta('lastMessagePreview');
  @override
  late final GeneratedColumn<String> lastMessagePreview =
      GeneratedColumn<String>(
        'last_message_preview',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _importedAtMeta = const VerificationMeta(
    'importedAt',
  );
  @override
  late final GeneratedColumn<DateTime> importedAt = GeneratedColumn<DateTime>(
    'imported_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    type,
    exportRoot,
    messageCount,
    lastMessageDate,
    lastMessagePreview,
    photoPath,
    importedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chats';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChatRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('export_root')) {
      context.handle(
        _exportRootMeta,
        exportRoot.isAcceptableOrUnknown(data['export_root']!, _exportRootMeta),
      );
    } else if (isInserting) {
      context.missing(_exportRootMeta);
    }
    if (data.containsKey('message_count')) {
      context.handle(
        _messageCountMeta,
        messageCount.isAcceptableOrUnknown(
          data['message_count']!,
          _messageCountMeta,
        ),
      );
    }
    if (data.containsKey('last_message_date')) {
      context.handle(
        _lastMessageDateMeta,
        lastMessageDate.isAcceptableOrUnknown(
          data['last_message_date']!,
          _lastMessageDateMeta,
        ),
      );
    }
    if (data.containsKey('last_message_preview')) {
      context.handle(
        _lastMessagePreviewMeta,
        lastMessagePreview.isAcceptableOrUnknown(
          data['last_message_preview']!,
          _lastMessagePreviewMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('imported_at')) {
      context.handle(
        _importedAtMeta,
        importedAt.isAcceptableOrUnknown(data['imported_at']!, _importedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChatRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChatRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      exportRoot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}export_root'],
      )!,
      messageCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}message_count'],
      )!,
      lastMessageDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_message_date'],
      ),
      lastMessagePreview: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_message_preview'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      importedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}imported_at'],
      )!,
    );
  }

  @override
  $ChatsTable createAlias(String alias) {
    return $ChatsTable(attachedDatabase, alias);
  }
}

class ChatRow extends DataClass implements Insertable<ChatRow> {
  final int id;
  final String name;
  final String type;
  final String exportRoot;
  final int messageCount;
  final DateTime? lastMessageDate;
  final String? lastMessagePreview;
  final String? photoPath;
  final DateTime importedAt;
  const ChatRow({
    required this.id,
    required this.name,
    required this.type,
    required this.exportRoot,
    required this.messageCount,
    this.lastMessageDate,
    this.lastMessagePreview,
    this.photoPath,
    required this.importedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['export_root'] = Variable<String>(exportRoot);
    map['message_count'] = Variable<int>(messageCount);
    if (!nullToAbsent || lastMessageDate != null) {
      map['last_message_date'] = Variable<DateTime>(lastMessageDate);
    }
    if (!nullToAbsent || lastMessagePreview != null) {
      map['last_message_preview'] = Variable<String>(lastMessagePreview);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['imported_at'] = Variable<DateTime>(importedAt);
    return map;
  }

  ChatsCompanion toCompanion(bool nullToAbsent) {
    return ChatsCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      exportRoot: Value(exportRoot),
      messageCount: Value(messageCount),
      lastMessageDate: lastMessageDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessageDate),
      lastMessagePreview: lastMessagePreview == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMessagePreview),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      importedAt: Value(importedAt),
    );
  }

  factory ChatRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChatRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      exportRoot: serializer.fromJson<String>(json['exportRoot']),
      messageCount: serializer.fromJson<int>(json['messageCount']),
      lastMessageDate: serializer.fromJson<DateTime?>(json['lastMessageDate']),
      lastMessagePreview: serializer.fromJson<String?>(
        json['lastMessagePreview'],
      ),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      importedAt: serializer.fromJson<DateTime>(json['importedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'exportRoot': serializer.toJson<String>(exportRoot),
      'messageCount': serializer.toJson<int>(messageCount),
      'lastMessageDate': serializer.toJson<DateTime?>(lastMessageDate),
      'lastMessagePreview': serializer.toJson<String?>(lastMessagePreview),
      'photoPath': serializer.toJson<String?>(photoPath),
      'importedAt': serializer.toJson<DateTime>(importedAt),
    };
  }

  ChatRow copyWith({
    int? id,
    String? name,
    String? type,
    String? exportRoot,
    int? messageCount,
    Value<DateTime?> lastMessageDate = const Value.absent(),
    Value<String?> lastMessagePreview = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    DateTime? importedAt,
  }) => ChatRow(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    exportRoot: exportRoot ?? this.exportRoot,
    messageCount: messageCount ?? this.messageCount,
    lastMessageDate: lastMessageDate.present
        ? lastMessageDate.value
        : this.lastMessageDate,
    lastMessagePreview: lastMessagePreview.present
        ? lastMessagePreview.value
        : this.lastMessagePreview,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    importedAt: importedAt ?? this.importedAt,
  );
  ChatRow copyWithCompanion(ChatsCompanion data) {
    return ChatRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      exportRoot: data.exportRoot.present
          ? data.exportRoot.value
          : this.exportRoot,
      messageCount: data.messageCount.present
          ? data.messageCount.value
          : this.messageCount,
      lastMessageDate: data.lastMessageDate.present
          ? data.lastMessageDate.value
          : this.lastMessageDate,
      lastMessagePreview: data.lastMessagePreview.present
          ? data.lastMessagePreview.value
          : this.lastMessagePreview,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      importedAt: data.importedAt.present
          ? data.importedAt.value
          : this.importedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChatRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('exportRoot: $exportRoot, ')
          ..write('messageCount: $messageCount, ')
          ..write('lastMessageDate: $lastMessageDate, ')
          ..write('lastMessagePreview: $lastMessagePreview, ')
          ..write('photoPath: $photoPath, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    type,
    exportRoot,
    messageCount,
    lastMessageDate,
    lastMessagePreview,
    photoPath,
    importedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChatRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.exportRoot == this.exportRoot &&
          other.messageCount == this.messageCount &&
          other.lastMessageDate == this.lastMessageDate &&
          other.lastMessagePreview == this.lastMessagePreview &&
          other.photoPath == this.photoPath &&
          other.importedAt == this.importedAt);
}

class ChatsCompanion extends UpdateCompanion<ChatRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> exportRoot;
  final Value<int> messageCount;
  final Value<DateTime?> lastMessageDate;
  final Value<String?> lastMessagePreview;
  final Value<String?> photoPath;
  final Value<DateTime> importedAt;
  const ChatsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.exportRoot = const Value.absent(),
    this.messageCount = const Value.absent(),
    this.lastMessageDate = const Value.absent(),
    this.lastMessagePreview = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.importedAt = const Value.absent(),
  });
  ChatsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String type,
    required String exportRoot,
    this.messageCount = const Value.absent(),
    this.lastMessageDate = const Value.absent(),
    this.lastMessagePreview = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.importedAt = const Value.absent(),
  }) : name = Value(name),
       type = Value(type),
       exportRoot = Value(exportRoot);
  static Insertable<ChatRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? exportRoot,
    Expression<int>? messageCount,
    Expression<DateTime>? lastMessageDate,
    Expression<String>? lastMessagePreview,
    Expression<String>? photoPath,
    Expression<DateTime>? importedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (exportRoot != null) 'export_root': exportRoot,
      if (messageCount != null) 'message_count': messageCount,
      if (lastMessageDate != null) 'last_message_date': lastMessageDate,
      if (lastMessagePreview != null)
        'last_message_preview': lastMessagePreview,
      if (photoPath != null) 'photo_path': photoPath,
      if (importedAt != null) 'imported_at': importedAt,
    });
  }

  ChatsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? type,
    Value<String>? exportRoot,
    Value<int>? messageCount,
    Value<DateTime?>? lastMessageDate,
    Value<String?>? lastMessagePreview,
    Value<String?>? photoPath,
    Value<DateTime>? importedAt,
  }) {
    return ChatsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      exportRoot: exportRoot ?? this.exportRoot,
      messageCount: messageCount ?? this.messageCount,
      lastMessageDate: lastMessageDate ?? this.lastMessageDate,
      lastMessagePreview: lastMessagePreview ?? this.lastMessagePreview,
      photoPath: photoPath ?? this.photoPath,
      importedAt: importedAt ?? this.importedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (exportRoot.present) {
      map['export_root'] = Variable<String>(exportRoot.value);
    }
    if (messageCount.present) {
      map['message_count'] = Variable<int>(messageCount.value);
    }
    if (lastMessageDate.present) {
      map['last_message_date'] = Variable<DateTime>(lastMessageDate.value);
    }
    if (lastMessagePreview.present) {
      map['last_message_preview'] = Variable<String>(lastMessagePreview.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<DateTime>(importedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChatsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('exportRoot: $exportRoot, ')
          ..write('messageCount: $messageCount, ')
          ..write('lastMessageDate: $lastMessageDate, ')
          ..write('lastMessagePreview: $lastMessagePreview, ')
          ..write('photoPath: $photoPath, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }
}

class $MessagesTable extends Messages
    with TableInfo<$MessagesTable, MessageRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _rowIdMeta = const VerificationMeta('rowId');
  @override
  late final GeneratedColumn<int> rowId = GeneratedColumn<int>(
    'row_id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _chatIdMeta = const VerificationMeta('chatId');
  @override
  late final GeneratedColumn<int> chatId = GeneratedColumn<int>(
    'chat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageIdMeta = const VerificationMeta(
    'messageId',
  );
  @override
  late final GeneratedColumn<int> messageId = GeneratedColumn<int>(
    'message_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _editedDateMeta = const VerificationMeta(
    'editedDate',
  );
  @override
  late final GeneratedColumn<DateTime> editedDate = GeneratedColumn<DateTime>(
    'edited_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fromNameMeta = const VerificationMeta(
    'fromName',
  );
  @override
  late final GeneratedColumn<String> fromName = GeneratedColumn<String>(
    'from_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromIdMeta = const VerificationMeta('fromId');
  @override
  late final GeneratedColumn<int> fromId = GeneratedColumn<int>(
    'from_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plainTextMeta = const VerificationMeta(
    'plainText',
  );
  @override
  late final GeneratedColumn<String> plainText = GeneratedColumn<String>(
    'plain_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _entitiesJsonMeta = const VerificationMeta(
    'entitiesJson',
  );
  @override
  late final GeneratedColumn<String> entitiesJson = GeneratedColumn<String>(
    'entities_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _replyToIdMeta = const VerificationMeta(
    'replyToId',
  );
  @override
  late final GeneratedColumn<int> replyToId = GeneratedColumn<int>(
    'reply_to_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _forwardedFromMeta = const VerificationMeta(
    'forwardedFrom',
  );
  @override
  late final GeneratedColumn<String> forwardedFrom = GeneratedColumn<String>(
    'forwarded_from',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _forwardedDateMeta = const VerificationMeta(
    'forwardedDate',
  );
  @override
  late final GeneratedColumn<DateTime> forwardedDate =
      GeneratedColumn<DateTime>(
        'forwarded_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _mediaJsonMeta = const VerificationMeta(
    'mediaJson',
  );
  @override
  late final GeneratedColumn<String> mediaJson = GeneratedColumn<String>(
    'media_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _contactJsonMeta = const VerificationMeta(
    'contactJson',
  );
  @override
  late final GeneratedColumn<String> contactJson = GeneratedColumn<String>(
    'contact_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _locationJsonMeta = const VerificationMeta(
    'locationJson',
  );
  @override
  late final GeneratedColumn<String> locationJson = GeneratedColumn<String>(
    'location_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pollJsonMeta = const VerificationMeta(
    'pollJson',
  );
  @override
  late final GeneratedColumn<String> pollJson = GeneratedColumn<String>(
    'poll_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actionActorsJsonMeta = const VerificationMeta(
    'actionActorsJson',
  );
  @override
  late final GeneratedColumn<String> actionActorsJson = GeneratedColumn<String>(
    'action_actors_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actionTitleMeta = const VerificationMeta(
    'actionTitle',
  );
  @override
  late final GeneratedColumn<String> actionTitle = GeneratedColumn<String>(
    'action_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _viaBotIdMeta = const VerificationMeta(
    'viaBotId',
  );
  @override
  late final GeneratedColumn<int> viaBotId = GeneratedColumn<int>(
    'via_bot_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _viaBotNameMeta = const VerificationMeta(
    'viaBotName',
  );
  @override
  late final GeneratedColumn<String> viaBotName = GeneratedColumn<String>(
    'via_bot_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinnedMeta = const VerificationMeta('pinned');
  @override
  late final GeneratedColumn<bool> pinned = GeneratedColumn<bool>(
    'pinned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pinned" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    rowId,
    chatId,
    messageId,
    kind,
    date,
    editedDate,
    fromName,
    fromId,
    plainText,
    entitiesJson,
    replyToId,
    forwardedFrom,
    forwardedDate,
    mediaJson,
    contactJson,
    locationJson,
    pollJson,
    action,
    actionActorsJson,
    actionTitle,
    viaBotId,
    viaBotName,
    pinned,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('row_id')) {
      context.handle(
        _rowIdMeta,
        rowId.isAcceptableOrUnknown(data['row_id']!, _rowIdMeta),
      );
    }
    if (data.containsKey('chat_id')) {
      context.handle(
        _chatIdMeta,
        chatId.isAcceptableOrUnknown(data['chat_id']!, _chatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_chatIdMeta);
    }
    if (data.containsKey('message_id')) {
      context.handle(
        _messageIdMeta,
        messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta),
      );
    } else if (isInserting) {
      context.missing(_messageIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('edited_date')) {
      context.handle(
        _editedDateMeta,
        editedDate.isAcceptableOrUnknown(data['edited_date']!, _editedDateMeta),
      );
    }
    if (data.containsKey('from_name')) {
      context.handle(
        _fromNameMeta,
        fromName.isAcceptableOrUnknown(data['from_name']!, _fromNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fromNameMeta);
    }
    if (data.containsKey('from_id')) {
      context.handle(
        _fromIdMeta,
        fromId.isAcceptableOrUnknown(data['from_id']!, _fromIdMeta),
      );
    }
    if (data.containsKey('plain_text')) {
      context.handle(
        _plainTextMeta,
        plainText.isAcceptableOrUnknown(data['plain_text']!, _plainTextMeta),
      );
    }
    if (data.containsKey('entities_json')) {
      context.handle(
        _entitiesJsonMeta,
        entitiesJson.isAcceptableOrUnknown(
          data['entities_json']!,
          _entitiesJsonMeta,
        ),
      );
    }
    if (data.containsKey('reply_to_id')) {
      context.handle(
        _replyToIdMeta,
        replyToId.isAcceptableOrUnknown(data['reply_to_id']!, _replyToIdMeta),
      );
    }
    if (data.containsKey('forwarded_from')) {
      context.handle(
        _forwardedFromMeta,
        forwardedFrom.isAcceptableOrUnknown(
          data['forwarded_from']!,
          _forwardedFromMeta,
        ),
      );
    }
    if (data.containsKey('forwarded_date')) {
      context.handle(
        _forwardedDateMeta,
        forwardedDate.isAcceptableOrUnknown(
          data['forwarded_date']!,
          _forwardedDateMeta,
        ),
      );
    }
    if (data.containsKey('media_json')) {
      context.handle(
        _mediaJsonMeta,
        mediaJson.isAcceptableOrUnknown(data['media_json']!, _mediaJsonMeta),
      );
    }
    if (data.containsKey('contact_json')) {
      context.handle(
        _contactJsonMeta,
        contactJson.isAcceptableOrUnknown(
          data['contact_json']!,
          _contactJsonMeta,
        ),
      );
    }
    if (data.containsKey('location_json')) {
      context.handle(
        _locationJsonMeta,
        locationJson.isAcceptableOrUnknown(
          data['location_json']!,
          _locationJsonMeta,
        ),
      );
    }
    if (data.containsKey('poll_json')) {
      context.handle(
        _pollJsonMeta,
        pollJson.isAcceptableOrUnknown(data['poll_json']!, _pollJsonMeta),
      );
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    }
    if (data.containsKey('action_actors_json')) {
      context.handle(
        _actionActorsJsonMeta,
        actionActorsJson.isAcceptableOrUnknown(
          data['action_actors_json']!,
          _actionActorsJsonMeta,
        ),
      );
    }
    if (data.containsKey('action_title')) {
      context.handle(
        _actionTitleMeta,
        actionTitle.isAcceptableOrUnknown(
          data['action_title']!,
          _actionTitleMeta,
        ),
      );
    }
    if (data.containsKey('via_bot_id')) {
      context.handle(
        _viaBotIdMeta,
        viaBotId.isAcceptableOrUnknown(data['via_bot_id']!, _viaBotIdMeta),
      );
    }
    if (data.containsKey('via_bot_name')) {
      context.handle(
        _viaBotNameMeta,
        viaBotName.isAcceptableOrUnknown(
          data['via_bot_name']!,
          _viaBotNameMeta,
        ),
      );
    }
    if (data.containsKey('pinned')) {
      context.handle(
        _pinnedMeta,
        pinned.isAcceptableOrUnknown(data['pinned']!, _pinnedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {rowId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {chatId, messageId},
  ];
  @override
  MessageRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageRow(
      rowId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}row_id'],
      )!,
      chatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chat_id'],
      )!,
      messageId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}message_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      editedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}edited_date'],
      ),
      fromName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_name'],
      )!,
      fromId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}from_id'],
      ),
      plainText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plain_text'],
      )!,
      entitiesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entities_json'],
      ),
      replyToId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reply_to_id'],
      ),
      forwardedFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}forwarded_from'],
      ),
      forwardedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}forwarded_date'],
      ),
      mediaJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_json'],
      ),
      contactJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contact_json'],
      ),
      locationJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location_json'],
      ),
      pollJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poll_json'],
      ),
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      ),
      actionActorsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action_actors_json'],
      ),
      actionTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action_title'],
      ),
      viaBotId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}via_bot_id'],
      ),
      viaBotName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}via_bot_name'],
      ),
      pinned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pinned'],
      )!,
    );
  }

  @override
  $MessagesTable createAlias(String alias) {
    return $MessagesTable(attachedDatabase, alias);
  }
}

class MessageRow extends DataClass implements Insertable<MessageRow> {
  final int rowId;
  final int chatId;
  final int messageId;
  final String kind;
  final DateTime date;
  final DateTime? editedDate;
  final String fromName;
  final int? fromId;
  final String plainText;
  final String? entitiesJson;
  final int? replyToId;
  final String? forwardedFrom;
  final DateTime? forwardedDate;
  final String? mediaJson;
  final String? contactJson;
  final String? locationJson;
  final String? pollJson;
  final String? action;
  final String? actionActorsJson;
  final String? actionTitle;
  final int? viaBotId;
  final String? viaBotName;
  final bool pinned;
  const MessageRow({
    required this.rowId,
    required this.chatId,
    required this.messageId,
    required this.kind,
    required this.date,
    this.editedDate,
    required this.fromName,
    this.fromId,
    required this.plainText,
    this.entitiesJson,
    this.replyToId,
    this.forwardedFrom,
    this.forwardedDate,
    this.mediaJson,
    this.contactJson,
    this.locationJson,
    this.pollJson,
    this.action,
    this.actionActorsJson,
    this.actionTitle,
    this.viaBotId,
    this.viaBotName,
    required this.pinned,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['row_id'] = Variable<int>(rowId);
    map['chat_id'] = Variable<int>(chatId);
    map['message_id'] = Variable<int>(messageId);
    map['kind'] = Variable<String>(kind);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || editedDate != null) {
      map['edited_date'] = Variable<DateTime>(editedDate);
    }
    map['from_name'] = Variable<String>(fromName);
    if (!nullToAbsent || fromId != null) {
      map['from_id'] = Variable<int>(fromId);
    }
    map['plain_text'] = Variable<String>(plainText);
    if (!nullToAbsent || entitiesJson != null) {
      map['entities_json'] = Variable<String>(entitiesJson);
    }
    if (!nullToAbsent || replyToId != null) {
      map['reply_to_id'] = Variable<int>(replyToId);
    }
    if (!nullToAbsent || forwardedFrom != null) {
      map['forwarded_from'] = Variable<String>(forwardedFrom);
    }
    if (!nullToAbsent || forwardedDate != null) {
      map['forwarded_date'] = Variable<DateTime>(forwardedDate);
    }
    if (!nullToAbsent || mediaJson != null) {
      map['media_json'] = Variable<String>(mediaJson);
    }
    if (!nullToAbsent || contactJson != null) {
      map['contact_json'] = Variable<String>(contactJson);
    }
    if (!nullToAbsent || locationJson != null) {
      map['location_json'] = Variable<String>(locationJson);
    }
    if (!nullToAbsent || pollJson != null) {
      map['poll_json'] = Variable<String>(pollJson);
    }
    if (!nullToAbsent || action != null) {
      map['action'] = Variable<String>(action);
    }
    if (!nullToAbsent || actionActorsJson != null) {
      map['action_actors_json'] = Variable<String>(actionActorsJson);
    }
    if (!nullToAbsent || actionTitle != null) {
      map['action_title'] = Variable<String>(actionTitle);
    }
    if (!nullToAbsent || viaBotId != null) {
      map['via_bot_id'] = Variable<int>(viaBotId);
    }
    if (!nullToAbsent || viaBotName != null) {
      map['via_bot_name'] = Variable<String>(viaBotName);
    }
    map['pinned'] = Variable<bool>(pinned);
    return map;
  }

  MessagesCompanion toCompanion(bool nullToAbsent) {
    return MessagesCompanion(
      rowId: Value(rowId),
      chatId: Value(chatId),
      messageId: Value(messageId),
      kind: Value(kind),
      date: Value(date),
      editedDate: editedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(editedDate),
      fromName: Value(fromName),
      fromId: fromId == null && nullToAbsent
          ? const Value.absent()
          : Value(fromId),
      plainText: Value(plainText),
      entitiesJson: entitiesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(entitiesJson),
      replyToId: replyToId == null && nullToAbsent
          ? const Value.absent()
          : Value(replyToId),
      forwardedFrom: forwardedFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(forwardedFrom),
      forwardedDate: forwardedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(forwardedDate),
      mediaJson: mediaJson == null && nullToAbsent
          ? const Value.absent()
          : Value(mediaJson),
      contactJson: contactJson == null && nullToAbsent
          ? const Value.absent()
          : Value(contactJson),
      locationJson: locationJson == null && nullToAbsent
          ? const Value.absent()
          : Value(locationJson),
      pollJson: pollJson == null && nullToAbsent
          ? const Value.absent()
          : Value(pollJson),
      action: action == null && nullToAbsent
          ? const Value.absent()
          : Value(action),
      actionActorsJson: actionActorsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(actionActorsJson),
      actionTitle: actionTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(actionTitle),
      viaBotId: viaBotId == null && nullToAbsent
          ? const Value.absent()
          : Value(viaBotId),
      viaBotName: viaBotName == null && nullToAbsent
          ? const Value.absent()
          : Value(viaBotName),
      pinned: Value(pinned),
    );
  }

  factory MessageRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageRow(
      rowId: serializer.fromJson<int>(json['rowId']),
      chatId: serializer.fromJson<int>(json['chatId']),
      messageId: serializer.fromJson<int>(json['messageId']),
      kind: serializer.fromJson<String>(json['kind']),
      date: serializer.fromJson<DateTime>(json['date']),
      editedDate: serializer.fromJson<DateTime?>(json['editedDate']),
      fromName: serializer.fromJson<String>(json['fromName']),
      fromId: serializer.fromJson<int?>(json['fromId']),
      plainText: serializer.fromJson<String>(json['plainText']),
      entitiesJson: serializer.fromJson<String?>(json['entitiesJson']),
      replyToId: serializer.fromJson<int?>(json['replyToId']),
      forwardedFrom: serializer.fromJson<String?>(json['forwardedFrom']),
      forwardedDate: serializer.fromJson<DateTime?>(json['forwardedDate']),
      mediaJson: serializer.fromJson<String?>(json['mediaJson']),
      contactJson: serializer.fromJson<String?>(json['contactJson']),
      locationJson: serializer.fromJson<String?>(json['locationJson']),
      pollJson: serializer.fromJson<String?>(json['pollJson']),
      action: serializer.fromJson<String?>(json['action']),
      actionActorsJson: serializer.fromJson<String?>(json['actionActorsJson']),
      actionTitle: serializer.fromJson<String?>(json['actionTitle']),
      viaBotId: serializer.fromJson<int?>(json['viaBotId']),
      viaBotName: serializer.fromJson<String?>(json['viaBotName']),
      pinned: serializer.fromJson<bool>(json['pinned']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'rowId': serializer.toJson<int>(rowId),
      'chatId': serializer.toJson<int>(chatId),
      'messageId': serializer.toJson<int>(messageId),
      'kind': serializer.toJson<String>(kind),
      'date': serializer.toJson<DateTime>(date),
      'editedDate': serializer.toJson<DateTime?>(editedDate),
      'fromName': serializer.toJson<String>(fromName),
      'fromId': serializer.toJson<int?>(fromId),
      'plainText': serializer.toJson<String>(plainText),
      'entitiesJson': serializer.toJson<String?>(entitiesJson),
      'replyToId': serializer.toJson<int?>(replyToId),
      'forwardedFrom': serializer.toJson<String?>(forwardedFrom),
      'forwardedDate': serializer.toJson<DateTime?>(forwardedDate),
      'mediaJson': serializer.toJson<String?>(mediaJson),
      'contactJson': serializer.toJson<String?>(contactJson),
      'locationJson': serializer.toJson<String?>(locationJson),
      'pollJson': serializer.toJson<String?>(pollJson),
      'action': serializer.toJson<String?>(action),
      'actionActorsJson': serializer.toJson<String?>(actionActorsJson),
      'actionTitle': serializer.toJson<String?>(actionTitle),
      'viaBotId': serializer.toJson<int?>(viaBotId),
      'viaBotName': serializer.toJson<String?>(viaBotName),
      'pinned': serializer.toJson<bool>(pinned),
    };
  }

  MessageRow copyWith({
    int? rowId,
    int? chatId,
    int? messageId,
    String? kind,
    DateTime? date,
    Value<DateTime?> editedDate = const Value.absent(),
    String? fromName,
    Value<int?> fromId = const Value.absent(),
    String? plainText,
    Value<String?> entitiesJson = const Value.absent(),
    Value<int?> replyToId = const Value.absent(),
    Value<String?> forwardedFrom = const Value.absent(),
    Value<DateTime?> forwardedDate = const Value.absent(),
    Value<String?> mediaJson = const Value.absent(),
    Value<String?> contactJson = const Value.absent(),
    Value<String?> locationJson = const Value.absent(),
    Value<String?> pollJson = const Value.absent(),
    Value<String?> action = const Value.absent(),
    Value<String?> actionActorsJson = const Value.absent(),
    Value<String?> actionTitle = const Value.absent(),
    Value<int?> viaBotId = const Value.absent(),
    Value<String?> viaBotName = const Value.absent(),
    bool? pinned,
  }) => MessageRow(
    rowId: rowId ?? this.rowId,
    chatId: chatId ?? this.chatId,
    messageId: messageId ?? this.messageId,
    kind: kind ?? this.kind,
    date: date ?? this.date,
    editedDate: editedDate.present ? editedDate.value : this.editedDate,
    fromName: fromName ?? this.fromName,
    fromId: fromId.present ? fromId.value : this.fromId,
    plainText: plainText ?? this.plainText,
    entitiesJson: entitiesJson.present ? entitiesJson.value : this.entitiesJson,
    replyToId: replyToId.present ? replyToId.value : this.replyToId,
    forwardedFrom: forwardedFrom.present
        ? forwardedFrom.value
        : this.forwardedFrom,
    forwardedDate: forwardedDate.present
        ? forwardedDate.value
        : this.forwardedDate,
    mediaJson: mediaJson.present ? mediaJson.value : this.mediaJson,
    contactJson: contactJson.present ? contactJson.value : this.contactJson,
    locationJson: locationJson.present ? locationJson.value : this.locationJson,
    pollJson: pollJson.present ? pollJson.value : this.pollJson,
    action: action.present ? action.value : this.action,
    actionActorsJson: actionActorsJson.present
        ? actionActorsJson.value
        : this.actionActorsJson,
    actionTitle: actionTitle.present ? actionTitle.value : this.actionTitle,
    viaBotId: viaBotId.present ? viaBotId.value : this.viaBotId,
    viaBotName: viaBotName.present ? viaBotName.value : this.viaBotName,
    pinned: pinned ?? this.pinned,
  );
  MessageRow copyWithCompanion(MessagesCompanion data) {
    return MessageRow(
      rowId: data.rowId.present ? data.rowId.value : this.rowId,
      chatId: data.chatId.present ? data.chatId.value : this.chatId,
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      kind: data.kind.present ? data.kind.value : this.kind,
      date: data.date.present ? data.date.value : this.date,
      editedDate: data.editedDate.present
          ? data.editedDate.value
          : this.editedDate,
      fromName: data.fromName.present ? data.fromName.value : this.fromName,
      fromId: data.fromId.present ? data.fromId.value : this.fromId,
      plainText: data.plainText.present ? data.plainText.value : this.plainText,
      entitiesJson: data.entitiesJson.present
          ? data.entitiesJson.value
          : this.entitiesJson,
      replyToId: data.replyToId.present ? data.replyToId.value : this.replyToId,
      forwardedFrom: data.forwardedFrom.present
          ? data.forwardedFrom.value
          : this.forwardedFrom,
      forwardedDate: data.forwardedDate.present
          ? data.forwardedDate.value
          : this.forwardedDate,
      mediaJson: data.mediaJson.present ? data.mediaJson.value : this.mediaJson,
      contactJson: data.contactJson.present
          ? data.contactJson.value
          : this.contactJson,
      locationJson: data.locationJson.present
          ? data.locationJson.value
          : this.locationJson,
      pollJson: data.pollJson.present ? data.pollJson.value : this.pollJson,
      action: data.action.present ? data.action.value : this.action,
      actionActorsJson: data.actionActorsJson.present
          ? data.actionActorsJson.value
          : this.actionActorsJson,
      actionTitle: data.actionTitle.present
          ? data.actionTitle.value
          : this.actionTitle,
      viaBotId: data.viaBotId.present ? data.viaBotId.value : this.viaBotId,
      viaBotName: data.viaBotName.present
          ? data.viaBotName.value
          : this.viaBotName,
      pinned: data.pinned.present ? data.pinned.value : this.pinned,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageRow(')
          ..write('rowId: $rowId, ')
          ..write('chatId: $chatId, ')
          ..write('messageId: $messageId, ')
          ..write('kind: $kind, ')
          ..write('date: $date, ')
          ..write('editedDate: $editedDate, ')
          ..write('fromName: $fromName, ')
          ..write('fromId: $fromId, ')
          ..write('plainText: $plainText, ')
          ..write('entitiesJson: $entitiesJson, ')
          ..write('replyToId: $replyToId, ')
          ..write('forwardedFrom: $forwardedFrom, ')
          ..write('forwardedDate: $forwardedDate, ')
          ..write('mediaJson: $mediaJson, ')
          ..write('contactJson: $contactJson, ')
          ..write('locationJson: $locationJson, ')
          ..write('pollJson: $pollJson, ')
          ..write('action: $action, ')
          ..write('actionActorsJson: $actionActorsJson, ')
          ..write('actionTitle: $actionTitle, ')
          ..write('viaBotId: $viaBotId, ')
          ..write('viaBotName: $viaBotName, ')
          ..write('pinned: $pinned')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    rowId,
    chatId,
    messageId,
    kind,
    date,
    editedDate,
    fromName,
    fromId,
    plainText,
    entitiesJson,
    replyToId,
    forwardedFrom,
    forwardedDate,
    mediaJson,
    contactJson,
    locationJson,
    pollJson,
    action,
    actionActorsJson,
    actionTitle,
    viaBotId,
    viaBotName,
    pinned,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageRow &&
          other.rowId == this.rowId &&
          other.chatId == this.chatId &&
          other.messageId == this.messageId &&
          other.kind == this.kind &&
          other.date == this.date &&
          other.editedDate == this.editedDate &&
          other.fromName == this.fromName &&
          other.fromId == this.fromId &&
          other.plainText == this.plainText &&
          other.entitiesJson == this.entitiesJson &&
          other.replyToId == this.replyToId &&
          other.forwardedFrom == this.forwardedFrom &&
          other.forwardedDate == this.forwardedDate &&
          other.mediaJson == this.mediaJson &&
          other.contactJson == this.contactJson &&
          other.locationJson == this.locationJson &&
          other.pollJson == this.pollJson &&
          other.action == this.action &&
          other.actionActorsJson == this.actionActorsJson &&
          other.actionTitle == this.actionTitle &&
          other.viaBotId == this.viaBotId &&
          other.viaBotName == this.viaBotName &&
          other.pinned == this.pinned);
}

class MessagesCompanion extends UpdateCompanion<MessageRow> {
  final Value<int> rowId;
  final Value<int> chatId;
  final Value<int> messageId;
  final Value<String> kind;
  final Value<DateTime> date;
  final Value<DateTime?> editedDate;
  final Value<String> fromName;
  final Value<int?> fromId;
  final Value<String> plainText;
  final Value<String?> entitiesJson;
  final Value<int?> replyToId;
  final Value<String?> forwardedFrom;
  final Value<DateTime?> forwardedDate;
  final Value<String?> mediaJson;
  final Value<String?> contactJson;
  final Value<String?> locationJson;
  final Value<String?> pollJson;
  final Value<String?> action;
  final Value<String?> actionActorsJson;
  final Value<String?> actionTitle;
  final Value<int?> viaBotId;
  final Value<String?> viaBotName;
  final Value<bool> pinned;
  const MessagesCompanion({
    this.rowId = const Value.absent(),
    this.chatId = const Value.absent(),
    this.messageId = const Value.absent(),
    this.kind = const Value.absent(),
    this.date = const Value.absent(),
    this.editedDate = const Value.absent(),
    this.fromName = const Value.absent(),
    this.fromId = const Value.absent(),
    this.plainText = const Value.absent(),
    this.entitiesJson = const Value.absent(),
    this.replyToId = const Value.absent(),
    this.forwardedFrom = const Value.absent(),
    this.forwardedDate = const Value.absent(),
    this.mediaJson = const Value.absent(),
    this.contactJson = const Value.absent(),
    this.locationJson = const Value.absent(),
    this.pollJson = const Value.absent(),
    this.action = const Value.absent(),
    this.actionActorsJson = const Value.absent(),
    this.actionTitle = const Value.absent(),
    this.viaBotId = const Value.absent(),
    this.viaBotName = const Value.absent(),
    this.pinned = const Value.absent(),
  });
  MessagesCompanion.insert({
    this.rowId = const Value.absent(),
    required int chatId,
    required int messageId,
    required String kind,
    required DateTime date,
    this.editedDate = const Value.absent(),
    required String fromName,
    this.fromId = const Value.absent(),
    this.plainText = const Value.absent(),
    this.entitiesJson = const Value.absent(),
    this.replyToId = const Value.absent(),
    this.forwardedFrom = const Value.absent(),
    this.forwardedDate = const Value.absent(),
    this.mediaJson = const Value.absent(),
    this.contactJson = const Value.absent(),
    this.locationJson = const Value.absent(),
    this.pollJson = const Value.absent(),
    this.action = const Value.absent(),
    this.actionActorsJson = const Value.absent(),
    this.actionTitle = const Value.absent(),
    this.viaBotId = const Value.absent(),
    this.viaBotName = const Value.absent(),
    this.pinned = const Value.absent(),
  }) : chatId = Value(chatId),
       messageId = Value(messageId),
       kind = Value(kind),
       date = Value(date),
       fromName = Value(fromName);
  static Insertable<MessageRow> custom({
    Expression<int>? rowId,
    Expression<int>? chatId,
    Expression<int>? messageId,
    Expression<String>? kind,
    Expression<DateTime>? date,
    Expression<DateTime>? editedDate,
    Expression<String>? fromName,
    Expression<int>? fromId,
    Expression<String>? plainText,
    Expression<String>? entitiesJson,
    Expression<int>? replyToId,
    Expression<String>? forwardedFrom,
    Expression<DateTime>? forwardedDate,
    Expression<String>? mediaJson,
    Expression<String>? contactJson,
    Expression<String>? locationJson,
    Expression<String>? pollJson,
    Expression<String>? action,
    Expression<String>? actionActorsJson,
    Expression<String>? actionTitle,
    Expression<int>? viaBotId,
    Expression<String>? viaBotName,
    Expression<bool>? pinned,
  }) {
    return RawValuesInsertable({
      if (rowId != null) 'row_id': rowId,
      if (chatId != null) 'chat_id': chatId,
      if (messageId != null) 'message_id': messageId,
      if (kind != null) 'kind': kind,
      if (date != null) 'date': date,
      if (editedDate != null) 'edited_date': editedDate,
      if (fromName != null) 'from_name': fromName,
      if (fromId != null) 'from_id': fromId,
      if (plainText != null) 'plain_text': plainText,
      if (entitiesJson != null) 'entities_json': entitiesJson,
      if (replyToId != null) 'reply_to_id': replyToId,
      if (forwardedFrom != null) 'forwarded_from': forwardedFrom,
      if (forwardedDate != null) 'forwarded_date': forwardedDate,
      if (mediaJson != null) 'media_json': mediaJson,
      if (contactJson != null) 'contact_json': contactJson,
      if (locationJson != null) 'location_json': locationJson,
      if (pollJson != null) 'poll_json': pollJson,
      if (action != null) 'action': action,
      if (actionActorsJson != null) 'action_actors_json': actionActorsJson,
      if (actionTitle != null) 'action_title': actionTitle,
      if (viaBotId != null) 'via_bot_id': viaBotId,
      if (viaBotName != null) 'via_bot_name': viaBotName,
      if (pinned != null) 'pinned': pinned,
    });
  }

  MessagesCompanion copyWith({
    Value<int>? rowId,
    Value<int>? chatId,
    Value<int>? messageId,
    Value<String>? kind,
    Value<DateTime>? date,
    Value<DateTime?>? editedDate,
    Value<String>? fromName,
    Value<int?>? fromId,
    Value<String>? plainText,
    Value<String?>? entitiesJson,
    Value<int?>? replyToId,
    Value<String?>? forwardedFrom,
    Value<DateTime?>? forwardedDate,
    Value<String?>? mediaJson,
    Value<String?>? contactJson,
    Value<String?>? locationJson,
    Value<String?>? pollJson,
    Value<String?>? action,
    Value<String?>? actionActorsJson,
    Value<String?>? actionTitle,
    Value<int?>? viaBotId,
    Value<String?>? viaBotName,
    Value<bool>? pinned,
  }) {
    return MessagesCompanion(
      rowId: rowId ?? this.rowId,
      chatId: chatId ?? this.chatId,
      messageId: messageId ?? this.messageId,
      kind: kind ?? this.kind,
      date: date ?? this.date,
      editedDate: editedDate ?? this.editedDate,
      fromName: fromName ?? this.fromName,
      fromId: fromId ?? this.fromId,
      plainText: plainText ?? this.plainText,
      entitiesJson: entitiesJson ?? this.entitiesJson,
      replyToId: replyToId ?? this.replyToId,
      forwardedFrom: forwardedFrom ?? this.forwardedFrom,
      forwardedDate: forwardedDate ?? this.forwardedDate,
      mediaJson: mediaJson ?? this.mediaJson,
      contactJson: contactJson ?? this.contactJson,
      locationJson: locationJson ?? this.locationJson,
      pollJson: pollJson ?? this.pollJson,
      action: action ?? this.action,
      actionActorsJson: actionActorsJson ?? this.actionActorsJson,
      actionTitle: actionTitle ?? this.actionTitle,
      viaBotId: viaBotId ?? this.viaBotId,
      viaBotName: viaBotName ?? this.viaBotName,
      pinned: pinned ?? this.pinned,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (rowId.present) {
      map['row_id'] = Variable<int>(rowId.value);
    }
    if (chatId.present) {
      map['chat_id'] = Variable<int>(chatId.value);
    }
    if (messageId.present) {
      map['message_id'] = Variable<int>(messageId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (editedDate.present) {
      map['edited_date'] = Variable<DateTime>(editedDate.value);
    }
    if (fromName.present) {
      map['from_name'] = Variable<String>(fromName.value);
    }
    if (fromId.present) {
      map['from_id'] = Variable<int>(fromId.value);
    }
    if (plainText.present) {
      map['plain_text'] = Variable<String>(plainText.value);
    }
    if (entitiesJson.present) {
      map['entities_json'] = Variable<String>(entitiesJson.value);
    }
    if (replyToId.present) {
      map['reply_to_id'] = Variable<int>(replyToId.value);
    }
    if (forwardedFrom.present) {
      map['forwarded_from'] = Variable<String>(forwardedFrom.value);
    }
    if (forwardedDate.present) {
      map['forwarded_date'] = Variable<DateTime>(forwardedDate.value);
    }
    if (mediaJson.present) {
      map['media_json'] = Variable<String>(mediaJson.value);
    }
    if (contactJson.present) {
      map['contact_json'] = Variable<String>(contactJson.value);
    }
    if (locationJson.present) {
      map['location_json'] = Variable<String>(locationJson.value);
    }
    if (pollJson.present) {
      map['poll_json'] = Variable<String>(pollJson.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (actionActorsJson.present) {
      map['action_actors_json'] = Variable<String>(actionActorsJson.value);
    }
    if (actionTitle.present) {
      map['action_title'] = Variable<String>(actionTitle.value);
    }
    if (viaBotId.present) {
      map['via_bot_id'] = Variable<int>(viaBotId.value);
    }
    if (viaBotName.present) {
      map['via_bot_name'] = Variable<String>(viaBotName.value);
    }
    if (pinned.present) {
      map['pinned'] = Variable<bool>(pinned.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessagesCompanion(')
          ..write('rowId: $rowId, ')
          ..write('chatId: $chatId, ')
          ..write('messageId: $messageId, ')
          ..write('kind: $kind, ')
          ..write('date: $date, ')
          ..write('editedDate: $editedDate, ')
          ..write('fromName: $fromName, ')
          ..write('fromId: $fromId, ')
          ..write('plainText: $plainText, ')
          ..write('entitiesJson: $entitiesJson, ')
          ..write('replyToId: $replyToId, ')
          ..write('forwardedFrom: $forwardedFrom, ')
          ..write('forwardedDate: $forwardedDate, ')
          ..write('mediaJson: $mediaJson, ')
          ..write('contactJson: $contactJson, ')
          ..write('locationJson: $locationJson, ')
          ..write('pollJson: $pollJson, ')
          ..write('action: $action, ')
          ..write('actionActorsJson: $actionActorsJson, ')
          ..write('actionTitle: $actionTitle, ')
          ..write('viaBotId: $viaBotId, ')
          ..write('viaBotName: $viaBotName, ')
          ..write('pinned: $pinned')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ChatsTable chats = $ChatsTable(this);
  late final $MessagesTable messages = $MessagesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [chats, messages];
}

typedef $$ChatsTableCreateCompanionBuilder =
    ChatsCompanion Function({
      Value<int> id,
      required String name,
      required String type,
      required String exportRoot,
      Value<int> messageCount,
      Value<DateTime?> lastMessageDate,
      Value<String?> lastMessagePreview,
      Value<String?> photoPath,
      Value<DateTime> importedAt,
    });
typedef $$ChatsTableUpdateCompanionBuilder =
    ChatsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> type,
      Value<String> exportRoot,
      Value<int> messageCount,
      Value<DateTime?> lastMessageDate,
      Value<String?> lastMessagePreview,
      Value<String?> photoPath,
      Value<DateTime> importedAt,
    });
    db.messages,
    aliasName: $_aliasNameGenerator(db.chats.id, db.messages.chatId),
  );

  $$MessagesTableProcessedTableManager get messagesRefs {
    final manager = $$MessagesTableTableManager(
      $_db,
      $_db.messages,
    ).filter((f) => f.chatId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_messagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChatsTableFilterComposer extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exportRoot => $composableBuilder(
    column: $table.exportRoot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get messageCount => $composableBuilder(
    column: $table.messageCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastMessageDate => $composableBuilder(
    column: $table.lastMessageDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastMessagePreview => $composableBuilder(
    column: $table.lastMessagePreview,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> messagesRefs(
    Expression<bool> Function($$MessagesTableFilterComposer f) f,
  ) {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatsTableOrderingComposer
    extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exportRoot => $composableBuilder(
    column: $table.exportRoot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get messageCount => $composableBuilder(
    column: $table.messageCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastMessageDate => $composableBuilder(
    column: $table.lastMessageDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastMessagePreview => $composableBuilder(
    column: $table.lastMessagePreview,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChatsTable> {
  $$ChatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get exportRoot => $composableBuilder(
    column: $table.exportRoot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get messageCount => $composableBuilder(
    column: $table.messageCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastMessageDate => $composableBuilder(
    column: $table.lastMessageDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastMessagePreview => $composableBuilder(
    column: $table.lastMessagePreview,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get importedAt => $composableBuilder(
    column: $table.importedAt,
    builder: (column) => column,
  );

  Expression<T> messagesRefs<T extends Object>(
    Expression<T> Function($$MessagesTableAnnotationComposer a) f,
  ) {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.chatId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChatsTable,
          ChatRow,
          $$ChatsTableFilterComposer,
          $$ChatsTableOrderingComposer,
          $$ChatsTableAnnotationComposer,
          $$ChatsTableCreateCompanionBuilder,
          $$ChatsTableUpdateCompanionBuilder,
          (ChatRow, $$ChatsTableReferences),
          ChatRow,
          PrefetchHooks Function({bool messagesRefs})
        > {
  $$ChatsTableTableManager(_$AppDatabase db, $ChatsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> exportRoot = const Value.absent(),
                Value<int> messageCount = const Value.absent(),
                Value<DateTime?> lastMessageDate = const Value.absent(),
                Value<String?> lastMessagePreview = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
              }) => ChatsCompanion(
                id: id,
                name: name,
                type: type,
                exportRoot: exportRoot,
                messageCount: messageCount,
                lastMessageDate: lastMessageDate,
                lastMessagePreview: lastMessagePreview,
                importedAt: importedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String type,
                required String exportRoot,
                Value<int> messageCount = const Value.absent(),
                Value<DateTime?> lastMessageDate = const Value.absent(),
                Value<String?> lastMessagePreview = const Value.absent(),
                Value<DateTime> importedAt = const Value.absent(),
              }) => ChatsCompanion.insert(
                id: id,
                name: name,
                type: type,
                exportRoot: exportRoot,
                messageCount: messageCount,
                lastMessageDate: lastMessageDate,
                lastMessagePreview: lastMessagePreview,
                importedAt: importedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$ChatsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({messagesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (messagesRefs) db.messages],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (messagesRefs)
                    await $_getPrefetchedData<ChatRow, $ChatsTable, MessageRow>(
                      currentTable: table,
                      referencedTable: $$ChatsTableReferences
                          ._messagesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ChatsTableReferences(db, table, p0).messagesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.chatId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ChatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChatsTable,
      ChatRow,
      $$ChatsTableFilterComposer,
      $$ChatsTableOrderingComposer,
      $$ChatsTableAnnotationComposer,
      $$ChatsTableCreateCompanionBuilder,
      $$ChatsTableUpdateCompanionBuilder,
      (ChatRow, $$ChatsTableReferences),
      ChatRow,
      PrefetchHooks Function({bool messagesRefs})
    >;
typedef $$MessagesTableCreateCompanionBuilder =
    MessagesCompanion Function({
      Value<int> rowId,
      required int chatId,
      required int messageId,
      required String kind,
      required DateTime date,
      Value<DateTime?> editedDate,
      required String fromName,
      Value<int?> fromId,
      Value<String> plainText,
      Value<String?> entitiesJson,
      Value<int?> replyToId,
      Value<String?> forwardedFrom,
      Value<DateTime?> forwardedDate,
      Value<String?> mediaJson,
      Value<String?> contactJson,
      Value<String?> locationJson,
      Value<String?> pollJson,
      Value<String?> action,
      Value<String?> actionActorsJson,
      Value<String?> actionTitle,
      Value<int?> viaBotId,
      Value<String?> viaBotName,
      Value<bool> pinned,
    });
typedef $$MessagesTableUpdateCompanionBuilder =
    MessagesCompanion Function({
      Value<int> rowId,
      Value<int> chatId,
      Value<int> messageId,
      Value<String> kind,
      Value<DateTime> date,
      Value<DateTime?> editedDate,
      Value<String> fromName,
      Value<int?> fromId,
      Value<String> plainText,
      Value<String?> entitiesJson,
      Value<int?> replyToId,
      Value<String?> forwardedFrom,
      Value<DateTime?> forwardedDate,
      Value<String?> mediaJson,
      Value<String?> contactJson,
      Value<String?> locationJson,
      Value<String?> pollJson,
      Value<String?> action,
      Value<String?> actionActorsJson,
      Value<String?> actionTitle,
      Value<int?> viaBotId,
      Value<String?> viaBotName,
      Value<bool> pinned,
    });

final class $$MessagesTableReferences
    extends BaseReferences<_$AppDatabase, $MessagesTable, MessageRow> {
  $$MessagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChatsTable _chatIdTable(_$AppDatabase db) => db.chats.createAlias(
    $_aliasNameGenerator(db.messages.chatId, db.chats.id),
  );

  $$ChatsTableProcessedTableManager get chatId {
    final $_column = $_itemColumn<int>('chat_id')!;

    final manager = $$ChatsTableTableManager(
      $_db,
      $_db.chats,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_chatIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MessagesTableFilterComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get editedDate => $composableBuilder(
    column: $table.editedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromName => $composableBuilder(
    column: $table.fromName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fromId => $composableBuilder(
    column: $table.fromId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plainText => $composableBuilder(
    column: $table.plainText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entitiesJson => $composableBuilder(
    column: $table.entitiesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get replyToId => $composableBuilder(
    column: $table.replyToId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get forwardedFrom => $composableBuilder(
    column: $table.forwardedFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get forwardedDate => $composableBuilder(
    column: $table.forwardedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mediaJson => $composableBuilder(
    column: $table.mediaJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactJson => $composableBuilder(
    column: $table.contactJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locationJson => $composableBuilder(
    column: $table.locationJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pollJson => $composableBuilder(
    column: $table.pollJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actionActorsJson => $composableBuilder(
    column: $table.actionActorsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actionTitle => $composableBuilder(
    column: $table.actionTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get viaBotId => $composableBuilder(
    column: $table.viaBotId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get viaBotName => $composableBuilder(
    column: $table.viaBotName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pinned => $composableBuilder(
    column: $table.pinned,
    builder: (column) => ColumnFilters(column),
  );

  $$ChatsTableFilterComposer get chatId {
    final $$ChatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableFilterComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get messageId => $composableBuilder(
    column: $table.messageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get editedDate => $composableBuilder(
    column: $table.editedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromName => $composableBuilder(
    column: $table.fromName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fromId => $composableBuilder(
    column: $table.fromId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plainText => $composableBuilder(
    column: $table.plainText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entitiesJson => $composableBuilder(
    column: $table.entitiesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get replyToId => $composableBuilder(
    column: $table.replyToId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get forwardedFrom => $composableBuilder(
    column: $table.forwardedFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get forwardedDate => $composableBuilder(
    column: $table.forwardedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mediaJson => $composableBuilder(
    column: $table.mediaJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactJson => $composableBuilder(
    column: $table.contactJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locationJson => $composableBuilder(
    column: $table.locationJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pollJson => $composableBuilder(
    column: $table.pollJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actionActorsJson => $composableBuilder(
    column: $table.actionActorsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actionTitle => $composableBuilder(
    column: $table.actionTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get viaBotId => $composableBuilder(
    column: $table.viaBotId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get viaBotName => $composableBuilder(
    column: $table.viaBotName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pinned => $composableBuilder(
    column: $table.pinned,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChatsTableOrderingComposer get chatId {
    final $$ChatsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableOrderingComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MessagesTable> {
  $$MessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get rowId =>
      $composableBuilder(column: $table.rowId, builder: (column) => column);

  GeneratedColumn<int> get messageId =>
      $composableBuilder(column: $table.messageId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get editedDate => $composableBuilder(
    column: $table.editedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fromName =>
      $composableBuilder(column: $table.fromName, builder: (column) => column);

  GeneratedColumn<int> get fromId =>
      $composableBuilder(column: $table.fromId, builder: (column) => column);

  GeneratedColumn<String> get plainText =>
      $composableBuilder(column: $table.plainText, builder: (column) => column);

  GeneratedColumn<String> get entitiesJson => $composableBuilder(
    column: $table.entitiesJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get replyToId =>
      $composableBuilder(column: $table.replyToId, builder: (column) => column);

  GeneratedColumn<String> get forwardedFrom => $composableBuilder(
    column: $table.forwardedFrom,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get forwardedDate => $composableBuilder(
    column: $table.forwardedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mediaJson =>
      $composableBuilder(column: $table.mediaJson, builder: (column) => column);

  GeneratedColumn<String> get contactJson => $composableBuilder(
    column: $table.contactJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get locationJson => $composableBuilder(
    column: $table.locationJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pollJson =>
      $composableBuilder(column: $table.pollJson, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get actionActorsJson => $composableBuilder(
    column: $table.actionActorsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actionTitle => $composableBuilder(
    column: $table.actionTitle,
    builder: (column) => column,
  );

  GeneratedColumn<int> get viaBotId =>
      $composableBuilder(column: $table.viaBotId, builder: (column) => column);

  GeneratedColumn<String> get viaBotName => $composableBuilder(
    column: $table.viaBotName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pinned =>
      $composableBuilder(column: $table.pinned, builder: (column) => column);

  $$ChatsTableAnnotationComposer get chatId {
    final $$ChatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.chatId,
      referencedTable: $db.chats,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChatsTableAnnotationComposer(
            $db: $db,
            $table: $db.chats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MessagesTable,
          MessageRow,
          $$MessagesTableFilterComposer,
          $$MessagesTableOrderingComposer,
          $$MessagesTableAnnotationComposer,
          $$MessagesTableCreateCompanionBuilder,
          $$MessagesTableUpdateCompanionBuilder,
          (MessageRow, $$MessagesTableReferences),
          MessageRow,
          PrefetchHooks Function({bool chatId})
        > {
  $$MessagesTableTableManager(_$AppDatabase db, $MessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> rowId = const Value.absent(),
                Value<int> chatId = const Value.absent(),
                Value<int> messageId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<DateTime?> editedDate = const Value.absent(),
                Value<String> fromName = const Value.absent(),
                Value<int?> fromId = const Value.absent(),
                Value<String> plainText = const Value.absent(),
                Value<String?> entitiesJson = const Value.absent(),
                Value<int?> replyToId = const Value.absent(),
                Value<String?> forwardedFrom = const Value.absent(),
                Value<DateTime?> forwardedDate = const Value.absent(),
                Value<String?> mediaJson = const Value.absent(),
                Value<String?> contactJson = const Value.absent(),
                Value<String?> locationJson = const Value.absent(),
                Value<String?> pollJson = const Value.absent(),
                Value<String?> action = const Value.absent(),
                Value<String?> actionActorsJson = const Value.absent(),
                Value<String?> actionTitle = const Value.absent(),
                Value<int?> viaBotId = const Value.absent(),
                Value<String?> viaBotName = const Value.absent(),
                Value<bool> pinned = const Value.absent(),
              }) => MessagesCompanion(
                rowId: rowId,
                chatId: chatId,
                messageId: messageId,
                kind: kind,
                date: date,
                editedDate: editedDate,
                fromName: fromName,
                fromId: fromId,
                plainText: plainText,
                entitiesJson: entitiesJson,
                replyToId: replyToId,
                forwardedFrom: forwardedFrom,
                forwardedDate: forwardedDate,
                mediaJson: mediaJson,
                contactJson: contactJson,
                locationJson: locationJson,
                pollJson: pollJson,
                action: action,
                actionActorsJson: actionActorsJson,
                actionTitle: actionTitle,
                viaBotId: viaBotId,
                viaBotName: viaBotName,
                pinned: pinned,
              ),
          createCompanionCallback:
              ({
                Value<int> rowId = const Value.absent(),
                required int chatId,
                required int messageId,
                required String kind,
                required DateTime date,
                Value<DateTime?> editedDate = const Value.absent(),
                required String fromName,
                Value<int?> fromId = const Value.absent(),
                Value<String> plainText = const Value.absent(),
                Value<String?> entitiesJson = const Value.absent(),
                Value<int?> replyToId = const Value.absent(),
                Value<String?> forwardedFrom = const Value.absent(),
                Value<DateTime?> forwardedDate = const Value.absent(),
                Value<String?> mediaJson = const Value.absent(),
                Value<String?> contactJson = const Value.absent(),
                Value<String?> locationJson = const Value.absent(),
                Value<String?> pollJson = const Value.absent(),
                Value<String?> action = const Value.absent(),
                Value<String?> actionActorsJson = const Value.absent(),
                Value<String?> actionTitle = const Value.absent(),
                Value<int?> viaBotId = const Value.absent(),
                Value<String?> viaBotName = const Value.absent(),
                Value<bool> pinned = const Value.absent(),
              }) => MessagesCompanion.insert(
                rowId: rowId,
                chatId: chatId,
                messageId: messageId,
                kind: kind,
                date: date,
                editedDate: editedDate,
                fromName: fromName,
                fromId: fromId,
                plainText: plainText,
                entitiesJson: entitiesJson,
                replyToId: replyToId,
                forwardedFrom: forwardedFrom,
                forwardedDate: forwardedDate,
                mediaJson: mediaJson,
                contactJson: contactJson,
                locationJson: locationJson,
                pollJson: pollJson,
                action: action,
                actionActorsJson: actionActorsJson,
                actionTitle: actionTitle,
                viaBotId: viaBotId,
                viaBotName: viaBotName,
                pinned: pinned,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({chatId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (chatId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.chatId,
                                referencedTable: $$MessagesTableReferences
                                    ._chatIdTable(db),
                                referencedColumn: $$MessagesTableReferences
                                    ._chatIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MessagesTable,
      MessageRow,
      $$MessagesTableFilterComposer,
      $$MessagesTableOrderingComposer,
      $$MessagesTableAnnotationComposer,
      $$MessagesTableCreateCompanionBuilder,
      $$MessagesTableUpdateCompanionBuilder,
      (MessageRow, $$MessagesTableReferences),
      MessageRow,
      PrefetchHooks Function({bool chatId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ChatsTableTableManager get chats =>
      $$ChatsTableTableManager(_db, _db.chats);
  $$MessagesTableTableManager get messages =>
      $$MessagesTableTableManager(_db, _db.messages);
}
