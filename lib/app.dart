import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/router/app_router.dart';
import 'core/theme/telegram_theme.dart';
import 'data/database/app_database.dart';
import 'data/repositories/chat_repository.dart';
import 'features/chat_list/bloc/chat_list_bloc.dart';
import 'features/import/bloc/import_bloc.dart';

class TeReaderApp extends StatefulWidget {
  const TeReaderApp({super.key});

  @override
  State<TeReaderApp> createState() => _TeReaderAppState();
}

class _TeReaderAppState extends State<TeReaderApp> {
  late final AppDatabase _db;
  late final ChatRepository _repo;

  @override
  void initState() {
    super.initState();
    _db = AppDatabase();
    _repo = ChatRepository(_db);
  }

  @override
  void dispose() {
    _db.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ChatListBloc(_repo)),
        BlocProvider(create: (_) => ImportBloc(_repo)),
      ],
      child: MaterialApp.router(
        title: 'TE Reader',
        debugShowCheckedModeBanner: false,
        theme: TelegramTheme.light(),
        darkTheme: TelegramTheme.dark(),
        routerConfig: buildRouter(_repo),
      ),
    );
  }
}
