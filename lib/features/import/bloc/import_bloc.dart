import 'dart:async';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../data/parsers/telegram_html_parser.dart';
import '../../../data/parsers/telegram_json_parser.dart';
import '../../../data/repositories/chat_repository.dart';

abstract class ImportEvent extends Equatable {
  const ImportEvent();
  @override
  List<Object?> get props => [];
}

class ImportPathRequested extends ImportEvent {
  const ImportPathRequested(this.path);
  final String path;
  @override
  List<Object?> get props => [path];
}

class ImportZipRequested extends ImportEvent {
  const ImportZipRequested(this.path);
  final String path;
  @override
  List<Object?> get props => [path];
}

class ImportReset extends ImportEvent {
  const ImportReset();
}

class ImportState extends Equatable {
  final bool inProgress;
  final String? statusText;
  final int chatsImported;
  final String? error;
  final List<int> importedChatIds;

  const ImportState({
    this.inProgress = false,
    this.statusText,
    this.chatsImported = 0,
    this.error,
    this.importedChatIds = const [],
  });

  ImportState copyWith({
    bool? inProgress,
    String? statusText,
    int? chatsImported,
    String? error,
    List<int>? importedChatIds,
  }) =>
      ImportState(
        inProgress: inProgress ?? this.inProgress,
        statusText: statusText ?? this.statusText,
        chatsImported: chatsImported ?? this.chatsImported,
        error: error,
        importedChatIds: importedChatIds ?? this.importedChatIds,
      );

  @override
  List<Object?> get props =>
      [inProgress, statusText, chatsImported, error, importedChatIds];
}

class ImportBloc extends Bloc<ImportEvent, ImportState> {
  ImportBloc(this._repo) : super(const ImportState()) {
    on<ImportPathRequested>(_onPathRequested);
    on<ImportZipRequested>(_onZipRequested);
    on<ImportReset>((_, emit) => emit(const ImportState()));
  }

  final ChatRepository _repo;

