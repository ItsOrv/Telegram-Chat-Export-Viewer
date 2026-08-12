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
