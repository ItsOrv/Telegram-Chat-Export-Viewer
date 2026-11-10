import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

part 'app_database.g.dart';

@DataClassName('ChatRow')
class Chats extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get type => text()();
  TextColumn get exportRoot => text()();
  IntColumn get messageCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastMessageDate => dateTime().nullable()();
  TextColumn get lastMessagePreview => text().nullable()();
  TextColumn get photoPath => text().nullable()();
  DateTimeColumn get importedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MessageRow')
class Messages extends Table {
  IntColumn get rowId => integer().autoIncrement()();
  IntColumn get chatId => integer().references(Chats, #id, onDelete: KeyAction.cascade)();
  IntColumn get messageId => integer()();
  TextColumn get kind => text()();
  DateTimeColumn get date => dateTime()();
  DateTimeColumn get editedDate => dateTime().nullable()();
  TextColumn get fromName => text()();
  IntColumn get fromId => integer().nullable()();
  TextColumn get plainText => text().withDefault(const Constant(''))();
  TextColumn get entitiesJson => text().nullable()();
  IntColumn get replyToId => integer().nullable()();
  TextColumn get forwardedFrom => text().nullable()();
  DateTimeColumn get forwardedDate => dateTime().nullable()();
  TextColumn get mediaJson => text().nullable()();
  TextColumn get contactJson => text().nullable()();
  TextColumn get locationJson => text().nullable()();
  TextColumn get pollJson => text().nullable()();
  TextColumn get action => text().nullable()();
  TextColumn get actionActorsJson => text().nullable()();
  TextColumn get actionTitle => text().nullable()();
  IntColumn get viaBotId => integer().nullable()();
  TextColumn get viaBotName => text().nullable()();
  BoolColumn get pinned => boolean().withDefault(const Constant(false))();

  @override
  List<Set<Column>> get uniqueKeys => [
        {chatId, messageId}
      ];
}

@DriftDatabase(tables: [Chats, Messages])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(chats, chats.photoPath);
          }
        },
        onCreate: (m) async {
          await m.createAll();
          await customStatement('''
            CREATE VIRTUAL TABLE IF NOT EXISTS messages_fts USING fts5(
              plain_text,
              content='messages',
              content_rowid='row_id',
              tokenize='unicode61 remove_diacritics 2'
            );
          ''');
          await customStatement('''
            CREATE TRIGGER IF NOT EXISTS messages_ai AFTER INSERT ON messages BEGIN
              INSERT INTO messages_fts(rowid, plain_text)
              VALUES (new.row_id, new.plain_text);
            END;
          ''');
          await customStatement('''
            CREATE TRIGGER IF NOT EXISTS messages_ad AFTER DELETE ON messages BEGIN
              INSERT INTO messages_fts(messages_fts, rowid, plain_text)
              VALUES('delete', old.row_id, old.plain_text);
            END;
          ''');
          await customStatement('''
            CREATE TRIGGER IF NOT EXISTS messages_au AFTER UPDATE ON messages BEGIN
              INSERT INTO messages_fts(messages_fts, rowid, plain_text)
              VALUES('delete', old.row_id, old.plain_text);
              INSERT INTO messages_fts(rowid, plain_text)
              VALUES (new.row_id, new.plain_text);
            END;
          ''');
          await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_messages_chat_date ON messages(chat_id, date)');
          await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_messages_chat_id ON messages(chat_id, message_id)');
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    if (Platform.isAndroid) {
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
    }
    final dir = await getApplicationDocumentsDirectory();
    final dbFile = File(p.join(dir.path, 'te_reader.sqlite'));
    final cachebase = (await getTemporaryDirectory()).path;
    sqlite3.tempDirectory = cachebase;
    return NativeDatabase.createInBackground(dbFile);
  });
}
