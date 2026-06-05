import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/router/app_router.dart';
import 'core/settings/settings_controller.dart';
import 'core/theme/telegram_theme.dart';
import 'data/database/app_database.dart';
import 'data/repositories/chat_repository.dart';
import 'features/chat_list/bloc/chat_list_bloc.dart';
import 'features/import/bloc/import_bloc.dart';

class TeReaderApp extends StatefulWidget {
  const TeReaderApp({super.key, required this.prefs});

  final SharedPreferences prefs;

  @override
  State<TeReaderApp> createState() => _TeReaderAppState();
}

class _TeReaderAppState extends State<TeReaderApp> {
  late final AppDatabase _db;
  late final ChatRepository _repo;
  late final SettingsController _settings;

  @override
  void initState() {
    super.initState();
    _db = AppDatabase();
    _repo = ChatRepository(_db);
    _settings = SettingsController(widget.prefs);
  }

  @override
  void dispose() {
    _db.close();
    _settings.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _settings,
      builder: (context, _) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => ChatListBloc(_repo)),
            BlocProvider(create: (_) => ImportBloc(_repo)),
          ],
          child: MaterialApp.router(
            title: 'TE Reader',
            debugShowCheckedModeBanner: false,
            theme: TelegramTheme.light(custom: _settings.customLight),
            darkTheme: TelegramTheme.dark(custom: _settings.customDark),
            themeMode: _settings.materialThemeMode,
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(_settings.textScale),
                ),
                child: child!,
              );
            },
            routerConfig: buildRouter(_repo, _settings),
          ),
        );
      },
    );
  }
}