  Future<void> _onZipRequested(
      ImportZipRequested event, Emitter<ImportState> emit) async {
    emit(state.copyWith(
      inProgress: true,
      statusText: 'Extracting archive...',
      chatsImported: 0,
      importedChatIds: const [],
    ));
    try {
      final docs = await getApplicationDocumentsDirectory();
      final stem = p.basenameWithoutExtension(event.path);
      final target = Directory(p.join(docs.path, 'imports', stem));
      if (target.existsSync()) target.deleteSync(recursive: true);
      target.createSync(recursive: true);

      final bytes = await File(event.path).readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);
      for (final file in archive) {
        final out = p.join(target.path, file.name);
        if (file.isFile) {
          final f = File(out)..createSync(recursive: true);
          f.writeAsBytesSync(file.content as List<int>);
        } else {
          Directory(out).createSync(recursive: true);
        }
      }

      add(ImportPathRequested(target.path));
    } catch (e) {
      emit(state.copyWith(
        inProgress: false,
        error: 'Failed to extract: $e',
        statusText: null,
      ));
    }
  }

  Future<void> _onPathRequested(
      ImportPathRequested event, Emitter<ImportState> emit) async {
    emit(state.copyWith(
      inProgress: true,
      statusText: 'Looking for export files...',
      chatsImported: 0,
      importedChatIds: const [],
    ));

    try {
      if (event.path.startsWith('content://')) {
        emit(state.copyWith(
          inProgress: false,
          error:
              'This Android version returned a content URI. Please use "Pick zipped export" or grant All-files access in Settings.',
          statusText: null,
        ));
        return;
      }

      final entityType = FileSystemEntity.typeSync(event.path);
      final jsonFiles = <File>[];
      final htmlFolders = <Directory>{};

      if (entityType == FileSystemEntityType.file) {
        final name = p.basename(event.path).toLowerCase();
        if (name == 'result.json' || name.endsWith('.json')) {
          jsonFiles.add(File(event.path));
        } else if (name.startsWith('messages') && name.endsWith('.html')) {
          htmlFolders.add(File(event.path).parent);
        } else {
          emit(state.copyWith(
            inProgress: false,
            error: 'Unsupported file type. Pick result.json or messages.html.',
            statusText: null,
          ));
          return;
        }
      } else if (entityType == FileSystemEntityType.directory) {
        final scan = await _scanDirectory(event.path);
        jsonFiles.addAll(scan.jsonFiles);
        htmlFolders.addAll(scan.htmlFolders);
      } else {
        emit(state.copyWith(
          inProgress: false,
          error: 'Selected path does not exist.',
          statusText: null,
        ));
        return;
      }

      if (jsonFiles.isEmpty && htmlFolders.isEmpty) {
        emit(state.copyWith(
          inProgress: false,
          error: 'No Telegram export found in the selected location.',
          statusText: null,
        ));
        return;
      }

      final imported = <int>[];
      var count = 0;

      for (final f in jsonFiles) {
        emit(state.copyWith(
          inProgress: true,
          statusText: 'Parsing ${p.basename(f.parent.path)}...',
        ));
        try {
          final root = f.parent.path;
          final parser = TelegramJsonParser(exportRoot: root);
          final result = await parser.parseFile(f.path);
          await _repo.upsertChat(result.chat);
          final total = result.messages.length;
          emit(state.copyWith(
            inProgress: true,
            statusText: 'Saving $total messages for ${result.chat.name}...',
          ));
          var lastEmit = DateTime.now();
          await _repo.insertMessages(
            result.chat.id,
            result.messages,
            onProgress: (done, t) {
              final now = DateTime.now();
              if (now.difference(lastEmit).inMilliseconds > 250 || done == t) {
                lastEmit = now;
                emit(state.copyWith(
                  inProgress: true,
                  statusText:
                      'Saving $done/$t messages for ${result.chat.name}...',
                ));
              }
            },
          );
          imported.add(result.chat.id);
          count++;
        } catch (e) {
          emit(state.copyWith(
            inProgress: true,
            statusText: 'Skipped ${p.basename(f.path)}: $e',
          ));
        }
      }

      for (final dir in htmlFolders) {
        emit(state.copyWith(
          inProgress: true,
          statusText: 'Parsing HTML in ${p.basename(dir.path)}...',
        ));
        try {
          final parser = TelegramHtmlParser(exportRoot: dir.path);
          final result = await parser.parseFolder();
          if (result.messages.isEmpty) continue;
          await _repo.upsertChat(result.chat);
          emit(state.copyWith(
            inProgress: true,
            statusText: 'Saving ${result.messages.length} messages for ${result.chat.name}...',
          ));
          await _repo.insertMessages(result.chat.id, result.messages);
          imported.add(result.chat.id);
          count++;
        } catch (e) {
          emit(state.copyWith(
            inProgress: true,
            statusText: 'Skipped HTML in ${p.basename(dir.path)}: $e',
          ));
        }
      }

      emit(state.copyWith(
        inProgress: false,
        statusText: null,
        chatsImported: count,
        importedChatIds: imported,
        error: count == 0 ? 'No chats could be imported.' : null,
      ));
    } catch (e) {
      emit(state.copyWith(
        inProgress: false,
        error: 'Failed: $e',
        statusText: null,
      ));
    }
  }

  Future<_ScanResult> _scanDirectory(String root) async {
    final jsonFiles = <File>[];
    final htmlFolders = <Directory>{};
    final dir = Directory(root);
    if (!dir.existsSync()) return _ScanResult(jsonFiles, htmlFolders);

    await for (final ent in dir.list(recursive: true, followLinks: false)) {
      if (ent is! File) continue;
      final name = p.basename(ent.path).toLowerCase();
      if (name == 'result.json') {
        jsonFiles.add(ent);
      } else if (name.startsWith('messages') && name.endsWith('.html')) {
        htmlFolders.add(ent.parent);
      }
    }
    return _ScanResult(jsonFiles, htmlFolders);
  }
}

class _ScanResult {
  final List<File> jsonFiles;
  final Set<Directory> htmlFolders;
  _ScanResult(this.jsonFiles, this.htmlFolders);
}
